#!/usr/bin/bash
if [[ -z "${AI4CODE_HOME}" ]]; 
then
    echo "ENV AI4CODE_HOME must be set"
    echo "do \"source spt.profile\" "
    exit 1
fi

if [ $# -ne 4 ]; then 
    echo "illegal number of parameters"
    echo "[Usage] $0 spt_input.txt (spt-gen batch input) #(splits) begin_split end_split "
    echo "It will lanuch (end_split-begin_split+1) processes to do the preprocessing"
    
    exit 1
fi
# step 0 setup right env variables
work_dir=$( pwd )
work_dir_data="${work_dir}/data"
work_dir_spts="${work_dir}/spts"
work_dir_meta="${work_dir}/meta"
spt_input=`realpath $1`
N=$2
begin=$3
end=$4
mkdir -p ${work_dir_meta}
process () {
    id=$1
    echo "$id out of $N"
    #echo ${AI4CODE_HOME}
    #echo ${spt_input}

    mkdir -p ${work_dir_meta}/split_${id}
    pushd ${work_dir_meta}/split_${id}
    rm -fr ./spt_input.txt
    awk "NR % $N == $id" $spt_input > ./spt_input.txt
    rm -fr ./log.std*
    (time ${AI4CODE_HOME}/scripts/run/spt-gen.sh -b ./spt_input.txt > ./log.stdout) &> log.stderr
    popd
    echo "$id finished"
}

# step 1 
for ((i=$begin;i<=end;i++)); do
    process $i &
done

wait

echo "finished"

