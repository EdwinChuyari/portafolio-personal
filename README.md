# Porfolio personal · Edwin Chuyari

Porfolio web personal de **Edwin Joel Chuyari Castillo**, estudiante de ASIR.
Sitio estático responsive (HTML5 y CSS3) empaquetado en un contenedor **Nginx** con Docker Compose.

## Estructura

```text
index.html                    Página principal
styles.css                    Estilos y diseño responsive
images/                       Logo EC, captura del porfolio e imágenes de proyectos
  proyecto-caronte.svg        Diagrama de capas Docker de Caronte
  proyecto-autocaravana.jpg   Imagen del proyecto Autocaravaneando
  proyecto-porfolio.svg       Logotipo y nombre de Edwin Chuyari
Dockerfile                    Imagen nginx:alpine con la web
docker-compose.yml            Servicio porfolio (puerto 8080 del host -> 80 del contenedor)
.env                          Variable PORT_HTTP
```

## Ejecutar en local o en el VPS

```bash
docker compose up -d --build
docker ps
# abrir http://localhost:8080  o  http://IP_DEL_VPS:8080
docker compose down
```

También sirve con comandos Docker sueltos:

```bash
docker build -t edwinchuyari/porfolio:latest .
docker run -d --name porfolio -p 8080:80 edwinchuyari/porfolio:latest
docker rm -f porfolio
```

## Publicar imagen en Docker Hub

```bash
docker login
docker push edwinchuyari/porfolio:latest
```

## Dominio y HTTPS (en el VPS)

Registros DNS en Piensa Solutions:

| Tipo | Nombre | Valor |
|---|---|---|
| A | `@` | `184.174.32.116` |
| A | `www` | `184.174.32.116` |
| A | `autocaravana` | `184.174.32.116` |

Nginx del host como proxy inverso en 80/443:

- `edwinchuyari.es` y `www.edwinchuyari.es` → `http://127.0.0.1:8080` (este porfolio)
- `autocaravana.edwinchuyari.es` → `http://127.0.0.1:8081` (proyecto Caravana)

Certificado gratuito con Let's Encrypt:

```bash
sudo certbot --nginx \
  -d edwinchuyari.es \
  -d www.edwinchuyari.es \
  -d autocaravana.edwinchuyari.es
```

## URLs finales

- https://edwinchuyari.es
- https://www.edwinchuyari.es
- https://autocaravana.edwinchuyari.es (Caravana)
