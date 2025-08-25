import numpy as np
import pandas as pd
from sklearn.metrics import r2_score
from sklearn.metrics import mean_absolute_error
from sklearn.metrics import mean_squared_error
data = pd.read_csv('mid_out/test_predictions_4.csv').values
print(len(data))
targets = []
all_targets = []
outputs = []
all_outputs = []
all_data = []
for i in range(len(data)):
    if abs(data[i][2]-data[i][1]) < 0.55:
        targets.append(data[i][1])
        outputs.append(data[i][2])
        all_targets.append(targets)
        all_outputs.append(outputs)
        targets = []
        outputs = []
    else:
        continue
all_targets = np.concatenate(all_targets)
print(len(data)-len(all_targets))
all_outputs = np.concatenate(all_outputs)
r2 = round(r2_score(all_targets, all_outputs), 4)
print(r2)





