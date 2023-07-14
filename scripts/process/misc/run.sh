#!/usr/bin/env bash                                                             
source /Volume0/userhomes/weiz/ai4code/spt.profile
if [[ -z "${AI4CODE_HOME}" ]];
then
    echo "ENV DLCOMM_HOME must be set"
    exit 1
fi
rm -fr log.std*
{ time /Volume0/userhomes/weiz/ai4code/scripts/run/spt-gen.sh -b ./spt_input.tx\
t ; } > >(tee -a log.stdout) 2> >(tee -a log.stderr >&2)
