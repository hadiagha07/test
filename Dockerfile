# Static site served by nginx — works with Railway's Dockerfile deploy
FROM nginx:1.27-alpine

# Railway (and most PaaS) inject a PORT env var at runtime.
# The official nginx image auto-renders any file in /etc/nginx/templates/*.template
# into /etc/nginx/conf.d/ using envsubst, substituting ${PORT} for us.
ENV PORT=8080

COPY nginx/default.conf.template /etc/nginx/templates/default.conf.template
COPY public /usr/share/nginx/html

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
