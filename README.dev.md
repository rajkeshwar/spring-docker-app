# Development Mode - Quick Reference

Run the application with Docker services (MySQL, Keycloak, NGINX) and Spring Boot locally for development.

## 🚀 Quick Start

```bash
# 1. Start Docker services
docker-compose -f docker-compose.dev.yml up -d

# 2. Configure Keycloak (first time only)
# Visit http://localhost:8080/admin
# See DEV_GUIDE.md for detailed Keycloak setup

# 3. Run Spring Boot from your IDE or:
cd spring-api
mvn spring-boot:run -Dspring-boot.run.profiles=dev
```

## 📋 Service Access

| Service | URL | Credentials |
|---------|-----|-------------|
| **Web App** | http://localhost | - |
| **Spring API** | http://localhost:8080 | - |
| **Keycloak Admin** | http://localhost:9090/admin | admin / admin |
| **MySQL** | localhost:3307 | appuser / apppassword |
| **Adminer (DB UI)** | http://localhost:8081 | - |
| **MailCatcher (Email)** | http://localhost:8025 | - |

## 🗂️ Files for Development

```
docker-compose.dev.yml           # Docker services only
nginx/Dockerfile.dev             # Dev NGINX build
nginx/conf.d/dev.conf           # Dev NGINX config
spring-api/.../application-dev.yml  # Dev Spring config
.env.dev                        # Dev environment variables
DEV_GUIDE.md                    # Complete development guide
```

## 🔧 Common Commands

```bash
# Start services
docker-compose -f docker-compose.dev.yml up -d

# View logs
docker-compose -f docker-compose.dev.yml logs -f

# Stop services
docker-compose -f docker-compose.dev.yml down

# Restart a service
docker-compose -f docker-compose.dev.yml restart nginx

# Run Spring Boot with debug
mvn spring-boot:run -Dspring-boot.run.profiles=dev \
  -Dspring-boot.run.jvmArguments="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005"

# Connect to MySQL
mysql -h 127.0.0.1 -P 3307 -u appuser -papppassword appdb
```

## 🏗️ Architecture

```
┌─────────────────────────────────────┐
│         Your Development Machine     │
│                                     │
│  ┌────────────────┐                │
│  │  Spring Boot   │ ← IDE          │
│  │   Port 8080    │                │
│  └────────┬───────┘                │
│           │                         │
│   ┌───────┴──────────┐             │
│   ↓                  ↓              │
│  Docker:          Docker:           │
│  MySQL:3306      Keycloak:8080     │
│                                     │
│  Docker: NGINX:80                  │
│  (Proxies to Spring Boot)          │
└─────────────────────────────────────┘
```

## ⚙️ How It Works

1. **MySQL** runs in Docker, exposed on **localhost:3307**
2. **Keycloak** runs in Docker, exposed on **localhost:9090**
3. **Spring Boot** runs on your machine (port 8080), connects to Docker services
4. **NGINX** runs in Docker, proxies API calls to your Spring Boot instance
5. **React** build served by NGINX at **localhost:80**

## 🐛 Debugging

**Spring Boot:**
- Set breakpoints in your IDE
- Use dev profile: `-Dspring.profiles.active=dev`
- Logs: `logs/spring-api.log`

**Database:**
- Use Adminer: http://localhost:8081
- Or MySQL CLI: `mysql -h 127.0.0.1 -P 3306 -u appuser -p`

**NGINX:**
- Logs: `docker logs nginx-gateway`
- Config: `nginx/conf.d/dev.conf`
- Test API: `curl http://localhost/api/users`

## 📖 Full Documentation

See **[DEV_GUIDE.md](DEV_GUIDE.md)** for:
- Complete setup instructions
- Keycloak configuration
- Database management
- Troubleshooting guide
- Testing procedures
- IDE-specific tips

## 🔄 Workflow

1. Make code changes in your IDE
2. Spring Boot auto-reloads (with DevTools)
3. Test API: `curl http://localhost:8080/api/users`
4. Test via NGINX: `curl http://localhost/api/users`
5. Check logs: `tail -f logs/spring-api.log`

## 💡 Tips

- Use **Adminer** (http://localhost:8081) for easy database management
- **MailCatcher** (http://localhost:8025) catches all emails from Keycloak
- NGINX proxies `/api/*` to `host.docker.internal:8080`
- Spring Boot connects to MySQL at `localhost:3307`
- Keycloak accessible at `localhost:9090`

## 🛑 Clean Restart

```bash
# Stop and remove everything
docker-compose -f docker-compose.dev.yml down -v

# Start fresh
docker-compose -f docker-compose.dev.yml up -d --build

# Reconfigure Keycloak (data was cleared)
```

---

**Need help?** Check [DEV_GUIDE.md](DEV_GUIDE.md) for detailed instructions.