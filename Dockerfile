# Use nginx to serve a static site
FROM nginx:alpine

# Cloud Run expects the container to listen on $PORT
ENV PORT=8080

# Copy the site content
# Ensure your file is named index.html
COPY index.html /usr/share/nginx/html/index.html

# Use a custom nginx config that listens on $PORT
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 8080

# Start nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
