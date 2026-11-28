#!/bin/bash

cat << 'EOF' > ~/ansible-lab/nginx.yml
---
- name: Развертывание веб-сервера через роль
  hosts: test
  roles:
    - nginx
EOF
