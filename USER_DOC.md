**User Documentation — Inception Project**

---

## 🧩 Overview of the Services

The stack provides the following services:

- **Nginx** — HTTPS reverse proxy serving WordPress  
- **WordPress (PHP-FPM)** — Main website  
- **MariaDB** — Database for WordPress  
- **Redis (bonus)** — WordPress object cache  
- **FTP server (bonus)** — File transfer access to WordPress content  
- **Adminer (bonus)** — Web interface for managing the database  
- **Static website (bonus)** — Lightweight Nginx server on port 8081  
- **Portainer (bonus)** — Web UI for managing Docker containers  

All services run inside isolated Docker containers and communicate through a dedicated Docker network.

---

## ▶️ Starting the Project

To start the entire stack, run:

```bash
make
```
or bonus
```bash
make bonus
```

This command will:

- Build all Docker images  
- Create the required volumes  
- Start the containers in the correct order  
- Initialize WordPress if needed  

Once the command completes, the infrastructure is fully operational.

---

## ⏹️ Stopping the Project

To stop all running containers:

```bash
make down
```
or bonus
```bash
make bonus_down
```

This stops the services but **does not delete the data** stored in volumes.

---

## 🗑️ Cleaning the Project

### Remove containers (but keep data):
```bash
make clean
```
or bonus
```bash
make bonus_clean
```

### Remove containers **and** all persistent data:
```bash
make fclean
```
or bonus
```bash
make bonus_fclean
```

⚠️ **Warning:**  
`make fclean` deletes the MariaDB and WordPress volumes.  
All website content and database data will be lost.

---

## 🌐 Accessing the Website

Once the stack is running, you can access:

### **Public Website**
```
https://localhost
```

### **WordPress Admin Panel**
```
https://localhost/wp-admin
```

Use the administrator credentials defined in your `.env` file.

---

## 🌐 Accessing the Services

### 🔵 WordPress (Main Website)
- URL: **https://localhost**
- Admin panel: **https://localhost/wp-admin**
- Credentials: defined in the `.env` file

---

### 🟥 Adminer (Database Administration)
- URL: **http://localhost:8080**
- Server: `mariadb`
- Database: `wordpress`
- Username: stored in `.env`
- Password: stored in `.env`

Adminer allows you to inspect tables, run SQL queries, and manage the database.

---

### 🟩 Redis (Cache)
Redis is automatically enabled for WordPress.

To check its status (inside the WordPress container):

```bash
wp redis status --allow-root
```

---

### 🟧 FTP Server
Used to upload files to the WordPress content directory.

- Host: `localhost`
- Port: **21**
- Passive ports: **21000–21010**
- Username: stored in `.env`
- Password: stored in `.env`

The FTP server is chrooted to the WordPress directory for security.

---

### 🟦 Static Website
A lightweight Nginx server hosting a simple static site.

- URL: **http://localhost:8081**

---

### 🟪 Portainer (Docker Management UI)
Portainer provides a graphical interface to manage Docker containers, volumes, networks, and logs.

- URL: **http://localhost:9000**
- First login: create an admin password
- Then select **Local** to access the environment

---

## 🔑 Credentials Management

All credentials are stored in the `.env` file in the srcs folder.

This includes:

- MariaDB username and password  
- WordPress admin username and password  
- WordPress regular user credentials  
- Database name and host  

Example variables:

```
DB_USER=your_db_user
DB_PASSWORD=your_password
WP_ADMIN=your_wp_admin
WP_ADMIN_PASSWORD=your_admin_password
```

### ⚠️ Important Notes
- The `.env` file **must not** be committed to Git.  
- If you lose your credentials, you can regenerate them by editing `.env` and rebuilding the stack.

---

## 🩺 Checking That the Services Are Running Correctly

### 1. List running containers
```bash
docker ps
```

All services should appear with the status **Up**.

### 2. Check logs of a service

```bash
docker logs <service_name>
```

Example:

```bash
docker logs wordpress
docker logs mariadb
docker logs nginx
```

### 3. Test database connectivity (optional)
```bash
docker exec -it mariadb sh
```
```bash
mariadb -u$DB_USER -p$DB_PASSWORD $DB_NAME
```

### 4. Verify WordPress is responding
Open:

```
https://localhost
```

If the page loads, the stack is working.


### 4. Check Redis status (inside WordPress container)

```bash
wp redis status
```

### 5. Check Portainer status

Open:

```
http://localhost:9000
```

If the login page appears, Portainer is running.

---


## 📦 Where Data Is Stored

### **MariaDB Data**
Stored in a Docker volume:
```
mariadb_data
```

### **WordPress Files**
Stored in:
```
wordpress_data
```

These volumes ensure that data persists even if containers are rebuilt or restarted.

---

## 🧹 Resetting the Website

If you want to reset the entire environment:

```bash
make fclean
make
```

This will:

- Delete all data  
- Rebuild everything  
- Reinstall WordPress from scratch  
