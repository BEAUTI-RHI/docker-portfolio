# Get the official nginx image
FROM "docker/nginx"

# Copy our own index.html
COPY "./index.html" "/usr/share/nginx/html"

# Run the server using nginx
RUN "nginx serve index"


