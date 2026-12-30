# highgroup.at: static files only.
FROM nginxinc/nginx-unprivileged:stable-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY site /usr/share/nginx/html

ARG VERSION=dev
LABEL org.opencontainers.image.title="website" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.source="https://github.com/highgroup-at/highgroup.at"

EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO /dev/null http://127.0.0.1:8080/healthz || exit 1
