FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Instalar SSH y sudo
RUN apt update && apt install -y \
    openssh-server \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# Crear usuario ansible
RUN useradd -m -s /bin/bash ansible \
    && echo "ansible:ansible" | chpasswd \
    && usermod -aG sudo ansible \
    && echo "ansible ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Crear carpeta SSH
RUN mkdir /var/run/sshd

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
