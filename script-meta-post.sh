#!/bin/bash

cat << 'EOF' > ~/ansible-lab/roles/postgres/meta/main.yml
---
galaxy_info:
  role_name: postgres
  namespace: d0084470
  author: d0084470
  description: Install and start PostgreSQL database server
  license: MIT
  min_ansible_version: "2.15"
  platforms:
    - name: Ubuntu
      versions:
        - noble
dependencies: []
EOF

cat << 'EOF' > ~/ansible-lab/roles/postgres/defaults/main.yml
---
EOF

cat << 'EOF' > ~/ansible-lab/roles/postgres/vars/main.yml
---
EOF

cat << 'EOF' > ~/ansible-lab/roles/postgres/handlers/main.yml
---
EOF
