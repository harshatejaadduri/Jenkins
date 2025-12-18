#!/bin/bash


     growpart /dev/nvme0n1 4
     lvextend -L +14G /dev/RootVG/rootVol
     lvextend -L +16G /dev/mapper/RootVG-varVol
     xfs_growfs /
     xfs_growfs /var
      
    
     sudo curl -o  /etc/yum.repos.d/jenkins.repo \
    https://pkg.jenkins.io/redhat/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat/jenkins.io-2023.key

# Add required dependencies for the jenkins package
sudo yum install fontconfig java-21-openjdk jenkins -y 
sudo systemctl daemon-reload
sudo systemctl enable jenkins
sudo systemctl start jenkins