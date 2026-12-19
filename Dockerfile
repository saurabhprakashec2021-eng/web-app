# Use the official unprivileged Nginx Alpine image (tiny footprint + non-root user by default)
FROM nginxinc/nginx-unprivileged:1.27-alpine

# Copy your static website file into the default Nginx serving directory
COPY --chown=nginx:nginx index.html /usr/share/nginx/html/index.html

# Document the unprivileged port Nginx listens on
EXPOSE 8080

# Start Nginx in the foreground so the container stays alive
CMD ["nginx", "-g", "daemon off;"]
