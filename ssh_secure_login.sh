#!/bin/bash

echo "SSH Secure Login"
echo " "
echo "Checking SSH server..."
if command -v apt >/dev/null 2>&1
then
	packageManager='apt'
	packageName='openssh-server'
	serviceName='ssh'
elif command -v dnf >/dev/null 2>&1
then
	packageManager='dnf'
        packageName='openssh-server'
        serviceName='sshd'
elif command -v yum >/dev/null 2>&1
then
        packageManager='yum'
        packageName='openssh-server'
        serviceName='sshd'
elif command -v pacman >/dev/null 2>&1
then
        packageManager='pacman'
        packageName='openssh'
        serviceName='sshd'
else
	echo "Unsupported Linux Distro"
	exit 1
fi

if ! systemctl list-unit-files | grep -q "$serviceName"
then 
	if [ "$packageManager" = "apt" ]
	then
		sudo apt update 
		sudo apt install -y $packageName
	elif [ "$packageManager" = "dnf" ]
        then
                sudo dnf install -y $packageName
	elif [ "$packageManager" = "yum" ]
        then
                sudo yum install -y $packageName
	elif [ "$packageManager" = "pacman" ]
        then
                sudo pacman -Sy --noconfirm $packageName
	fi
fi

sudo systemctl enable $serviceName
sudo systemctl start $serviceName
read -p "Enter the IP you wish to connect to: " ip
read -p "Enter the username of the server: " user
read -p "Have you already copied the SSH key? (y/n): " choice
if [ "$choice" = "n" ]
then
	if [ ! -f ~/.ssh/id_ed25519 ]
	then
		ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519 -N ""
	fi
	ssh-copy-id $user@$ip
fi

echo "Starting passwordless SSH login..."
echo " "
ssh $user@$ip



