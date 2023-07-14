#!/usr/bin/env bash
if [[ -z "${AI4CODE_HOME}" ]]; 
then
    echo "ENV AI4CODE_HOME must be set"
    exit 1
fi
if [ $# -ne 1 ]; then 
    echo "illegal number of parameters"
    echo "$0 input_file_name"
    exit 1
fi
input_file_name=$1

# step 3 generate .ps files directly from antlr4 TestRig
if [[ $input_file_name == *.c ]]
then
    ps_file_name=`echo $input_file_name | sed 's/\.c/\.ps/g'`
    
    java -cp $CLASSPATH:${AI4CODE_HOME}/utils/antlr4viz/c org.antlr.v4.gui.TestRig C compilationUnit ${input_file_name} -ps ${ps_file_name}
elif [[ $input_file_name == *.cpp ]]
then
    ps_file_name=`echo $input_file_name | sed 's/\.cpp/\.ps/g'`
    java -cp $CLASSPATH:${AI4CODE_HOME}/utils/antlr4viz/cpp org.antlr.v4.gui.TestRig CPP14 translationUnit ${input_file_name} -ps ${ps_file_name}
elif [[ $input_file_name == *.java ]]
then
    ps_file_name=`echo $input_file_name | sed 's/\.java/\.ps/g'`
    java -cp $CLASSPATH:${AI4CODE_HOME}/utils/antlr4viz/java org.antlr.v4.gui.TestRig Java compilationUnit ${input_file_name} -ps ${ps_file_name}
    
elif [[ $input_file_name == *.py ]]
then
    ps_file_name=`echo $input_file_name | sed 's/\.py/\.ps/g'`
    java -cp $CLASSPATH:${AI4CODE_HOME}/utils/antlr4viz/python org.antlr.v4.gui.TestRig Python root ${input_file_name} -ps ${ps_file_name}
elif [[ $input_file_name == *.cbl ]]
then
    json_file_name=`echo $input_file_name | sed 's/\.cbl/\.ps/g'`
    java -cp $CLASSPATH:${AI4CODE_HOME}/utils/antlr4viz/cobol org.antlr.v4.gui.TestRig Cobol85 compilationUnit ${input_file_name} -ps ${ps_file_name}
fi
