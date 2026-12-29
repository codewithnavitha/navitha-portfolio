FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

COPY resume.pdf /usr/share/nginx/html/resume.pdf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
