import argparse
import torch
import numpy as np
import pandas as pd
import json
from torch.utils.data import DataLoader
from data_loader import load_data
from model import GATGNN_Conv


def gat_collate(batch):
    batch_cs_x = []
    batch_cs_edge_source = []
    batch_cs_edge_target = []
    batch_cs_edge_attr = []
    batch_cs_global_feature = []
    batch_targets = []
    batch_ids = []
    cs_node_batch = []
    cs_total_count = 0
    for i, (cs_x, cs_edge_index, cs_edge_attr, cs_global_feature, targets, ids) in enumerate(batch):
        batch_cs_x.append(cs_x)

        cs_edge_source = cs_edge_index[0]
        cs_edge_target = cs_edge_index[1]

        batch_cs_edge_source.append(cs_edge_source + cs_total_count)
        batch_cs_edge_target.append(cs_edge_target + cs_total_count)

        batch_cs_edge_attr.append(cs_edge_attr)

        batch_cs_global_feature.append(cs_global_feature)

        batch_targets.append(targets)
        batch_ids.append(ids)

        cs_node_batch += [i] * len(cs_x)
        cs_total_count += len(cs_x)

    batch_cs_x = np.concatenate(batch_cs_x, axis=0)
    batch_cs_edge_attr = np.concatenate(batch_cs_edge_attr, axis=0)
    batch_cs_edge_source = np.concatenate(batch_cs_edge_source, axis=0)
    batch_cs_edge_target = np.concatenate(batch_cs_edge_target, axis=0)
    batch_cs_global_feature = np.concatenate(batch_cs_global_feature, axis=0)
    batch_targets = np.concatenate(batch_targets, axis=0)

    batch_cs_x = torch.Tensor(batch_cs_x)
    batch_cs_edge_source = torch.LongTensor(batch_cs_edge_source)
    batch_cs_edge_target = torch.LongTensor(batch_cs_edge_target)
    batch_cs_edge_attr = torch.Tensor(batch_cs_edge_attr)
    batch_cs_global_feature = torch.Tensor(batch_cs_global_feature)
    batch_targets = torch.Tensor(batch_targets)
    cs_node_batch = torch.LongTensor(cs_node_batch)

    return (batch_cs_x, batch_cs_edge_source, batch_cs_edge_target, batch_cs_edge_attr, batch_cs_global_feature, cs_node_batch), batch_targets, batch_ids

def predict(model_path, dataset_path, output_path, device='cuda'):
    config_path = 'mp_config_onehot.json'
    with open(config_path) as f:
        config = json.load(f)
    dataset = load_data.load_data_GATGNN(dataset_path, config)
    test_loader = DataLoader(dataset, batch_size=64, shuffle=False, collate_fn=gat_collate)

    device = torch.device(device if torch.cuda.is_available() else 'cpu')

    model = torch.load(model_path, map_location=device)
    model.to(device)
    model.eval()

    all_outputs = []
    all_targets = []
    all_ids = []

    with torch.no_grad():
        for input, targets, ids in test_loader:
            cs_x = input[0].to(device)
            cs_edge_sources = input[1].to(device)
            cs_edge_targets = input[2].to(device)
            cs_edge_attr = input[3].to(device)
            cs_global_feature = input[4].to(device)
            cs_node_batch = input[5].to(device)
            out = model(cs_x, cs_edge_sources, cs_edge_targets, cs_edge_attr, cs_global_feature, cs_node_batch)
            all_outputs.append(out.cpu().numpy())
            all_targets.append(targets.numpy())
            all_ids.extend(ids)

    all_outputs = np.concatenate(all_outputs)
    all_targets = np.concatenate(all_targets)
    df_predictions = pd.DataFrame({"id": all_ids, "targets": all_targets, "prediction": all_outputs})
    df_predictions.to_csv(output_path, index=False)
    print(f"Predictions saved to {output_path}")

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description="Test GATGNN Model")
    parser.add_argument('--dataset', type=str, required=True, help='Path to the test dataset')
    parser.add_argument('--output_path', type=str, required=True, help='Path to save the prediction results')
    parser.add_argument('--model_path', type=str, default='saved_model/GATGNN{1}.pth', help='Path to the trained model')
    parser.add_argument('--device', type=str, default='cuda', help='Device to use for inference')

    args = parser.parse_args()
    predict(args.model_path, args.dataset, args.output_path, args.device)
