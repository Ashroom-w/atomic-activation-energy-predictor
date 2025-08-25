import argparse
import csv
import json
import os
import time
import pandas as pd
import torch
import torch.nn.functional as F
from data_loader import load_data
from torch.utils.data import DataLoader
from model import CS_Conv, IN_Conv, Merge_Model, CGCNN_Conv, IN_CGCNN_Conv, GATGNN_Conv, GeoCGNN_Conv
import numpy as np
import random
import csv
from sklearn.metrics import r2_score
from sklearn.metrics import mean_absolute_error
from sklearn.metrics import mean_squared_error
from sklearn.model_selection import train_test_split
parser = argparse.ArgumentParser()
parser.add_argument('--seed', type=int, default=666, help='random_seed')
parser.add_argument('--batch_size', type=int, default=128, help='batch_size')
parser.add_argument('--nhid', type=int, default=128, help='dimension')
parser.add_argument('--lr', type=float, default=1e-4, help='learning_rate')
parser.add_argument('--weight_decay', type=float, default=0, help='weight_decay')
parser.add_argument('--epochs', type=int, default=20, help='number of training epochs')
parser.add_argument('--device', type=str, default='cuda', help='training devices')
parser.add_argument('--dataset', type=str, default='data', help='the path of dataset')
parser.add_argument('--neighbors', type=int, default=12, help='the max number of neighbors')
parser.add_argument('--num_classes', type=int, default=3, help='the number of classes')
parser.add_argument('--cat_or_add', type=str, default="cat")
parser.add_argument("--n_MLP_LR", type=int, default=2)
parser.add_argument("--n_grid_K", type=int, default=4)
parser.add_argument("--n_Gaussian", type=int, default=64)
parser.add_argument("--node_activation", type=str, default="Sigmoid")
parser.add_argument("--MLP_activation", type=str, default="Elu")
parser.add_argument("--use_node_batch_norm", type=bool, default=True)
parser.add_argument("--use_edge_batch_norm", type=bool, default=True)
parser.add_argument("--cutoff", type=int, default=8)
parser.add_argument("--N_block", type=int, default=6)
parser.add_argument("--n_hidden_feat", type=int, default=128, help='the dimension of node features')
parser.add_argument("--conv_bias", type=bool, default=False, help='use bias item or not in the linear layer')
args = parser.parse_args()


def cal_GeoCGNN_train(loader):
    cs_model.train()
    loss_train = 0.0
    for input, targets, ids in loader:
        cs_optimizer.zero_grad()
        cs_x = input[0].to(args.device)
        cs_edge_distance = input[1].to(args.device)
        cs_edge_sources = input[2].to(args.device)
        cs_edge_targets = input[3].to(args.device)
        cs_combine_sets = input[4].to(args.device)
        cs_plane_wave = input[5].to(args.device)
        cs_node_counts = input[6].to(args.device)
        cs_node_batch = input[7].to(args.device)
        targets = targets.to(args.device)
        outputs = cs_model(cs_x, cs_edge_sources, cs_edge_targets, cs_edge_distance, cs_node_batch, cs_node_counts, cs_combine_sets, cs_plane_wave)
        loss = F.l1_loss(outputs, targets)
        loss.backward()
        cs_optimizer.step()
        loss_train += F.l1_loss(outputs, targets, reduction='sum').item()
    return loss_train


def cal_GeoCGNN_eval(loader):
    cs_model.eval()
    loss_eval = 0.0
    testResult = []
    true_value = []
    with torch.no_grad():
        for input, targets, ids in loader:
            cs_optimizer.zero_grad()
            cs_x = input[0].to(args.device)
            cs_edge_distance = input[1].to(args.device)
            cs_edge_sources = input[2].to(args.device)
            cs_edge_targets = input[3].to(args.device)
            cs_combine_sets = input[4].to(args.device)
            cs_plane_wave = input[5].to(args.device)
            cs_node_counts = input[6].to(args.device)
            cs_node_batch = input[7].to(args.device)
            targets = targets.to(args.device)
            out = cs_model(cs_x, cs_edge_sources, cs_edge_targets, cs_edge_distance,
                               cs_node_batch, cs_node_counts, cs_combine_sets, cs_plane_wave)
            loss_eval += F.l1_loss(out, targets, reduction='sum').item()
            for i in range(len(out)):
                testResult.append(out[i].cpu().numpy())
                true_value.append(targets[i].cpu().numpy())
        r2 = round(r2_score(true_value, testResult), 4)
        return loss_eval, r2


def save_data(loader):
    cs_model.eval()
    loss_eval = 0.0
    all_outputs = []
    all_targets = []
    all_ids = []
    with torch.no_grad():
        for input, targets, ids in loader:
            cs_optimizer.zero_grad()
            cs_x = input[0].to(args.device)
            cs_edge_distance = input[1].to(args.device)
            cs_edge_sources = input[2].to(args.device)
            cs_edge_targets = input[3].to(args.device)
            cs_combine_sets = input[4].to(args.device)
            cs_plane_wave = input[5].to(args.device)
            cs_node_counts = input[6].to(args.device)
            cs_node_batch = input[7].to(args.device)
            targets = targets.to(args.device)
            out = cs_model(cs_x, cs_edge_sources, cs_edge_targets, cs_edge_distance,
                           cs_node_batch, cs_node_counts, cs_combine_sets, cs_plane_wave)
            loss_eval += F.l1_loss(out, targets, reduction='sum').item()
            outputs = out.to(torch.device("cpu")).numpy()
            targets = targets.to(torch.device("cpu")).numpy()
            all_outputs.append(outputs)
            all_targets.append(targets)
            all_ids.extend(ids)
        all_outputs = np.concatenate(all_outputs)
        all_targets = np.concatenate(all_targets)
    return all_outputs, all_targets, all_ids


def geo_collate(batch):
    # 晶体结构的batch
    batch_cs_x = []
    batch_cs_edge_distance = []
    batch_cs_edge_sources = []
    batch_cs_edge_targets = []
    batch_cs_combine_sets = []
    batch_cs_plane_wave = []
    cs_node_batch = []
    cs_node_counts = []

    batch_targets = []
    batch_ids = []

    cs_total_count, in_total_count = 0, 0
    for i, (cs_x, cs_edge_distance, cs_edge_sources, cs_edge_targets, cs_combine_sets, cs_plane_wave, targets, ids) in enumerate(batch):
        batch_cs_x.append(cs_x)
        batch_cs_edge_distance.append(cs_edge_distance)
        batch_cs_edge_sources.append(cs_edge_sources + cs_total_count)
        batch_cs_edge_targets.append(cs_edge_targets + cs_total_count)
        batch_cs_combine_sets.append(cs_combine_sets)
        batch_cs_plane_wave.append(cs_plane_wave)
        cs_node_batch += [i] * len(cs_x)
        cs_node_counts.append(len(cs_x))
        cs_total_count += len(cs_x)

        batch_targets.append(targets)
        batch_ids.append(ids)

    batch_cs_x = np.concatenate(batch_cs_x, axis=0)
    batch_cs_edge_distance = np.concatenate(batch_cs_edge_distance, axis=0)
    batch_cs_edge_sources = np.concatenate(batch_cs_edge_sources, axis=0)
    batch_cs_edge_targets = np.concatenate(batch_cs_edge_targets, axis=0)
    batch_cs_combine_sets = np.concatenate(batch_cs_combine_sets, axis=0)
    batch_cs_plane_wave = np.concatenate(batch_cs_plane_wave, axis=0)

    # batch_targets = np.concatenate(batch_targets, axis=0)

    batch_cs_x = torch.Tensor(batch_cs_x)
    batch_cs_edge_distance = torch.Tensor(batch_cs_edge_distance)
    batch_cs_edge_sources = torch.LongTensor(batch_cs_edge_sources)
    batch_cs_edge_targets = torch.LongTensor(batch_cs_edge_targets)
    batch_cs_combine_sets = torch.Tensor(batch_cs_combine_sets)
    batch_cs_plane_wave = torch.Tensor(batch_cs_plane_wave)
    cs_node_batch = torch.LongTensor(cs_node_batch)
    cs_node_counts = torch.LongTensor(cs_node_counts)
    batch_targets = torch.Tensor(batch_targets)

    return (batch_cs_x, batch_cs_edge_distance, batch_cs_edge_sources, batch_cs_edge_targets, \
           batch_cs_combine_sets, batch_cs_plane_wave, cs_node_counts, cs_node_batch), \
           batch_targets, batch_ids


if __name__ == '__main__':
    args.dataset_path = args.dataset
    config_path = 'mp_config_onehot.json'
    with open(config_path) as f:
        config = json.load(f)
    dataset = load_data.load_data_GeoCGNN(args.dataset_path, config)
    for i in range(1, 2):
        args.seed = i

        train_set, val_set = train_test_split(dataset, train_size=0.8, random_state=args.seed)
        val_set, test_set = train_test_split(val_set, train_size=0.5, random_state=args.seed)

        train_loader = DataLoader(train_set, batch_size=args.batch_size, shuffle=True, collate_fn=geo_collate)
        val_loader = DataLoader(val_set, batch_size=args.batch_size, shuffle=False, collate_fn=geo_collate)
        test_loader = DataLoader(test_set, batch_size=args.batch_size, shuffle=False, collate_fn=geo_collate)

        print("train-val-test:", len(train_set), '-', len(val_set), '-', len(test_set))
        args.cs_x_features_dim = dataset[0][0].shape[1]

        print(f"===============================================seed{args.seed}===============================================")
        # 1、晶体结构模型训练
        print("Crystal structure model starts training!")
        cs_model = GeoCGNN_Conv.GeoCGNN(args).to(args.device)
        cs_optimizer = torch.optim.Adam(cs_model.parameters(), lr=args.lr, weight_decay=args.weight_decay)
        cs_scheduler = torch.optim.lr_scheduler.StepLR(cs_optimizer, step_size=100, gamma=0.5)
        t = time.time()

        for epoch in range(args.epochs):
            train_loss = cal_GeoCGNN_train(train_loader)
            val_loss, r2_val = cal_GeoCGNN_eval(val_loader)
            test_loss, r2_test = cal_GeoCGNN_eval(test_loader)
            cs_scheduler.step()
            print('Epoch:{:03d}'.format(epoch),
                  'train_mae:{:3f}'.format(train_loss / len(train_set)),
                  'val_mae:{:3f}'.format(val_loss / len(val_set)),
                  'r2_val:{:3f}'.format(r2_val),
                  'test_mae:{:3f}'.format(test_loss / len(test_set)),
                  'r2_test:{:3f}'.format(r2_test),
                  'lr:{:.6f}'.format(cs_optimizer.param_groups[0]['lr']),
                  'time:{:.3f}'.format(time.time() - t))

        torch.save(cs_model, 'saved_model/GeoCGNN{1}.pth')

        #all_train_outputs, all_train_targets, all_train_ids = save_data(train_loader)
        #df_predictions = pd.DataFrame({"id": all_train_ids, "targets": all_train_targets, "prediction": all_train_outputs})
        #df_predictions.to_csv(f"mid_out/train_predictions_{args.seed}.csv", index=False)

        #all_val_outputs, all_val_targets, all_val_ids = save_data(val_loader)
        #df_predictions = pd.DataFrame({"id": all_val_ids, "targets": all_val_targets, "prediction": all_val_outputs})
        #df_predictions.to_csv(f"mid_out/val_predictions_{args.seed}.csv", index=False)

        #all_test_outputs, all_test_targets, all_test_ids = save_data(test_loader)
        #df_predictions = pd.DataFrame({"id": all_test_ids, "targets": all_test_targets, "prediction": all_test_outputs})
        #df_predictions.to_csv(f"mid_out/test_predictions_{args.seed}.csv", index=False)

        #print("all data have saved successfully!")

