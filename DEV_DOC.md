**Developer Documentation — Inception Project**

---

## 🧩 Overview

This document explains how a developer can set up, build, run, and maintain the Inception infrastructure.  
It covers environment preparation, Docker image building, container management, and data persistence.

The goal is to provide a clear and reproducible workflow for any developer working on the project.

---

# 🛠️ 1. Prerequisites

Before working on the project, ensure the following tools are installed:

### **Required Software**
- **Docker Engine**  
- **Docker Compose**  
- **GNU Make**
- **OpenSSL** (optional, for generating certificates)
- **Git**

### **Project Structure**
```
.
├── srcs/
│   ├── docker-compose.yml
│   ├── .env
│   ├── requirements/
│       ├── nginx/
│       ├── wordpress/
│       ├── mariadb/
│       └── bonus/
│           ├── docker-compose-bonus.yml
│           ├── bonus-nginx/
│           ├── bonus-wordpress/
│           ├── bonus-mariadb/
│           ├── bonus-redis/
│           ├── bonus-ftp/
│           ├── bonus-adminer/
│           ├── bonus-static/
│           └── bonus-portainer/  
├── DEV_DOC.md
├── README.md
├── USER_DOC.md
└── Makefile
```

### **Environment File**
A `.env` file **must exist** in the srcs director.  
It contains all environment variables required by the stack.

Example:
```
DB_NAME=your_db_name
DB_USER=your_db_user
DB_PASSWORD=your_password
WP_ADMIN=your_wp_admin
WP_ADMIN_PASSWORD=your_admin_password
```

⚠️ **Never commit the `.env` file to Git.**

---

# 🏗️ 2. Setting Up the Environment

### **1. Clone the repository**
```bash
git clone <repository_url>
cd inception
```

### **2. Create the `.env` file**
Copy the template if provided, or create it manually.

### **3. Create required directories**
The Makefile handles this automatically, but you can create them manually:

```bash
mkdir -p /home/$USER/data/mariadb
mkdir -p /home/$USER/data/wordpress
```

### **4. Check permissions**
Ensure Docker can access the directories:

```bash
sudo chown -R $USER:$USER /home/$USER/data
```

---

# 🚀 3. Building & Running the Project

### **Start the full stack**
```bash
make
```

This command will:

- Build all Docker images using custom Dockerfiles  
- Create the Docker network  
- Create persistent volumes  
- Start all services in the correct order  
- Initialize WordPress if needed  

### **Rebuild images**
```bash
docker compose build
```

### **Start without rebuilding**
```bash
docker compose up -d
```

### **Stop the stack**
```bash
make down
```

---

# 🧰 4. Managing Containers & Services

### **List running containers**
```bash
docker ps
```

### **View logs**
```bash
docker logs <service>
```
Example: 

```bash
docker logs nginx
docker logs wordpress
docker logs mariadb
```

### **Access a container shell**
```bash
docker exec -it <service> /bin/bash
```
Example:

```bash
docker exec -it wordpress sh
docker exec -it mariadb sh
```

### **List Docker volumes**

```bash
docker volume ls
```

### **Inspect a volume**

```bash
docker volume inspect <volume>
```

### **Clean unused data**

```bash
docker system prune -af
```

### **Restart a service**
```bash
docker compose restart <service>
```
Example:

```bash
docker compose restart wordpress
```

### **Stop a single service**
```bash
docker compose stop <service>
```
Example:

```bash
docker compose stop mariadb
```

---

# 💾 5. Data Persistence

The project uses **Docker volumes** to persist data across container rebuilds.

### **MariaDB Data**
Stored in:
```
mariadb_data
```

Contains:
- Databases  
- Tables  
- Users  
- WordPress content  

### **WordPress Data**
Stored in:
```
wordpress_data
```

Contains:
- Themes  
- Plugins  
- Uploaded media  
- WordPress core files  

### **Inspect volumes**
```bash
docker volume ls
docker volume inspect mariadb_data
```

### **Remove volumes**
⚠️ This deletes all data.

```bash
docker volume rm mariadb_data wordpress_data
```

Or via Makefile:

```bash
make fclean
```

---

# 🧩 6. Service Implementation Details

Below is a summary of how each service is built and configured.

---

## 🔵 Nginx

- Built from a Debian-based Dockerfile  
- Installs Nginx and OpenSSL  
- Generates a self-signed TLS certificate  
- Acts as a reverse proxy to WordPress (PHP-FPM)  
- Listens on port **443**  

Configuration file:  
`/etc/nginx/conf.d/default.conf`

---

## 🟣 WordPress + PHP-FPM

- Built from Debian  
- Installs PHP-FPM and required extensions  
- Installs WordPress using `wp-cli`  
- Configures WordPress using environment variables  
- Connects to MariaDB and Redis  
- Stores data in `/home/<login>/data/wordpress`

---

## 🟥 MariaDB

- Built from Debian  
- Installs MariaDB server  
- Initializes database using environment variables  
- Stores data in `/home/<login>/data/mariadb`  
- Exposes port **3306** internally  

---

## 🟩 Redis (Bonus)

- Built from Debian  
- Installs `redis-server`  
- Runs with default configuration  
- Used by WordPress as an object cache  
- No external port exposed  

---

## 🟧 FTP Server (Bonus)

- Built from Debian  
- Installs `vsftpd`  
- Configured with:
  - chroot jail  
  - passive mode (21000–21010)  
  - user credentials from `.env`  
- Shares the WordPress directory  

---

## 🟦 Adminer (Bonus)

- Built from Debian  
- Runs using PHP’s built-in server:
  ```
  php -S 0.0.0.0:8080
  ```
- Provides a lightweight SQL administration interface  
- Accessible at `http://localhost:8080`

---

## 🟨 Static Website (Bonus)

- Built from Debian  
- Installs Nginx  
- Serves static HTML/CSS files  
- Accessible at `http://localhost:8081`

---

## 🟪 Portainer (Free-Choice Bonus)

- Built from Debian  
- Downloads Portainer CE release archive  
- Extracts into `/opt/portainer`  
- Exposes ports:
  - **9000** (HTTP)
  - **9443** (HTTPS)
- Mounts Docker socket:
  ```
  /var/run/docker.sock:/var/run/docker.sock
  ```
- Uses Docker volume `portainer_data` for persistence  
- Provides a full Docker management UI  

---



# 🧪 7. Development Workflow

### **Modify a Dockerfile**
After editing a Dockerfile:

```bash
docker compose build <service>
docker compose up -d
```

### **Modify WordPress configuration**
Changes inside the container must be reflected in the volume.

### **Modify Nginx configuration**
After editing `nginx.conf`:

```bash
docker compose restart nginx
```

### **Debugging WordPress**
```bash
docker exec -it wordpress sh
wp plugin list --allow-root
```

### **Debugging MariaDB**
```bash
docker exec -it mariadb sh
```

```bash
mariadb -u$DB_USER -p$DB_PASSWORD $DB_NAME
```

---

# 🧹 8. Cleaning the Environment

### **Remove containers**
```bash
make clean
```

### **Remove containers + volumes**
```bash
make fclean
```

### **Rebuild everything from scratch**
```bash
make fclean
make
```

---

# 🧭 9. Where Everything Is Stored

| Component | Location |
|----------|----------|
| WordPress files | `/home/$USER/data/wordpress` |
| MariaDB data | `/home/$USER/data/mariadb` |
| Docker volumes | Managed by Docker |
| Docker images | `docker images` |
| Logs | `docker logs <service>` |

| Service    | Volume Name       |
|------------|-------------------|
| Portainer  | `portainer_data`  |

---

# 🛡️ 10. Security Notes

- Never commit `.env` to Git  
- Use strong passwords  
- Use Docker Secrets for production deployments  
- Do not expose MariaDB ports to the host  
- Use HTTPS for Nginx  

---

# 📚 11. Useful Commands Summary

```bash
make                # Build and start everything
make down           # Stop the stack
make clean          # Remove containers
make fclean         # Remove containers + volumes
docker ps           # List running containers
docker logs <svc>   # View logs
docker exec -it <svc> sh   # Enter a container
docker compose build        # Rebuild images
docker volume ls            # List volumes
```
