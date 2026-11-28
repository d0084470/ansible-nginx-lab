#!/bin/bash

cat << 'EOF' > ~/ansible-lab/roles/nginx/templates/index.html.j2
<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="utf-8">
  <title>{{ nginx_page_title }}</title>
</head>
<body>
  <h1>{{ nginx_header_text }}</h1>
  <p>Этот сервер настроен автоматически с помощью Ansible.</p>
  <hr>
  <ul>
    <li><b>Имя хоста:</b> {{ ansible_facts['hostname'] }}</li>
    <li><b>Операционная система:</b> {{ ansible_facts['distribution'] }} {{ ansible_facts['distribution_version'] }}</li>
    <li><b>Порт веб-сервера:</b> {{ nginx_port }}</li>
  </ul>
</body>
</html>
EOF

cat << 'EOF' > ~/ansible-lab/roles/nginx/templates/nginx.conf.j2
server {
    listen {{ nginx_port }};
    server_name localhost;

    root {{ nginx_web_root }};
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }
}
EOF
