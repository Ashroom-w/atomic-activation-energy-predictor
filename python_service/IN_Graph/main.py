import os, re
from monty.io import zopen
import numpy as np
from cavd.netio import *
from cavd.channel import Channel
from cavd.netstorage import AtomNetwork, connection_values_list
from cavd.local_environment import CifParser_new, LocalEnvirCom
from cavd.get_Symmetry import get_labeled_vornet
from pymatgen.core. structure import Structure
from origin_net_process import MigrationNetwork
from load_data import get_interitice_network

def cal_interstitial_networks(filename,
                     migrant,
                     save_directory,
                     ntol=0.02,
                     rad_flag=True,
                     lower=0,
                     upper=10.0,
                     rad_dict=None):
    # 确保保存目录存在
    if not os.path.exists(save_directory):
        os.makedirs(save_directory, exist_ok=True)

    with zopen(filename, "rt") as f:
        input_string = f.read()
    parser = CifParser_new.from_string(input_string)
    stru = parser.get_structures(primitive=False)[0]
    elements = stru.symbol_set
    sitesym = parser.get_sym_opt()
    if migrant not in elements:
        raise ValueError(
            "The input migrant ion not in the input structure! Please check it."
        )
    effec_radii, migrant_radius, migrant_alpha, nei_dises, coordination_list = LocalEnvirCom(
        stru, migrant)
    radii = {}
    if rad_flag:
        if rad_dict:
            radii = rad_dict
        else:
            radii = effec_radii
    atmnet = AtomNetwork.read_from_RemoveMigrantCif(filename, migrant, radii,
                                                    rad_flag)
    vornet, edge_centers, fcs, faces = atmnet.perform_voronoi_decomposition(
        True, ntol)
    # add_fcs_vornet = vornet.add_facecenters(faces)
    prefixname = os.path.join(save_directory, os.path.basename(filename).replace(".cif", ""))
    symprec = 0.01
    sym_vornet, voids = get_labeled_vornet(vornet, sitesym, symprec)
    writeNETFile(prefixname + "_origin.net", atmnet, sym_vornet)
    channels = Channel.findChannels2(vornet, atmnet, lower, upper, prefixname + ".net")
    Channel.writeToVESTA(channels, atmnet, prefixname)
    IN = MigrationNetwork(filename, prefixname + "_origin.net", migrant)
    IN.cal_save()
    in_x, in_edge_attr, in_edge_index = get_interitice_network(save_directory,
                                                               os.path.basename(filename).replace(".cif", ""), 12)
    return in_x, in_edge_attr, in_edge_index

#if __name__ == '__main__':
    #filename = 'test_cif\icsd_22.cif'
    #save_directory = 'test_cif'
    #in_x, in_edge_attr, in_edge_index = cal_interstitial_networks(
    #    filename=filename,
    #    migrant='Na',
    #    save_directory=save_directory,
    #    ntol=0.02,
    #    rad_flag=True,
    #    lower=0.4,
    #    upper=10.0,
    #    rad_dict=None
    #)
    # print(in_x.shape)
    # print(in_edge_attr)
    # print(in_edge_index)