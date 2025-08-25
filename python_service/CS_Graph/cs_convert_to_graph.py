from __future__ import print_function, division
import json
import os
import sys
import warnings
import numpy as np
from pymatgen.core import Structure

if not sys.warnoptions:
    warnings.simplefilter("ignore")


class GaussianDistance(object):
    def __init__(self, dmin, dmax, step, var=None):
        assert dmin < dmax
        assert dmax - dmin > step
        self.filter = np.linspace(dmin, dmax, 100)
        if var is None:
            var = step
        self.var = var

    def expand(self, distances):
        return np.exp(-(distances[..., np.newaxis] - self.filter) ** 2 / self.var ** 2)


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
        self._decodedict = {idx: atom_type for atom_type, idx in self._embedding.items()}

    def state_dict(self):
        return self._embedding

    def decode(self, idx):
        if not hasattr(self, '_decodedict'):
            self._decodedict = {idx: atom_type for atom_type, idx in self._embedding.items()}
        return self._decodedict[idx]


class AtomCustomJSONInitializer(AtomInitializer):
    def __init__(self, elem_embedding_file):
        with open(elem_embedding_file) as f:
            elem_embedding = json.load(f)
        elem_embedding = {int(key): value for key, value in elem_embedding.items()}
        atom_types = set(elem_embedding.keys())
        super(AtomCustomJSONInitializer, self).__init__(atom_types)
        for key, value in elem_embedding.items():
            self._embedding[key] = np.array(value, dtype=float)


def atoms_edges_init():
    atom_init_file = 'elemental_embedding_1MEGNet_layer.json'
    assert os.path.exists(atom_init_file), 'elemental_embedding_1MEGNet_layer.json does not exist!'
    ari = AtomCustomJSONInitializer(atom_init_file)
    gdf = GaussianDistance(dmin=0, dmax=8, step=0.2)
    return ari, gdf
 

def get_cs_graph(cif_path, file_name, output_dir, max_num_nbr, radius, ari, gdf):
    """
    生成晶体结构的节点和边文件，保存到指定目录，并返回文件路径。

    :param cif_path: 输入文件夹路径
    :param file_name: 输入的 CIF 文件名
    :param output_dir: 输出文件夹路径
    :param max_num_nbr: 最大邻居数
    :param radius: 搜索半径
    :param ari: 原子特征初始化对象
    :param gdf: 高斯距离对象
    :return: 包含节点文件和边文件路径的字典
    """
    # 校验 max_num_nbr 和 radius 的值
    if not isinstance(max_num_nbr, int) or max_num_nbr <= 0:
        raise ValueError(f"Invalid max_num_nbr: {max_num_nbr}, it must be a positive integer.")
    if not isinstance(radius, (float, int)) or radius <= 0:
        raise ValueError(f"Invalid radius: {radius}, it must be a positive number.")

    os.makedirs(output_dir, exist_ok=True)  # 确保输出目录存在
    files_path = os.path.join(cif_path, file_name)
    crystal = Structure.from_file(files_path)

    # 去除文件扩展名
    file_name_no_ext = os.path.splitext(file_name)[0]  # 去掉 .cif

    # 生成节点文件
    atom_fea = np.vstack([ari.get_atom_fea(crystal[i].specie.number) for i in range(len(crystal))])
    nodes_file = os.path.join(output_dir, f"{file_name_no_ext}_nodes.txt")  # 拼接去掉扩展名的文件名
    with open(nodes_file, "w") as file:
        for i in range(len(atom_fea)):
            file.write(f"{i}\t{crystal[i].specie.number}\t{' '.join(map(str, atom_fea[i]))}\n")

    # 生成边文件
    edges_file = os.path.join(output_dir, f"{file_name_no_ext}_edges.txt")  # 拼接去掉扩展名的文件名
    a = list(map(lambda x: np.repeat(x, max_num_nbr), np.arange(len(atom_fea))))
    a = np.concatenate(a).reshape(1, -1)
    all_nbrs = crystal.get_all_neighbors(radius, include_index=True)
    all_nbrs = [sorted(nbrs, key=lambda x: x[1]) for nbrs in all_nbrs]
    nbr_fea_idx, nbr_fea = [], []

    for nbr in all_nbrs:
        if len(nbr) < max_num_nbr:
            warnings.warn(f'{files_path} not find enough neighbors to build graph. Consider increasing radius.')
            nbr_fea_idx.append(list(map(lambda x: x[2], nbr)) + [0] * (max_num_nbr - len(nbr)))
            nbr_fea.append(list(map(lambda x: x[1], nbr)) + [radius + 1.] * (max_num_nbr - len(nbr)))
        else:
            nbr_fea_idx.append(list(map(lambda x: x[2], nbr[:max_num_nbr])))
            nbr_fea.append(list(map(lambda x: x[1], nbr[:max_num_nbr])))

    nbr_fea_idx, nbr_fea = np.array(nbr_fea_idx), np.array(nbr_fea)
    nbr_fea = gdf.expand(nbr_fea)
    nbr_fea = np.reshape(nbr_fea, (-1, 100))
    nbr_fea_idx = np.reshape(nbr_fea_idx, (1, -1))

    with open(edges_file, "w") as file:
        for i in range(len(nbr_fea)):
            file.write(f"({a[0][i]}, {nbr_fea_idx[0][i]})\t{' '.join(map(str, nbr_fea[0]))}\n")

    # 返回文件路径
    return {"nodes_file": nodes_file, "edges_file": edges_file}
