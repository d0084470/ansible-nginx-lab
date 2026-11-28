#!/bin/bash

cat << 'EOF' > ~/ansible-lab/roles/postgres/tasks/main.yml
---
- name: Установить PostgreSQL и библиотеку для Python
  ansible.builtin.apt:
    name:
      - postgresql
      - postgresql-contrib
      - python3-psycopg2
    state: present
    update_cache: true

- name: Убедиться, что служба PostgreSQL запущена
  ansible.builtin.service:
    name: postgresql
    state: started
EOF
