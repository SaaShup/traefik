FROM traefik:v3.8.1

LABEL prometheus_address="traefik:8081"
LABEL prometheus_scrape="true"

COPY traefik.yml /traefik.yml
COPY dynamic.yml /dynamic.yml

HEALTHCHECK --interval=10s --timeout=3s \
    --start-period=10s --retries=3 \
    CMD ["traefik", "healthcheck", "--ping"]
