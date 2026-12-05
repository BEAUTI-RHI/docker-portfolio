# Docker Portfolio Website

A simple personal portfolio website running inside a Docker container using the official Nginx image.

This project was built as a hands-on exercise to learn Docker fundamentals, including building custom images, running containers, port mapping, and bind mounts.

## Technologies Used

- HTML
- CSS
- Docker
- Nginx

## Project Structure

```text
docker-portfolio/
├── Dockerfile
├── index.html
├── style.css
└── README.md
```

## Dockerfile

The project uses the official Nginx image as its base image and copies the website files into Nginx's default web directory.

```dockerfile
FROM nginx:latest

COPY . /usr/share/nginx/html/
```

## Getting Started

### 1. Clone the repository

```bash
git clone YOUR_REPOSITORY_URL
cd docker-portfolio
```

Replace `YOUR_REPOSITORY_URL` with your GitHub repository URL.

### 2. Build the Docker image

```bash
docker image build -t my-portfolio .
```

### 3. Run the container

```bash
docker container run -d -p 8080:80 --name my-portfolio-container my-portfolio:latest
```

### 4. Open the website

Visit the following address in your browser:

```text
http://localhost:8080
```

## Development with Bind Mounts

During development, a bind mount can be used to make local file changes immediately visible inside the container without rebuilding the image.

```bash
docker container run -d -p 8080:80 --name my-portfolio-container -v "$(pwd):/usr/share/nginx/html" nginx:latest
```

Changes made to the website files on the host machine will be reflected in the running container.

## Docker Commands Used

| Command | Purpose |
|---|---|
| `docker image build` | Build a custom Docker image |
| `docker image ls` | List available images |
| `docker container run` | Create and start a container |
| `docker container ls` | List running containers |
| `docker container ls -a` | List all containers |
| `docker container stop` | Stop a running container |
| `docker container start` | Start an existing stopped container |
| `docker container rm` | Remove a container |
| `docker container logs` | View container logs |
| `docker container inspect` | Inspect container configuration |
| `docker container exec` | Execute commands inside a running container |

## What I Learned

Through this project, I practised:

- Understanding the difference between Docker images and containers.
- Using a Dockerfile to create a custom image.
- Building and tagging Docker images.
- Running multiple containers using different host ports.
- Mapping host ports to container ports.
- Using bind mounts during development.
- Understanding how bind mounts interact with container filesystems.
- Inspecting containers and accessing their internal environment.
- Stopping and removing containers.
- Rebuilding images after modifying application files.

## Project Status

Completed — built as part of my hands-on journey learning Docker.

---

**Note:** This is a learning project focused on Docker fundamentals. The website itself is intentionally simple so the focus remains on understanding Docker and containerization.
