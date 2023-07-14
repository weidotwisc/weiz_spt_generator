# codenn
use NNs to improve code analysis

(1) Use spaghetti.py to create 8 csv files for GNN
```
python ~/codenn/scripts/spt/spaghetti.py spts_tiny.txt(spts files list)  csvs_tiny(output dir)
```
# 8 csv file explanation:
I digged out something that i wrote a while before (from gnn_experiment_codenet channel)
```
(1) edge.csv: 
Each line is a pair of (source, target), the source / target is DFS ID
(2) node-feat.csv:
Each line is a feature vector of a node. The node is sorted based on DFS ID (e.g., the first line is DFS ID 0’s feature vector). 
Question: For this file, we can have however many columns (features of a node) ? 
(3) node_dfs_order.csv:
Each line is the DFS ID of a node in SPT.
Question: This file could be considered as the hidden ID column of node-feat.csv, node_depth.csv, node_is_attributed.csv ? 
#rows = Sum (# nodes in each SPT) 
(4) num-edge-list.csv:
Each line is number of edges in each SPT.
#rows = Sum(# edges in each SPT)
(5) graph-label.csv:
Each line is the “class”/problem_id of a SPT.
Question: It seems that strings are used for labels here. Can I use problem id string (e.g. “S1024") here (no guarantee the numbers are continuous) ? 
#rows = #SPT
(6) node_depth.csv:
Each line is the distance between the corresponding node and SPT root ? 
#rows = Sum (# nodes in each SPT) 
(7) node_is_attributed.csv
For#rows = Sum (# nodes in each SPT) 
(8) num-node-list.csv
Each line is number of number nodes in SPT.
#rows = #SPT
```
