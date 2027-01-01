FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="porfolio-edwin"
LABEL org.opencontainers.image.description="Porfolio personal de Edwin Joel Chuyari Castillo"

COPY index.html styles.css /usr/share/nginx/html/
COPY images /usr/share/nginx/html/images

EXPOSE 80
