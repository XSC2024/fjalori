FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY app.zip /tmp/app.zip
RUN rm -rf /usr/share/nginx/html/* \
 && unzip -q /tmp/app.zip -d /usr/share/nginx/html \
 && rm /tmp/app.zip
EXPOSE 80
