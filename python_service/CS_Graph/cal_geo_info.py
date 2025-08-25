from __future__ import print_function, division
import os
import csv
import functools
import json
import os
from scipy.special import jn_zeros, jn, sph_harm
from torch_sparse import SparseTensor
import random
import sys
import warnings
import numpy as np
import torch
from pymatgen.core.structure import Structure
from torch.utils.data import Dataset, DataLoader
from torch.utils.data.dataloader import default_collate
from torch.utils.data.sampler import SubsetRandomSampler
import numpy as np
from pymatgen.core import Structure

class GaussianDistance(object):
    def __init__(self, dmin, dmax, step, var=None):
        assert dmin < dmax
        assert dmax - dmin > step
        self.filter = np.linspace(dmin, dmax, 100)
        if var is None:
            var = step
        self.var = var
    def expand(self, distances):
        return np.exp(-(distances[..., np.newaxis] - self.filter)**2 /
                      self.var**2)
class RadialDistance(object):
    def __init__(self, cutoff, N_RBF):
        self.cutoff = cutoff
        self.N_RBF = N_RBF
    def Phi(self, r, cutoff):
        return 1 - 6 * (r / cutoff) ** 5 + 15 * (r / cutoff) ** 4 - 10 * (r / cutoff) ** 3
    def gaussian(self, r, miuk, betak):
        return np.exp(-betak * (np.exp(-r) - miuk) ** 2)
    def miuk(self, n, K, cutoff):
        # n=[1,K]
        return np.exp(-cutoff) + (1 - np.exp(-cutoff)) / K * n
    def betak(self, K, cutoff):
        return (2 / K * (1 - np.exp(-cutoff))) ** (-2)
    def expand(self, distance):
        combine_sets = []
        for n in range(1, self.N_RBF+1):
            phi = self.Phi(distance, self.cutoff)
            G = self.gaussian(distance, self.miuk(n, self.N_RBF, self.cutoff), self.betak(self.N_RBF, self.cutoff))
            combine_sets.append(phi*G)
        return combine_sets
class SphericalBasis(object):
    def __init__(self, cutoff, N_SBF):
        self.cutoff = cutoff
        self.S_RBF = N_SBF
    def triplets(self, edge_index, num_nodes):
        row, col = edge_index  # j->i
        value = torch.arange(row.size(0), device=row.device)
        adj_t = SparseTensor(
            row=col, col=row, value=value, sparse_sizes=(num_nodes, num_nodes)
        )
        adj_t_row = adj_t[row]
        num_triplets = adj_t_row.set_value(None).sum(dim=1).to(torch.long)
        # Node indices (k->j->i) for triplets.
        idx_i = col.repeat_interleave(num_triplets)
        idx_j = row.repeat_interleave(num_triplets)
        idx_k = adj_t_row.storage.col()
        mask = idx_i != idx_k  # Remove i == k triplets.
        idx_i, idx_j, idx_k = idx_i[mask], idx_j[mask], idx_k[mask]
        # Edge indices (k-j, j->i) for triplets.
        idx_kj = adj_t_row.storage.value()[mask]
        idx_ji = adj_t_row.storage.row()[mask]
        return col, row, idx_i, idx_j, idx_k, idx_kj, idx_ji
    def expand(self, l, n, dist, pos, edge_index, num_nodes):
        i, j, idx_i, idx_j, idx_k, idx_kj, idx_ji = self.triplets(edge_index, num_nodes)
        # dist = (pos[i] - pos[j]).pow(2).sum(dim=-1).sqrt()
        # Calculate angles.
        pos_i = pos[idx_i]
        pos_ji, pos_ki = pos[idx_j] - pos_i, pos[idx_k] - pos_i
        a = (pos_ji * pos_ki).sum(dim=-1)
        b = torch.cross(pos_ji, pos_ki, dim=-1).norm(dim=-1)
        angles = torch.atan2(b, a)
        combines_sets_2 = []
        # print("idx_k: ", idx_k)
        # print("idx_k: ", len(idx_k))
        # print("idx_j: ", idx_j)
        # print("idx_j: ", len(idx_j))
        # print("idx_kj: ", idx_kj)
        # print("idx_kj: ", len(idx_kj))
        for i in range(len(angles)):
            xx = []
            for j in range(l):
                root = jn_zeros(j, n)
                x = jn(j, root * dist[idx_kj[i]] / self.cutoff) * sph_harm(0, j, np.array(angles[i]), 0).real * np.sqrt(
                    2 / (self.cutoff ** 3) / (jn(l + 1, root) ** 2))
                xx.extend(x)
            combines_sets_2.append(xx)
        return combines_sets_2, idx_kj, idx_ji

class PlaneWave():
    def get_Kpoints_random(self, q, lattice, volume, ):
        a0 = lattice[0, :]
        a1 = lattice[1, :]
        a2 = lattice[2, :]
        unit = 2 * np.pi * np.vstack((np.cross(a1, a2), np.cross(a2, a0), np.cross(a0, a1))) / volume
        ur = [(2 * r - q - 1) / 2 / q for r in range(1, q + 1)]
        points = []
        for i in ur:
            for j in ur:
                for k in ur:
                    points.append(unit[0, :] * i + unit[1, :] * j + unit[2, :] * k)
        points = np.array(points)
        return points
    def expand(self, q, lattice, volume, rel_pos_ij):
        # plane wave
        kr = np.dot(rel_pos_ij, self.get_Kpoints_random(q, lattice, volume).transpose())
        plane_wave = np.cos(kr) / np.sqrt(volume)
        return plane_wave

class AtomInitializer(object):
    def __init__(self, atom_types):
        self.atom_types = set(atom_types)
        self._embedding = {}

    def get_atom_fea(self, atom_type):
        assert atom_type in self.atom_types
        return self._embedding[atom_type]

    def load_state_dict(self, state_dict):
        self._embedding = state_dict
        self.atom_types = set(self._embedding.keys())
        self._decodedict = {idx: atom_type for atom_type, idx in
                            self._embedding.items()}

    def state_dict(self):
        return self._embedding

    def decode(self, idx):
        if not hasattr(self, '_decodedict'):
            self._decodedict = {idx: atom_type for atom_type, idx in
                                self._embedding.items()}
        return self._decodedict[idx]


class AtomCustomJSONInitializer(AtomInitializer):
    def __init__(self, elem_embedding_file):
        with open(elem_embedding_file) as f:
            elem_embedding = json.load(f)
        elem_embedding = {int(key): value for key, value
                          in elem_embedding.items()}
        atom_types = set(elem_embedding.keys())
        super(AtomCustomJSONInitializer, self).__init__(atom_types)
        for key, value in elem_embedding.items():
            self._embedding[key] = np.array(value, dtype=float)

def cal_geometric_info(cif_dir, file_name, save_directory, radius, max_num_nbr, geo_dimension):
    atom_init_file = 'elemental_embedding_1MEGNet_layer.json'
    ari = AtomCustomJSONInitializer(atom_init_file)
    # 初始化物理函数
    RBF = RadialDistance(cutoff=radius, N_RBF=geo_dimension)
    l = 4
    n = geo_dimension // l
    SBF = SphericalBasis(cutoff=radius, N_SBF=n)
    PWF = PlaneWave()
    files_path = os.path.join(cif_dir, file_name)
    crystal = Structure.from_file(files_path)
    # 晶胞体积
    volume = crystal.lattice.volume
    # 原子坐标
    atoms_coords = crystal.frac_coords
    coords = crystal.cart_coords
    atoms_coords = torch.Tensor(atoms_coords)
    # 晶格常数
    lattice = crystal.lattice.matrix
    # 原子类型
    atoms = crystal.atomic_numbers
    atom_fea = np.vstack([ari.get_atom_fea(crystal[i].specie.number)
                          for i in range(len(crystal))])
    a = list(map(lambda x: np.repeat(x, max_num_nbr), np.arange(len(atom_fea))))
    a = np.concatenate(a).reshape(1, -1)
    a = torch.LongTensor(a)
    atom_fea = torch.Tensor(atom_fea)
    all_nbrs = crystal.get_all_neighbors(radius, include_index=True)
    all_nbrs = [sorted(nbrs, key=lambda x: x[1]) for nbrs in all_nbrs]
    nbr_fea_idx, nbr_fea = [], []
    nbr_subtract, nbr_distance = [], []
    for i, nbr in enumerate(all_nbrs):
        if len(nbr) < max_num_nbr:
            nbr_fea_idx.append(list(map(lambda x: x[2].tolist(), nbr)) +
                               [0] * (max_num_nbr - len(nbr)))
            nbr_fea.append(list(map(lambda x: x[0].coords.tolist(), nbr)) +
                           [[coords[i][0] + radius, coords[i][1], coords[i][2]]] * (max_num_nbr - len(nbr)))
        else:
            nbr_fea_idx.append(list(map(lambda x: x[2].tolist(),
                                        nbr[:max_num_nbr])))
            nbr_fea.append(list(map(lambda x: x[0].coords.tolist(),
                                    nbr[:max_num_nbr])))
    for i in range(len(nbr_fea)):
        if nbr_fea[i] != []:
            # x = nbr_fea[i] - coords[:, np.newaxis, :][i]
            x = coords[:, np.newaxis, :][i] - nbr_fea[i]
            nbr_subtract.append(x)
            nbr_distance.append(np.linalg.norm(x, axis=1).tolist())
        else:
            nbr_subtract.append(np.array([]))
            nbr_distance.append(np.array([]))

    nbr_fea_idx, nbr_distance, nbr_subtract = np.array(nbr_fea_idx), np.array(nbr_distance), np.array(nbr_subtract)
    # RBF扩展下的距离信息
    distances = RBF.expand(nbr_distance)
    distances = np.reshape(distances, (-1, geo_dimension))
    nbr_fea_idx = np.reshape(nbr_fea_idx, (1, -1))
    atom_fea = torch.Tensor(atom_fea)
    nbr_fea_idx = torch.LongTensor(nbr_fea_idx)
    cs_edge_index = torch.cat((a, nbr_fea_idx), dim=0)
    # SBF扩展下的角度信息
    angles, idx_kj, idx_ji = SBF.expand(l, n, nbr_distance.flatten(), atoms_coords, cs_edge_index, len(atom_fea))
    angles = torch.Tensor(angles)
    idx_ji = torch.LongTensor(idx_ji)
    q = int(round(geo_dimension ** (1 / 3)))
    pos = torch.Tensor(PWF.expand(q, lattice, volume, nbr_subtract.reshape(-1, 3)))
    a = np.array(a)
    nbr_fea_idx = np.array(nbr_fea_idx)
    file_base = os.path.splitext(file_name)[0]
    with open(os.path.join(save_directory, file_base + '_distances.txt'), 'w') as file:
        for i in range(len(distances)):
            file.write('(' + str(a[0][i]) + ', ' + str(nbr_fea_idx[0][i]) + ')')
            file.write('\t')
            file.write(''.join(map(str, distances[i])))
            file.write('\n')
        file.close()
    pos = np.array(pos)
    with open(os.path.join(save_directory, file_base + '_positions.txt'), 'w') as file:
        for i in range(len(pos)):
            file.write('(' + str(a[0][i]) + ', ' + str(nbr_fea_idx[0][i]) + ')')
            file.write('\t')
            file.write(''.join(map(str, pos[i])))
            file.write('\n')
        file.close()
    idx_kj = np.array(idx_kj)
    idx_ji = np.array(idx_ji)
    angles = np.array(angles)
    with open(os.path.join(save_directory, file_base + '_angles.txt'), 'w') as file:
        for i in range(len(angles)):
            file.write('(' + str(idx_kj[i]) + ', ' + str(idx_ji[i]) + ')')
            file.write('\t')
            file.write(''.join(map(str, angles[i])))
            file.write('\n')
        file.close()

# cif_path = 'test_cif/'  # 指定文件夹路径
# file_names = [f for f in os.listdir(cif_path) if os.path.isfile(os.path.join(cif_path, f))]
# print(file_names)
# max_num_nbr = 12
# radius = 8
# for i in range(len(file_names)):
#     cal_geometric_info(cif_path, file_names[i], radius, max_num_nbr)
#     print(f"{file_names[i]} convert to geometric graphs successfully！！！")