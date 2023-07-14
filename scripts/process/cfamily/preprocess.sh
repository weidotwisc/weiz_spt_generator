#!/usr/bin/bash
if [[ -z "${AI4CODE_HOME}" ]]; 
then
    echo "ENV AI4CODE_HOME must be set"
    echo "do \"source spt.profile\" "
    exit 1
fi

if [ $# -ne 5 ]; then 
    echo "illegal number of parameters"
    echo "[Usage] $0 input_raw.txt (original src files list, e.g., CodeNet_C++_sub_per_prob_ge_450_list.txt) origignal_data_root_path (e.g., /Volume1/AI4CODE/CodeNet/data, we don't want a '/' after data!!! ) #(splits) begin_split end_split "
    echo "It will lanuch (end_split-begin_split+1) processes to do the preprocessing"
    
    exit 1
fi
# step 0 setup right env variables
work_dir=$( pwd )
work_dir_data="${work_dir}/data"
work_dir_spts="${work_dir}/spts"
input_raw_file=$1
orig_data_root_path=$2
N=$3
begin=$4
end=$5
# see bash string manipulation replace orig_data_root_path with work_dir_data https://stackoverflow.com/questions/13210880/replace-one-substring-for-another-string-in-shell-script \

preprocess () {
    id=$1
    
    #echo "N $N id $id input_file $input_file"
    # note the "" instead of '' in awk seem to work with env vars
    awk  "NR % $N == $id" $input_raw_file | while read x ; \
    do y=${x//${orig_data_root_path}/${work_dir_data}} ; \
       bn=`basename $x` ; \
       # note we assume the file names (i.e., bn) are all unique and different processes won't step on each others' toes
       # note -P is required on linux for grep using Perl regular expression to identify tab (i.e, \t)
       # note (i) ^[ \t]* means it can start with any space or tab (note \t only works with -P )
       #      (ii) #[ ]*include[ ]*[\<|\"] means there could be any spaces between # and include<|'
       #      (iii) .* means could be any character repeated however many times
       #      (iv) (?<!\*\/)$ means NOT end with */ (only works with -P)
       # w/o -v whole thing means grep any-line that starts with #includes but not end with */
       # w/ -v it means remove all the lines that start with #includes but don't remove such lines ending with */, so that we make sure things like (a) /* #include and (b) #include */ are not removed
       grep -P -v '^[ \t]*#[ ]*include[ ]*[\<|\"].*(?<!\*\/)$' $x  > ${work_dir_data}/$bn ; \
       #grep -P -v "^[ \t]*#[ ]*include[ ]*[\<|\"](?<!\*\/)$" $x  > ${work_dir_data}/$bn ; \
       #grep -P -v "^[ \t]*#[ ]*include[ ]*[\<|\"]" $x  > ${work_dir_data}/$bn ; \
       #grep -v "#[ ]*include[ ]*[\<|\"]" $x  > ${work_dir_data}/tmp_${id}_$bn ; \
       g++ -E ${work_dir_data}/$bn > ${work_dir_data}/tmp_$bn ; \
       yes | cp -f ${work_dir_data}/tmp_${bn} $y ; \
       # 	   src_file_path=`dirname $y`
       # 	   spt_dir=${src_file_path//"data"/"spts"};
       # echo -e "$y\t${spt_dir}" ; \
	   rm -fr ${work_dir_data}/$bn ; \
	   rm -fr ${work_dir_data}/tmp_$bn ; \
done
				      
    echo "I am $id pre-processor"
}

# step 1 
for ((i=$begin;i<=end;i++)); do
    preprocess $i &
done

wait

echo "finished"

