#!/bin/bash

cat << 'EOF' > ~/ansible-lab/roles/nginx/tasks/main.yml
---
- name: Установить Nginx
  ansible.builtin.apt:
    name: nginx
    state: present
    update_cache: true

- name: Сгенерировать главную страницу из шаблона Jinja2
  ansible.builtin.template:
    src: index.html.j2
    dest: "{{ nginx_web_root }}/index.html"
    mode: '0644'

- name: Сгенерировать конфиг сайта Nginx из шаблона
  ansible.builtin.template:
    src: nginx.conf.j2
    dest: /etc/nginx/sites-available/default
    mode: '0644'
  notify: Перезагрузить Nginx

- name: Убедиться, что служба Nginx запущена
  ansible.builtin.service:
    name: nginx
    state: started
EOF

cat << 'EOF' > ~/ansible-lab/roles/nginx/handlers/main.yml
---
- name: Перезагрузить Nginx
  ansible.builtin.service:
    name: nginx
    state: reloaded
EOF
