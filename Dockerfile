FROM cgr.dev/chainguard/nginx:latest

ARG BUILD_DATE
LABEL org.opencontainers.image.created=$BUILD_DATE

COPY --chown=nginx:nginx dist/ /usr/share/nginx/html/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
	CMD ["/usr/sbin/nginx", "-t", "-c", "/etc/nginx/nginx.conf"]