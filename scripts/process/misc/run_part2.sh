#!/usr/bin/env bash
source /Volume0/userhomes/weiz/ai4code/spt.profile
if [[ -z "${AI4CODE_HOME}" ]]; 
then
    echo "ENV DLCOMM_HOME must be set"
    exit 1
fi
rm -fr log.part2.std*
{ time /Volume0/userhomes/weiz/ai4code/scripts/run/spt-gen.sh -b ./spt_input_part2.txt ; } > >(tee -a log.part2.stdout) 2> >(tee -a log.part2.stderr >&2)
