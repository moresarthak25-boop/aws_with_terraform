FROM ubuntu
RUN apt update -y
RUN apt install nginx -y
EXPOSE 80
WORKDIR /var/www/html
RUN touch index.html
RUN echo "</h1> This is first dockerfile </h1>" > index.html
CMD  ["nginx" , "-g" , "daemon off"]  