FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    file \
    binutils \
    bsdmainutils \
    && rm -rf /var/lib/apt/lists/*

COPY levels /tmp/levels

RUN for dir in /tmp/levels/*; do \
        lvl=$(basename "$dir"); \
        useradd -m -s /bin/bash "$lvl"; \
        pass=$(tr -d '\r\n' < "$dir/password.txt"); \
        echo "${lvl}:${pass}" | chpasswd; \
        if [[ "$lvl" == *-trap ]]; then \
            printf 'export PS1="\\[\\e[1;31m\\][%s]\\$\\[\\e[0m\\] "\nalias prevlvl="exit"\n' "$lvl" >> "/home/${lvl}/.bashrc"; \
        else \
            printf 'export PS1="\\[\\e[1;36m\\][coldscripts // %s]\\$\\[\\e[0m\\] "\n' "$lvl" >> "/home/${lvl}/.bashrc"; \
        fi; \
        bash "$dir/setup.sh"; \
    done \
    && rm -rf /tmp/levels

CMD ["/bin/bash"]
