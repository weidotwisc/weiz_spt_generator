# codenn
use NNs to improve code analysis

(1) Use spaghetti.py to create 8 csv files for GNN
```
python ~/codenn/scripts/spt/spaghetti.py spts_tiny.txt(spts files list)  csvs_tiny(output dir)
```
# 8 csv file explanation:
I digged out something that i wrote a while before (from gnn_experiment_codenet channel, and finally from https://github.com/IBM/Project_CodeNet/issues/22#issuecomment-866035171)
```
(1) edge.csv:
Each line is a pair of (source node ID, target node ID)
(2) node-feat.csv:
Each line is a feature vector of a node. Each node contains 4 features: (i) is it a token (ii) token type (iii) parsing rule type (iv) is it a reserved word
(3) node_dfs_order.csv:
Each line is the DFS ID of a node.
(4) num-edge-list.csv:
Each line is the number of edges in each SPT.
(5) graph-label.csv:
Each line is the class of a SPT.
(6) node_depth.csv:
Each line is the distance between the corresponding node and its SPT root.
(7) node_is_attributed.csv
Each line indicates if the node is a leaf node or an internal node.
(8) num-node-list.csv
Each line is the number of nodes in a SPT.
```
