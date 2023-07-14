#!/usr/bin/bash
if [[ -z "${AI4CODE_HOME}" ]]; 
then
    echo "ENV AI4CODE_HOME must be set"
    echo "do \"source spt.profile\" "
    exit 1
fi
if [ $# -ne 2 ]; then 
    echo "illegal number of parameters"
    echo "[Usage] $0 input_raw.txt (original src files list) original_data_root_path (e.g., we don't want a '/' after data!!! ) "
    echo "(1) It will create mirroring data/spts directory to contain all the preprocessed files "
    echo "(2) It will generate an spt_input.txt so one can use it to generate spts as no preprocessing has happened"
    
    exit 1
fi
# step 0 get work dir
work_dir=$( pwd )
echo $work_dir
input_raw=$1
orig_data_root_path=$2

# step 1 create data and spts mirroring paths to contain pre-processed data. Note: we need to use sort with uniq, because uniq cannot detect duplicates when duplicate lines aren't adjacent
cat $input_raw | xargs dirname | sort | uniq | sed "s#${orig_data_root_path}#${work_dir}/data#g" | xargs mkdir -p   # using "" instead of '' seems a MUST for sed here, also note use # as sed seperator instead of / so that we avoid the / \ in file path mess. Note: we need to use sort with uniq, because uniq cannot detect duplicates when duplicate lines aren't adjacent
cat $input_raw | xargs dirname | sort | uniq | sed "s#${orig_data_root_path}#${work_dir}/spts#g" | xargs mkdir -p

# step 2 create spt_input.txt from input_raw.txt now reflecting the new data path
rm -fr ${work_dir}/spt_col*.txt
cat $input_raw | sed "s#${orig_data_root_path}#${work_dir}/data#g" > ${work_dir}/spt_col1.txt

# note rev means reverse and then -f2- means cut from the 2nd field/coumn all the way to the end, and then reverse it back, so
# that we cut the last column seperated by '/' i.e., get the directory
cat $input_raw | sed "s#${orig_data_root_path}#${work_dir}/spts#g" | rev | cut -d'/' -f2- | rev > ${work_dir}/spt_col2.txt 

# paste the two columns into spt_input.txt
paste -d '\t' ${work_dir}/spt_col1.txt ${work_dir}/spt_col2.txt > ${work_dir}/spt_input.txt
rm -fr ${work_dir}/spt_col*.txt
