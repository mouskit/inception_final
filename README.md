# *This project has been created as part of the 42 curriculum by mtraore.*

# 🐳 Inception  
A Docker‑based infrastructure project

---

## 📘 Description

Inception is a system administration and DevOps project designed to introduce containerization using Docker.  
The goal is to build a secure, reproducible, and modular infrastructure composed of multiple services, each running in its own container, all orchestrated with Docker Compose.

The project includes:
- A WordPress website running with PHP-FPM  
- A MariaDB database  
- An Nginx reverse proxy with TLS  
- Several official bonus services (Redis, FTP, Adminer, static website)  
- One additional free-choice service (Portainer)

All services are built **from custom Debian-based Dockerfiles**, without using prebuilt images.

---

## 🚀 Instructions

### 🔧 Requirements
- Docker  
- Docker Compose  
- GNU Make  
- A `.env` in the srcs folder  

### ▶️ Build & Run
```bash
make
```
or bonus
```bash
make bonus
```
This command:
- Creates the required directories  
- Builds all Docker images  
- Starts the full stack in detached mode  

### ⏹️ Stop the stack
```bash
make down
```
or bonus
```bash
make bonus_down
```

### 🧹 Clean containers
```bash
make clean
```
or bonus
```bash
make bonus_clean
```

### 🗑️ Full cleanup (including volumes)
```bash
make fclean
```
or bonus
```bash
make bonus_fclean
```

### 🌐 Access the website
Once the stack is running, the WordPress website is available at:

```
https://localhost
```

The WordPress admin panel is available at:

```
https://localhost/wp-admin
```

---

### 🌐 Accessing the Services

| Service        | URL / Port                     |
|----------------|--------------------------------|
| WordPress      | https://localhost              |
| Adminer        | http://localhost:8080          |
| Static site    | http://localhost:8081          |
| Portainer      | http://localhost:9000          |
| FTP            | Port 21 + 21000–21010          |

---

## 🧱 Project Architecture & Design Choices

### 🐳 Why Docker?
Docker provides:
- Lightweight and reproducible environments  
- Strong service isolation  
- Fast rebuilds  
- Easy distribution and deployment  
- A clean separation between services  

Each service (Nginx, WordPress, MariaDB) runs in its own container, communicating through a dedicated Docker network.

---

### 🖥️ Virtual Machines vs Docker

| Virtual Machines | Docker |
|------------------|--------|
| Heavyweight (full OS per VM) | Lightweight (shared kernel) |
| Slow to boot | Starts in milliseconds |
| High resource usage | Minimal resource footprint |
| Harder to reproduce | Fully reproducible builds |
| Ideal for full OS isolation | Ideal for microservices |

**Conclusion:** Docker is far more efficient for service‑based architectures like this project.

---

### 🔐 Secrets vs Environment Variables

| Environment Variables | Docker Secrets |
|-----------------------|----------------|
| Easy to use | Secure and encrypted |
| Visible in `docker inspect` | Never exposed in environment |
| Stored in `.env` | Stored in `/run/secrets/` |
| Suitable for development | Recommended for production |

In this project, a `.env` file is **mandatory**, but Docker Secrets are **recommended** for real‑world deployments.

---

### 🌐 Docker Network vs Host Network

| Docker Network (bridge) | Host Network |
|--------------------------|--------------|
| Isolated and secure | Shares host network stack |
| Built‑in DNS between containers | No container DNS |
| Required for multi‑service stacks | Not allowed in this project |
| Recommended for production | Breaks isolation |

This project uses a **custom bridge network** to ensure proper isolation and communication.

---

### 💾 Docker Volumes vs Bind Mounts

| Docker Volumes | Bind Mounts |
|----------------|-------------|
| Managed by Docker | Direct host filesystem access |
| Safe and portable | Depends on host structure |
| Ideal for databases | Risky for production |
| Recommended for persistence | Useful for development |

MariaDB and WordPress use **Docker volumes** to ensure persistent data storage.

---

## 🧩 Included services
- **Nginx** — HTTPS reverse proxy  
- **WordPress + PHP-FPM** — dynamic website  
- **MariaDB** — relational database  
- **Redis** — WordPress object cache (bonus)  
- **FTP server** — vsftpd with chroot (bonus)  
- **Adminer** — SQL administration interface (bonus)  
- **Static website** — lightweight Nginx server (bonus)  
- **Portainer** — Docker management UI (free-choice bonus)

---

## 📦 Sources Included in the Project

- `docker-compose.yml` — service orchestration  
- `Makefile` — automated build and cleanup  
- `requirements/` — custom Dockerfiles and entrypoint scripts  
  - `nginx/`  
  - `wordpress/`  
  - `mariadb/`  
  - `bonus/` 
- `.env` — environment variables  
- `USER_DOC.md` — user documentation  
- `DEV_DOC.md` — developer documentation  

---

## 📚 Resources

### Official Documentation
- Debian: [https://www.debian.org/releases/](https://www.debian.org/releases/)
- Docker: [https://docs.docker.com](https://docs.docker.com)  
- Docker Compose: [https://docs.docker.com/compose](https://docs.docker.com/compose)  
- WordPress: [https://developer.wordpress.org](https://developer.wordpress.org)  
- MariaDB: `https://mariadb.org/documentation` [(mariadb.org in Bing)](https://www.bing.com/search?q="https%3A%2F%2Fmariadb.org%2Fdocumentation")  
- Nginx: [https://nginx.org/en/docs](https://nginx.org/en/docs)  
- Redis: `https://redis.io/documentation/` [(redis.io in Bing)](https://www.bing.com/search?q="https%3A%2F%2Fredis.io%2Fdocumentation%2F")  
- Portainer: [https://docs.portainer.io/](https://docs.portainer.io/)


### Tutorials & Articles
- Docker Networking basics  
- Docker Volumes and persistence  
- PHP‑FPM and Nginx configuration  
- WordPress CLI usage  

### Use of AI in This Project
AI was used to:
- Clarify Docker concepts  
- Improve documentation structure  
- Validate Dockerfile and Compose best practices  
- Provide explanations and comparisons (VM vs Docker, Secrets vs Env, etc.)  
All configuration files, scripts, and infrastructure logic were written and validated manually.
