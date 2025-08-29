# Usar a imagem oficial do Nginx como base
FROM nginx:latest

# Instalar pacotes ping, curl e apt-utils para suprimir o aviso
RUN apt-get update && apt-get install -y iputils-ping curl apt-utils

# Remove o arquivo de configuração padrão do Nginx
RUN rm /etc/nginx/conf.d/default.conf

# Copia o novo arquivo de configuração para o proxy
COPY nginx.conf /etc/nginx/nginx.conf
