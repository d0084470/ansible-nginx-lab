#!/bin/bash

cat << 'EOF' > .github/workflows/lint.yml
---
name: Ansible Lint

on:
  push:
    branches: [ "main" ]
  pull_request:
    branches: [ "main" ]

jobs:
  lint:
    name: Проверка синтаксиса и качества кода
    runs-on: ubuntu-latest

    steps:
      - name: Скачать код репозитория
        uses: actions/checkout@v4

      - name: Настроить Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.12'

      - name: Установить ansible-lint
        run: pip install ansible-lint

      - name: Запустить проверку ansible-lint
        run: ansible-lint nginx.yml
EOF
