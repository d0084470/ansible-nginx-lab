#!/bin/bash

cat << 'EOF' > ~/ansible-lab/roles/postgres/tasks/main.yml
---
- name: Установить PostgreSQL, библиотеку Python и ACL
  ansible.builtin.apt:
    name:
      - postgresql
      - postgresql-contrib
      - python3-psycopg2
      - acl
    state: present
    update_cache: true

- name: Убедиться, что служба PostgreSQL запущена
  ansible.builtin.service:
    name: postgresql
    state: started

- name: Создать пользователя базы данных PostgreSQL
  community.postgresql.postgresql_user:
    name: "{{ postgres_db_user }}"
    password: "{{ postgres_db_password }}"
    state: present
  become: true
  become_user: postgres

- name: Создать базу данных и назначить владельца
  community.postgresql.postgresql_db:
    name: "{{ postgres_db_name }}"
    owner: "{{ postgres_db_user }}"
    state: present
  become: true
  become_user: postgres
EOF
