#!/usr/bin/bash
if [[ -z "${AI4CODE_HOME}" ]]; 
then
    echo "ENV AI4CODE_HOME must be set"
    echo "do \"source spt.profile\" "
    exit 1
fi
if [ $# -ne 1 ]; then 
    echo "illegal number of parameters"
    echo "[Usage] $0 #(splits)"
    
    exit 1
fi

work_dir=$( pwd )
work_dir_meta=${work_dir}/meta
N=$1
rm -fr ${work_dir_meta}/log.std*
for ((i=0;i<=N-1;i++)); do
    grep "json" ${work_dir_meta}/split_$i/log.stdout >> ${work_dir_meta}/log.stdout
    grep "Warning" ${work_dir_meta}/split_$i/log.stderr >> ${work_dir_meta}/log.stderr
done
pushd ${work_dir_meta}
rm -fr category_wc.txt
cat log.stdout  | cut -d'/' -f8 | sort | uniq | while read x ; do wc=`grep -c $x log.stdout` ; echo -e "$x\t$wc" ; done  > category_wc.txt
rm -fr category_wc_sorted.txt
sort -r -k2 -n category_wc.txt > category_wc_sorted.txt
popd
