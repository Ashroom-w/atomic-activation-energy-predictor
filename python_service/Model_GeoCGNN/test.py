import argparse
import torch
import numpy as np
import pandas as pd
import json
from torch.utils.data import DataLoader
from data_loader import load_data
from model import GeoCGNN_Conv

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

def predict(model_path, dataset_path, output_path, device='cuda'):
    config_path = 'mp_config_onehot.json'
    with open(config_path) as f:
        config = json.load(f)

    dataset = load_data.load_data_GeoCGNN(dataset_path, config)
    test_loader = DataLoader(dataset, batch_size=64, shuffle=False, collate_fn=geo_collate)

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
            cs_edge_distance = input[1].to(device)
            cs_edge_sources = input[2].to(device)
            cs_edge_targets = input[3].to(device)
            cs_combine_sets = input[4].to(device)
            cs_plane_wave = input[5].to(device)
            cs_node_counts = input[6].to(device)
            cs_node_batch = input[7].to(device)

            out = model(cs_x, cs_edge_sources, cs_edge_targets, cs_edge_distance,
                        cs_node_batch, cs_node_counts, cs_combine_sets, cs_plane_wave)

            all_outputs.append(out.cpu().numpy())
            all_targets.append(targets.numpy())
            all_ids.extend(ids)

    all_outputs = np.concatenate(all_outputs)
    all_targets = np.concatenate(all_targets)

    df_predictions = pd.DataFrame({"id": all_ids, "targets": all_targets, "prediction": all_outputs})
    df_predictions.to_csv(output_path, index=False)
    print(f"Predictions saved to {output_path}")


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description="Test GeoCGNN Model")
    parser.add_argument('--dataset', type=str, required=True, help='Path to the test dataset')
    parser.add_argument('--output_path', type=str, required=True, help='Path to save the prediction results')
    parser.add_argument('--model_path', type=str, default='saved_model/GeoCGNN{1}.pth', help='Path to the trained model')
    parser.add_argument('--device', type=str, default='cuda', help='Device to use for inference')

    args = parser.parse_args()
    predict(args.model_path, args.dataset, args.output_path, args.device)
