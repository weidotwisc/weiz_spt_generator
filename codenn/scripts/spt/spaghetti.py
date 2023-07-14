import json
import csv
import os
import sys
import shutil
global_labels_set=set()

global_max_token_index=-2
global_max_rule_index=-2
def handle_graph_label(src_file_name):
    global global_labels_set
    #label_old = src_file_name.split(os.sep)[-3]
    label_old = src_file_name.split(os.sep)[-2] # weiz 2021-03-23 with the "final" benchmark, the language folder was removed, thus p000x is right before the base file name.
    global_labels_set.add(label_old)
    print(label_old + " -> " + str(len(global_labels_set)-1))
    return (len(global_labels_set)-1)
    
    
def handle_one_graph(json_file_name, output_dir):
    global global_max_rule_index
    global global_max_token_index
    output_dir=output_dir+'/' # weiz 2021-04-08 make sure we always have a folder seperator
    f1=output_dir+"edge.csv" # weiz 2021-03-19 use edge.csv instead of edges.csv
    f2=output_dir+"node-feat.csv"
    f3=output_dir+"node_dfs_order.csv"
    f4=output_dir+"num-edge-list.csv"
    f5=output_dir+"graph-label.csv"
    f6=output_dir+"node_depth.csv"
    f7=output_dir+"node_is_attributed.csv"
    f8=output_dir+"num-node-list.csv"
    
    with open(json_file_name, "r") as f, \
    open(f1, 'a') as csv1, \
    open(f2, 'a') as csv2,  \
    open(f3, 'a') as csv3, \
    open(f4,'a') as csv4, \
    open(f5, 'a') as csv5, \
    open(f6, 'a') as csv6, \
    open(f7, 'a') as csv7, \
    open(f8, 'a') as csv8:
        w1 = csv.writer(csv1, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        w2 = csv.writer(csv2, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        w3 = csv.writer(csv3, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        w4 = csv.writer(csv4, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        w5 = csv.writer(csv5, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        w6 = csv.writer(csv6, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        w7 = csv.writer(csv7, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        w8 = csv.writer(csv8, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        data = json.load(f)
        #print(data)

        # label per graph
        src_file_name = data['graph']['src-file']
        graph_label = handle_graph_label(src_file_name)
        w5.writerow([graph_label])
        # Edges, f1
        edges=(data['graph']['edges'])
        for e in edges:
            #print(e['between'][0],e['between'][1])
            w1.writerow([e['between'][0],e['between'][1]])
        # Nodes, f2, f3, f6 , f7
        nodes=(data['graph']['nodes'])
        for n in nodes:
            # f2 node-feature : token_or_not, token_type_index(-2 if rule) rule_type_index(-2 if rule), is_reserved_word
            # 2021-05-19 weiz token_type_index: -1 is EOF, 0 is INVALID_TYPE, thus starting from 1
            #                 rule_type_index: starting from 0
            token_or_not=0
            token_type_index=-2
            rule_type_index=-2
            reserved_flag=0
            #print(n)
            if(n['node-type'] == 'Token'):
                token_or_not=1
            if(token_or_not==1):
                token_type_index=n['type-rule-index']
                if(token_type_index > global_max_token_index):
                    global_max_token_index = token_type_index
            else:
                rule_type_index=n['type-rule-index']
                if(rule_type_index > global_max_rule_index):
                    global_max_rule_index = rule_type_index
            if(n['reserved-word-flag']):
                reserved_flag=1
            w2.writerow([token_or_not, token_type_index, rule_type_index, reserved_flag])
            
            # f3 node dfs order
            dfs_idx=n['dfs-index']
            w3.writerow([dfs_idx])
            
            # f6 node depth
            depth = n['depth']
            w6.writerow([depth])
            
            # f7 node attributed: 1 for token, 0 for rule
            w7.writerow([token_or_not])
        # Per-Graph, f4, f5, f8
        num_of_edges=data['graph']['num-of-edges']
        w4.writerow([num_of_edges])
        num_of_nodes=data['graph']['num-of-nodes']
        w8.writerow([num_of_nodes])
        
# weiz 2021-05-19, make EOF: global_max_to        
def update_node_feature(output_dir):
    global global_max_token_index
    global global_max_rule_index
    output_dir=output_dir+'/' 
    
    f1=output_dir+"node-feat-updated.csv"
    f2=output_dir+"node-feat.csv"
    
    # f2 node-feature : token_or_not, token_type_index(-2 if rule) rule_type_index(-2 if rule), is_reserved_word
    with open(f1, "w") as fout, \
    open(f2, 'r') as fin:
        reader = csv.reader(fin)
        writer = csv.writer(fout, delimiter=',',
                            quotechar='|', quoting=csv.QUOTE_MINIMAL)
        for row in reader:
            #print(row)
            if(int(row[1]) == -1): # token EOF
                row[1]=global_max_token_index+1
            if(int(row[1]) == -2): # rule node, embed a token index
                row[1] = global_max_token_index + 2
            if(int(row[2]) == -2): # token node, embed a rule index
                row[2] = global_max_rule_index + 1
            #print(row[0], row[1], row[2], row[3])
            writer.writerow(row)
    
    shutil.move(f1, f2)

      
        
    

def main():
    if(len(sys.argv[1:]) !=2 ):
       print("Wrong number of arguments!")
       print("Usage: " + sys.argv[0] + " input_file(list of spt json files) output_dir")
       sys.exit(-1)
    file_list = sys.argv[1]
    output_dir = sys.argv[2]
    # step1 generate 8 csv files
    with open(file_list, "r") as f :
        lines = f.readlines()
        for line in lines:
            raw_line = line.strip('\n')
            handle_one_graph(raw_line, output_dir)
        
    # step 2 update the node-feat.csv file
    update_node_feature(output_dir)
        
         
if __name__ == "__main__":
    main()
    #update_node_feature("/tmp/csvs_tiny")
    
