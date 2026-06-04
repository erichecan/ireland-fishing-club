FROM nginx:alpine
COPY . /usr/share/nginx/html
RUN rm -rf /usr/share/nginx/html/.git
EXPOSE 8080
CMD sed -i 's/listen  \([0-9]*\)/listen  8080/g' /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'
