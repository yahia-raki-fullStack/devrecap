# DevRecap: static site served by a small, hardened nginx image
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="DevRecap" \
      org.opencontainers.image.description="Your GitHub year, replayed." \
      org.opencontainers.image.source="https://github.com/yahia-raki-fullStack/devrecap"

# Replace the default site config with ours (gzip, caching, security headers)
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/devrecap.conf

COPY index.html /usr/share/nginx/html/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/healthz || exit 1
