#!/bin/bash
#This script is install Git based on the OS
echo "====This script is to install the Git===="
echo "Installation started"
if [ "$(uname)" == "Linux" ];
then
	echo "This is Linux system, Installing the git"
	sudo yum install git -y
elif [ "$(uname)" == "Darwin" ];
then
	echo "This is Mac OS"
	brew install git
else
	echo "We do not have supported OS"
	echo "Nothing got installed"
fi
echo "======Script ended here======="

