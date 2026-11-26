FROM ubuntu:24.04

# Отключаем интерактивные запросы при установке пакетов
ENV DEBIAN_FRONTEND=noninteractive

# Устанавливаем SSH-сервер, Python (нужен для работы Ansible) и sudo
RUN apt-get update && \
    apt-get install -y openssh-server python3 sudo && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Создаем директорию для работы SSH-демона и папку для ключей root
RUN mkdir -p /var/run/sshd /root/.ssh && \
    chmod 700 /root/.ssh

# Копируем ваш публичный ключ в контейнер и задаем правильные права
COPY authorized_keys /root/.ssh/authorized_keys
RUN chmod 600 /root/.ssh/authorized_keys

# Разрешаем вход под root по SSH-ключу
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

EXPOSE 22

# Запускаем SSH-сервер на переднем плане, чтобы контейнер не выключался
CMD ["/usr/sbin/sshd", "-D"]
