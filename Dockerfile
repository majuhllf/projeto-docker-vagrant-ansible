FROM nginx:latest

RUN apt-get update && \
    apt-get install -y iputils-ping curl && \
    apt-get clean

RUN cat > /etc/nginx/nginx.conf <<EOF
events {}

stream {

    upstream wordpress {
        server webserver:80;
    }

    server {
        listen 8080;

        proxy_pass wordpress;
    }

}
EOF
