#!/bin/sh

# Install
apt update -y
apt install -y nfs-kernel-server

# Create the export directory and drop your HTML in
mkdir -p /srv/nfs/demo
cp index.html /srv/nfs/demo/

# Export it
echo "/srv/nfs/demo *(rw,sync,no_subtree_check,no_root_squash)" | sudo tee -a /etc/exports

# Apply
exportfs -a
systemctl restart nfs-kernel-server
showmount -e localhost