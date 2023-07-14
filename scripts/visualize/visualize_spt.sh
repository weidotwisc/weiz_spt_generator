#!/usr/bin/env bash
# step 1 generate png files
if [[ -z "${AI4CODE_HOME}" ]]; 
then
    echo "ENV AI4CODE_HOME must be set"
    exit 1
fi
if [ $# -ne 1 ]; then 
    echo "illegal number of parameters"
    echo "$0 input_file_name.json"
    exit 1
fi

json_file_name=$1
png_file_name=`echo $json_file_name | sed 's/\.json/\.png/g'`
/Users/weiz/eclipse-workspace/Project_CodeNet/tools/json-graph/src/jgf2dot $json_file_name | dot -Tpng > $png_file_name
echo "$png_file_name is generated!"


# if [[ $input_file_name == *.c ]]
# then
# 	json_file_name=`echo $input_file_name | sed 's/\.c/\.json/g'`
	  
# 	png_file_name=`echo $input_file_name | sed 's/\.c/\.png/g'`
	
# elif [[ $input_file_name == *.cpp ]]
# then
# 	json_file_name=`echo $input_file_name | sed 's/\.cpp/\.json/g'`
	  
# 	png_file_name=`echo $input_file_name | sed 's/\.cpp/\.png/g'`
	    
# elif [[ $input_file_name == *.java ]]
# then
#     json_file_name=`echo $input_file_name | sed 's/\.java/\.json/g'`
	  
# 	png_file_name=`echo $input_file_name | sed 's/\.java/\.png/g'`
	
# elif [[ $input_file_name == *.py ]]
# then
# 	json_file_name=`echo $input_file_name | sed 's/\.py/\.json/g'`
	  
# 	png_file_name=`echo $input_file_name | sed 's/\.py/\.png/g'`
	  
# elif [[ $input_file_name == *.cbl ]]
# then
# 	json_file_name=`echo $input_file_name | sed 's/\.cbl/\.json/g'`
	  
# 	png_file_name=`echo $input_file_name | sed 's/\.cbl/\.png/g'`
	  
# fi

# ${AI4CODE_HOME}/utils/jgf2dot/jgf2dot $json_file_name | dot -Tpng > $png_file_name
# echo "$png_file_name is generated!"

