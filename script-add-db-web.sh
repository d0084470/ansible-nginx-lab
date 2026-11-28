#!/bin/bash

cat << 'EOF' > ~/ansible-lab/inventory.ini
[web]
web-1 ansible_host=localhost ansible_port=2222

[db]
db-1 ansible_host=localhost ansible_port=2223

[all_servers:children]
web
db

[all_servers:vars]
ansible_user=root
ansible_ssh_private_key_file=/home/ubuntu/.ssh/id_ed25519
EOF
