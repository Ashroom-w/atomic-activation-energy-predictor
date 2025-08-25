import torch
import torch.nn.functional as F
a = torch.ones(2)
print(torch.tensor([0.5, 0.5]))
weight = F.softmax(a, dim=0)
print(weight)
