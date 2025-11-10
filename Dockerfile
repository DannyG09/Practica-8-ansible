# Usamos Ubuntu 22.04 como base
FROM ubuntu:22.04

# Evitar interacciones al instalar paquetes
ENV DEBIAN_FRONTEND=noninteractive

# Instalar openssh-server y sudo
RUN apt-get update && apt-get install -y openssh-server sudo && \
    mkdir /var/run/sshd

# Crear usuario ansible con password "ansible" y permisos sudo sin password
RUN useradd -rm -d /home/ansible -s /bin/bash -g root -G sudo -u 1000 ansible && \
    echo 'ansible:ansible' | chpasswd && \
    echo 'ansible ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# Permitir login SSH
RUN sed -i 's/PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd","-D"]
