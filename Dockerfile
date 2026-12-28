FROM nginx:1.27-alpine

ENV PORT=8080
ENV NGINX_ENVSUBST_FILTER=^PORT$

COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html /usr/share/nginx/html/index.html
COPY 电子版/index.html /usr/share/nginx/html/电子版/index.html
COPY 电子版/assets /usr/share/nginx/html/电子版/assets
COPY 电子版/data /usr/share/nginx/html/电子版/data
COPY 电子版/export /usr/share/nginx/html/电子版/export

# 如需在阅读器内使用「对照原页」查看原书扫描 PDF，取消下面这行注释，并同时删除 .dockerignore 中的 *.pdf：
# COPY *.pdf /usr/share/nginx/html/

EXPOSE 8080
