import csv
import json
import os
import re
import pandas as pd
import torch
import numpy as np
from data_loader import data_utils, process_cif, GeoCGNN_data_utils
from torch_geometric.data import Data


def load_data_GeoCGNN(path, config):
    # 全局加载原子特征
    dataSet = []
    data_path = os.path.join(path, 'new_all_id_prop.csv')
    all_data = pd.read_csv(data_path,header=None).values
    for i in range(len(all_data)):
        one_data = []
        cif_id = all_data[i][0]
        cif_path = os.path.join(path, all_data[i][0]+'.cif')
        cs_x, cs_edge_distance, cs_edge_sources, cs_edge_targets, cs_combine_sets, cs_plane_wave = GeoCGNN_data_utils.process(config, cif_path)
        target = all_data[i][1]

        one_data.append(cs_x)
        one_data.append(cs_edge_distance)
        one_data.append(cs_edge_sources)
        one_data.append(cs_edge_targets)
        one_data.append(cs_combine_sets)
        one_data.append(cs_plane_wave)
        one_data.append(target)

        one_data.append(cif_id)
        dataSet.append(one_data)
        if len(dataSet) % 1000 == 0:
            print('The data is loading：', len(dataSet))
    print('All data has loaded completely！Totally having：', len(dataSet))
    return dataSet
