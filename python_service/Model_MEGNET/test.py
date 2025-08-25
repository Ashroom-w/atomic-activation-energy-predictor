import argparse
import os

import torch
import numpy as np
import pandas as pd
from torch.utils.data import DataLoader
from data_loader import load_data
from model import MEGNET_Conv

# 解析参数
parser = argparse.ArgumentParser()
parser.add_argument('--device', type=str, default='cuda', choices=['cuda', 'cpu'], help='Inference device (cuda/cpu)')
parser.add_argument('--dataset', type=str, required=True, help='Path to dataset')
parser.add_argument('--batch_size', type=int, default=64, help='Batch size for inference')
parser.add_argument('--output_path', type=str, required=True, help='Path to save predictions')
args = parser.parse_args()

# 检查设备
device = torch.device(args.device if torch.cuda.is_available() else 'cpu')

# 数据加载函数
def meg_collate(batch):
    batch_cs_x = []
    batch_cs_edge_index = []
    batch_cs_edge_attr = []
    batch_cs_global_attr = []
    batch_targets = []
    batch_ids = []
    cs_node_batch = []
    cs_total_count = 0

    for i, (cs_x, cs_edge_index, cs_edge_attr, cs_global_attr, targets, ids) in enumerate(batch):
        batch_cs_x.append(cs_x)
        batch_cs_edge_index.append(cs_edge_index + cs_total_count)
        batch_cs_edge_attr.append(cs_edge_attr)
        batch_cs_global_attr.append(cs_global_attr)
        batch_targets.append(targets)
        batch_ids.append(ids)
        cs_node_batch += [i] * len(cs_x)
        cs_total_count += len(cs_x)

    return (
        torch.Tensor(np.concatenate(batch_cs_x, axis=0)),
        torch.LongTensor(np.concatenate(batch_cs_edge_index, axis=1)),
        torch.Tensor(np.concatenate(batch_cs_edge_attr, axis=0)),
        torch.Tensor(np.concatenate(batch_cs_global_attr, axis=0)).reshape(-1, 2),
        torch.LongTensor(cs_node_batch)
    ), torch.Tensor(np.concatenate(batch_targets, axis=0)), batch_ids


# 加载数据
dataset = load_data.load_data_MEGNET(args.dataset)
test_loader = DataLoader(dataset, batch_size=args.batch_size, shuffle=False, collate_fn=meg_collate)

# 在模型初始化之前获取特征维度
args.cs_x_features_dim = dataset[0][0].shape[1]
args.cs_edge_features_dim = dataset[0][2].shape[1]
args.cs_global_features_dim = dataset[0][3].shape[0]

# 加载模型
current_dir = os.path.dirname(os.path.abspath(__file__))
model_path = os.path.join(current_dir, 'saved_model', 'MEGNET_best.pth')
model = MEGNET_Conv.MEGNet(args).to(args.device)
model.load_state_dict(torch.load(model_path, map_location=args.device))
model.eval()

# 推理过程
def run_inference(loader):
    all_outputs, all_targets, all_ids = [], [], []
    with torch.no_grad():
        for input_data, targets, ids in loader:
            input_data = [d.to(args.device) for d in input_data]
            outputs = model(*input_data).cpu().numpy()
            all_outputs.append(outputs)
            all_targets.append(targets.cpu().numpy())
            all_ids.extend(ids)
    return np.concatenate(all_outputs), np.concatenate(all_targets), all_ids


# 运行推理
predictions, targets, ids = run_inference(test_loader)

# 保存结果
df_predictions = pd.DataFrame({"id": ids, "targets": targets, "prediction": predictions})
df_predictions.to_csv(args.output_path, index=False)

print(f"Predictions saved to {args.output_path}")
