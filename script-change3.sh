#!/bin/bash

cat << 'EOF' > ~/ansible-lab/roles/nginx/meta/main.yml
---
galaxy_info:
  role_name: nginx
  namespace: d0084470
  author: d0084470
  description: Install and configure Nginx web server
  license: MIT
  min_ansible_version: "2.15"
  platforms:
    - name: Ubuntu
      versions:
        - noble
dependencies: []
EOF

cat << 'EOF' > ~/ansible-lab/roles/nginx/vars/main.yml
---
EOF
