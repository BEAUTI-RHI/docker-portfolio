# Get the official nginx image
FROM nginx:latest 

# Copy our own index.html
COPY . "/usr/share/nginx/html/"

