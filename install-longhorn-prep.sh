#!/bin/bash

set -e

echo "[+] installing open-iscsi...."
apt install open-iscsi -y

echo "[+]enabling iscsi_tcp for kernel longhorn purposes...."
modprobe iscsi_tcp

echo "[+]enabling iscsi service...."
systemctl enable iscsi.service
systemctl start iscsi.service

echo "[+]installing nfs-common...."
apt install nfs-common -y

