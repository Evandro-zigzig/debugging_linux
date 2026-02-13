# Imagem base oficial Ubuntu 24.04
FROM ubuntu:24.04

# ARGs
ARG LAUNCHPAD_BUILD_ARCH
ARG RELEASE

# Labels adicionados automaticamente pela imagem base Ubuntu
LABEL org.opencontainers.image.ref.name=ubuntu
LABEL org.opencontainers.image.version=24.04

# Define diretório de trabalho principal
WORKDIR /root

# Cria as pastas necessárias para logs e configurações
RUN mkdir -p /var/log/application \
    && mkdir -p /etc/application

# Cria arquivos de resposta mock para simular healthcheck / banco / status
RUN echo 'HTTP/1.1 200 OK\nServer: PostgreSQL\nContent-Type: application/json' > /root/db_response.txt \
    && echo '{"status": "healthy", "database": "connected", "cache": "available", "memory": "65%"}' > /root/health_response.txt

# Instala pacotes necessários primeiro
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        curl \
        vim \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get clean

# Copia arquivos de log e configuração de backup
COPY files/error.log          /var/log/application/
COPY files/access.log         /var/log/application/
COPY files/system.log         /var/log/application/
COPY files/db.conf            /etc/application/
COPY files/db.conf.backup     /etc/application/
COPY files/db2.conf           /etc/application/
COPY files/db2.conf.backup    /etc/application/

# Cria os outros 15 arquivos de configuração dentro do container
RUN echo 'conf: {"log-driver": "json-file", "storage-driver": "overlay2"}' > /etc/application/docker.conf \
    && echo 'conf: [server]\nhttp_port = 3000\ndomain = localhost' > /etc/application/grafana.conf \
    && echo 'conf: Port 22\nPermitRootLogin no\nPasswordAuthentication yes' > /etc/application/sshd.conf \
    && echo 'conf: global:\n  scrape_interval: 15s\nscrape_configs:\n  - job_name: "prometheus"' > /etc/application/prometheus.conf \
    && echo 'conf: input {\n  beats {\n    port => 5044\n  }\n}' > /etc/application/logstash.conf \
    && echo 'conf: apiVersion: v1\nkind: Config\nclusters:\n- name: production' > /etc/application/k8s.conf \
    && echo 'conf: server {\n    listen 80;\n    server_name example.com;\n    root /var/www/html;\n}' > /etc/application/nginx.conf \
    && echo 'conf: broker.id=0\nlisteners=PLAINTEXT://localhost:9092\nlog.dirs=/var/kafka-logs' > /etc/application/kafka.conf \
    && echo 'conf: global\n    maxconn 4096\nfrontend http-in\n    bind *:80' > /etc/application/haproxy.conf \
    && echo 'conf: cluster.name: my-cluster\nnode.name: node-1\nnetwork.host: 0.0.0.0' > /etc/application/elasticsearch.conf \
    && echo 'conf: ServerRoot "/etc/httpd"\nListen 8080\nDocumentRoot "/var/www"' > /etc/application/apache.conf \
    && echo 'conf: -p 11211\n-m 64\n-c 1024' > /etc/application/memcached.conf \
    && echo 'conf: JENKINS_HOME=/var/jenkins_home\nJENKINS_PORT=8080' > /etc/application/jenkins.conf \
    && echo 'conf: listeners.tcp.default = 5672\nmanagement.tcp.port = 15672' > /etc/application/rabbitmq.conf \
    && echo 'conf: bind 127.0.0.1\nport 6379\nmaxmemory 256mb' > /etc/application/redis.conf

# Ajusta permissão restrita no error.log
RUN chmod 400 /var/log/application/error.log

# Ajusta permissão somente leitura nos arquivos de configuração do PostgreSQL
RUN chmod 444 /etc/application/db.conf /etc/application/db2.conf

# Copia scripts mock e sobrescreve os binários reais
COPY files/mock_curl.sh       /usr/local/bin/curl
COPY files/mock_systemctl.sh  /usr/local/bin/systemctl
RUN chmod +x /usr/local/bin/curl /usr/local/bin/systemctl

# Define o comando padrão ao iniciar o container (shell interativo)
CMD ["/bin/bash"]