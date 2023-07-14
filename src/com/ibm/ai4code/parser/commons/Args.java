package com.ibm.ai4code.parser.commons;
import org.apache.commons.cli.*;
public class Args {
	public static boolean MULTI = false; // false: use "single" g4 file, 
	                                     // true: use "multi" g4 file, where we have different toke types in .csv and .json
 	                                     // the shell script we provided sets MULTI to be true
	public static boolean FULL_PT_FLAG = false; // false: generate SPT
	                                            // true: generate full PT
	public static void parse(CommandLine cmd) {
		if(cmd.hasOption("multi")) {
			MULTI = true;
		}
		if(cmd.hasOption("full")) {
			FULL_PT_FLAG = true;
		}
	}

}
