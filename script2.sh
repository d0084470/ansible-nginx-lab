#!/bin/bash

cat << 'EOF' > roles/nginx/handlers/main.yml
---
- name: Перезагрузить Nginx
  service:
    name: nginx
    state: reloaded
EOF
