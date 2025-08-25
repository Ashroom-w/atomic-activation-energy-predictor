import ccnb.bvse.Structure as Structure
import copy
import os
import numpy as np
from pymatgen.core.sites import PeriodicSite
from pymatgen.core.periodic_table import Element
from pymatgen.core.structure import Structure
from monty.io import zopen
from cavd.local_environment import CifParser_new, get_local_envir_fromstru
import string


class Void(object):
    def __init__(self):
        self.id = None
        self.label = None
        self.coord = None
        self.radii = None
        self.rec_radii = None
        self.env_fea = None
        self.occupy = False
        self.score = None
        # self.energy = None


class Channel(object):
    def __init__(self):
        self.start = None
        self.end = None
        self.phase = None
        self.coord = None
        self.radii = None
        self.rec_radii = None
        self.dist = None
        self.dist_radii = None
        self.label = None
        self.env_fea = None
        self.occupy = False
        self.score = None
        # self.energy = None
        # self.energy_difference = None


def atom_adjacency(file_cif, radius=8, max_num_nbr=12):
    # 基于截断距离构建原子邻接矩阵
    adjacency_matrix = [[0] * 92 for i in range(92)]
    crystal = Structure.from_file(file_cif)
    all_nbrs = crystal.get_all_neighbors(radius, include_index=True)
    all_nbrs = [sorted(nbrs, key=lambda x: x[1]) for nbrs in all_nbrs]
    for i, nbr in enumerate(all_nbrs):
        atomic_number = crystal.atomic_numbers[i]
        for j, k in enumerate(nbr):
            if j == max_num_nbr: break
            link_atomic_number = crystal.atomic_numbers[k[2]]
            adjacency_matrix[atomic_number - 1][link_atomic_number - 1] += 1
    return adjacency_matrix


class MigrationNetwork(object):
    def __init__(self, filename_cif, filename_cavd, moveion='Li', weight=None):
        """
        Calculate the transport network,analysis transport pathways
        如间隙网络内少于1个被迁移离子占据的间隙，则无法计算通道
        """
        self._moveion = moveion  # 迁移离子
        self._voids = {}  # CAVD计算的所有间隙点
        self._channels = {}  # CAVD计算的所有通道段
        self._nonequalchannels = {}  # 以间隙为起始点的所有非等价路径
        self._mignet = None  # 间隙网络图 networkx
        self._nonequl_paths = {}  # 以晶格位为起始点的所有非等价路径
        self._voids_neighbor_atoms = {}
        self._channels_neighbor_atoms = {}
        self._filename_cif = filename_cif
        self._filename_cavd = filename_cavd
        self._struc = None
        self._struc_del_ion = None  # 去除迁移离子
        self._crystal = None
        self._crystal_del_ion = None  # 去除迁移离子
        self._rad_dict = None
        self._weight = weight
        self._void_label = None
        self.load_struc()  # Pymatgen读取的结构
        self.load_voids_channels_from_file()  # 读取间隙网络结构
        self.init_voids_channels()
        self.del_ion()
        self.del_crystal_ion()

    def load_struc(self):
        """
        read structure from CIF file
        :param filename_cif: cif filename
        :return: Structure object defined by pymatgen
        """
        with zopen(self._filename_cif, "rt") as f:
            input_string = f.read()
        parser = CifParser_new.from_string(input_string)
        self._struc = parser.get_structures(primitive=False)[0]
        self._crystal = Structure.from_file(self._filename_cif)
        self._rad_dict = get_local_envir_fromstru(self._struc)[1]
        temp = {}
        for ele in self._crystal.symbol_set:
            temp[ele] = []
        for ele, rad in self._rad_dict.items():
            temp[ele.strip(string.digits)].append(rad)
        for ele, rad in temp.items():
            self._rad_dict[ele] = sum(rad) / len(rad)

    def load_voids_channels_from_file(self):
        """
        读取origin.net文件
        Read interstices and channel segments from net file calculated by cavd
        :param filename_cavd: NET filename
        :return: dict, interstices and channel segments
        """
        voids_dict = {}
        channels_dict = {}
        flag_p = 0
        flag_n = 0
        file = open(self._filename_cavd, 'r')
        labels = set()
        for line in file.readlines():
            if 'Interstitial' in line:
                flag_p = 1
                flag_n = 0
                continue
            if 'Connection' in line:
                flag_p = 0
                flag_n = 1
                continue
            if flag_p == 1:
                line = line.split()
                if len(line) > 3:
                    void = Void()
                    void.id = int(line[0])
                    void.label = int(line[1])
                    void.coord = [np.float64(line[2]), np.float64(line[3]), np.float64(line[4])]
                    void.radii = np.float64(line[5])
                    void.rec_radii = 1 / np.float64(line[5])
                    voids_dict[void.id] = void
                    labels.add(void.label)
            if flag_n == 1:
                line = line.split()
                if len(line) > 4:
                    channel = Channel()
                    channel.start = int(line[0])
                    channel.end = int(line[1])
                    channel.phase = [int(line[2]), int(line[3]), int(line[4])]
                    channel.coord = [np.float64(line[5]), np.float64(line[6]), np.float64(line[7])]
                    channel.radii = np.float64(line[8])
                    channel.rec_radii = 1 / np.float64(line[8])
                    channel.dist_radii = np.float64(line[9]) / np.float64(line[8])
                    channel.dist = np.float64(line[9])  # ***
                    channels_dict[(channel.start, channel.end)] = channel
        self._voids = voids_dict
        self._channels = channels_dict
        self._void_label = sorted(list(labels))
        # print(self._void_label)

    def init_voids_channels(self):
        i = 0
        for channel_id, channel in self._channels.items():  # 计算每一条通道段的label
            if self._voids[channel.start].label < self._voids[channel.end].label:
                key = (self._voids[channel.start].label, self._voids[channel.end].label,
                       round(channel.dist, 0))  # 起始点label 和长度
            else:
                key = (self._voids[channel.end].label, self._voids[channel.start].label,
                       round(channel.dist, 0))
            if key not in self._nonequalchannels.keys():
                channel.label = i
                self._nonequalchannels[key] = {"label": i}  # 非等价通道段
                i += 1
            else:
                channel.label = self._nonequalchannels[key]["label"]

    def del_ion(self):
        # 导入晶体结构，去除迁移离子
        structure = copy.deepcopy(self._struc)
        del_idx = []
        for idx, site in enumerate(structure):
            if site.specie.element.value == self._moveion:
                del_idx.append(idx)
        for idx in del_idx[::-1]:
            del structure[idx]
        # w = CifWriter(structure)#保存cif文件
        # w.write_file(r"D:\apaper\cif\test_cif\mystructure.cif")
        self._struc_del_ion = structure

    def del_crystal_ion(self):
        # 导入晶体结构，去除迁移离子
        structure = copy.deepcopy(self._crystal)
        del_idx = []
        for idx, site in enumerate(structure):
            if site.specie.element.value == self._moveion:
                del_idx.append(idx)
        for idx in del_idx[::-1]:
            del structure[idx]
        # w = CifWriter(structure)#保存cif文件
        # w.write_file(r"D:\apaper\cif\test_cif\mystructure.cif")
        self._crystal_del_ion = structure

    def save_adjacency_matrix2(self, filename_cavd):
        prefixname = filename_cavd.replace("_origin.net", "")
        with open(prefixname + '_adjacency_void_atoms2.txt', 'w') as f:
            for id, label in enumerate(self._void_label):
                if len(self._voids_neighbor_atoms[label][0]) == 0:
                    self._voids_neighbor_atoms[label][0] = [0]
                    self._voids_neighbor_atoms[label][1] = [0]
                f.write(str(id))
                f.write('\t')
                f.write(' '.join(map(str, self._voids[label].coord)))
                f.write('\t')
                f.write(' '.join(map(str, self._voids_neighbor_atoms[label][0])))
                f.write('\t')
                f.write(' '.join(map(str, self._voids_neighbor_atoms[label][1])))
                f.write('\t')
                f.write(str(self._voids_neighbor_atoms[label][2]))
                f.write('\n')

        with open(prefixname + '_adjacency_channel_atoms2.txt', 'w') as f:
            channels = []
            for id, val in self._channels.items():
                par = (self._void_label.index(self._voids[id[0]].label), self._void_label.index(self._voids[id[1]].label))
                if par not in channels:
                    channels.append(par)
                    if len(self._channels_neighbor_atoms[val.label][0]) == 0:
                        self._channels_neighbor_atoms[val.label][0] = [0]
                        self._channels_neighbor_atoms[val.label][1] = [0]
                    f.write(str(par))
                    f.write('\t')
                    f.write(' '.join(map(str, val.coord)))
                    f.write('\t')
                    f.write(' '.join(map(str, self._channels_neighbor_atoms[val.label][0])))
                    f.write('\t')
                    f.write(' '.join(map(str, self._channels_neighbor_atoms[val.label][1])))
                    f.write('\t')
                    f.write(str(self._channels_neighbor_atoms[val.label][2]))
                    f.write('\n')

    def void_channal_neighbor_atoms(self):
        for id, val in self._voids.items():
            if val.label not in self._voids_neighbor_atoms:
                self._voids_neighbor_atoms[val.label] = self.neighbor_atoms(val.coord, val.radii)
        for id, val in self._channels.items():
            if val.label not in self._channels_neighbor_atoms:
                self._channels_neighbor_atoms[val.label] = self.neighbor_atoms(val.coord, val.radii)
            if self._channels_neighbor_atoms[val.label][-1]:
                val.occupy = True

    def neighbor_atoms(self, coord, radii, diff='diff'):
        # 基于截断距离构建化学环境表示
        site = PeriodicSite('Ar', coord, self._struc_del_ion.lattice)
        nbrs = self._crystal_del_ion.get_neighbors(site, r=8.0, include_index=True)  # 需要修改 get_neighbor_list,防止完全重合离子被删除
        nbrs = sorted(nbrs, key=lambda x: x[1])
        n_atoms = [[], []]
        for atom in nbrs:
            if diff == 'diff':  # 空隙空间判定
                try:
                    diff = atom.nn_distance - radii - self._rad_dict[atom.species.formula]
                except:
                    ele = atom.species.formula
                    diff = atom.nn_distance - radii - self._rad_dict[ele.strip(string.digits)]
                if diff < 1:  # 容差1A
                    n_atoms[0].append(atom.specie.element.number)
                    n_atoms[1].append(round(atom.nn_distance, 6))
            else:
                n_atoms[0].append(atom.specie.element.number)
                n_atoms[1].append(round(atom.nn_distance, 6))
        if len(n_atoms[0]) > 12:
            n_atoms[0] = n_atoms[0][:12]
            n_atoms[1] = n_atoms[1][:12]
        n_atoms.append(radii)
        if len(n_atoms[0]) > 0 and n_atoms[0][0] == Element(self._moveion).Z and n_atoms[1][0] < 0.5:
            n_atoms.append(True)
        else:
            n_atoms.append(False)
        return n_atoms

    def get_dis(self, p1, p2):
        temp_site1 = PeriodicSite('Ar', p1, self._struc_del_ion.lattice)
        temp_site2 = PeriodicSite('Ar', p2, self._struc_del_ion.lattice)
        dis = temp_site1.distance(temp_site2)
        return round(dis, 6)

    def cal_save(self):
        self.void_channal_neighbor_atoms()  # 计算间隙瓶颈的邻接原子
        self.save_adjacency_matrix2(self._filename_cavd)  # 保存对称性简化间隙网络邻接矩阵


if __name__ == '__main__':
    folder_path = 'origin_net/O_12195/'
    save_path = 'IN_data/O_12195/'
    npy_path = 'npy/O_12195/'
    file_names = os.listdir(folder_path)
    for file_name in file_names:
        file_path = folder_path + file_name
        cif_name = file_name[:-11]
        print(cif_name)
        #cal_all(file_path, save_path, cif_name, npy_path)
        print(cif_name + '间隙网络数据提取完成！')
    # filename = 'copy-data/K/origin_net/icsd_61556_origin.net'
    # cal_all(filename)

