#!/bin/bash

cat << 'EOF' > roles/nginx/tasks/main.yml
---
- name: Установить Nginx
  apt:
    name: nginx
    state: present
    update_cache: yes

- name: Сгенерировать главную страницу из шаблона Jinja2
  template:
    src: index.html.j2
    dest: "{{ web_root }}/index.html"

- name: Сгенерировать конфиг сайта Nginx из шаблона
  template:
    src: nginx.conf.j2
    dest: /etc/nginx/sites-available/default
  notify: Перезагрузить Nginx

- name: Убедиться, что служба Nginx запущена
  service:
    name: nginx
    state: started
EOF
