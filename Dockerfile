# Dockerfile
FROM docker.n8n.io/n8nio/n8n:latest

# Mude para root para instalar dependências
USER root

# Instale as dependências necessárias para SQLite e outros nodes
RUN apk add --no-cache \
    sqlite \
    sqlite-dev \
    python3 \
    make \
    g++ \
    git \
    && npm install -g node-gyp

# Volte para o usuário node
USER node

# Pré-instale o node SQLite da comunidade
RUN cd /home/node/.n8n && \
    npm install n8n-nodes-sqlite3

# Opcional: Outros nodes úteis da comunidade
# RUN cd /home/node/.n8n && \
#     npm install n8n-nodes-puppeteer \
#     npm install @n8n/n8n-nodes-langchain

EXPOSE 5678