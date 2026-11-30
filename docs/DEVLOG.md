# Dev Log

## 2026-11-24: Project setup
- **Did:** New repo `Estate-Connect` (backend/ + frontend/). Generated Spring Boot with Initializr: Java 21, Maven, Web, JPA, Validation, MySQL, Flyway, Actuator, Testcontainers. Added root `.gitignore`.
- **Why:** Fresh repo so history shows only the rebuild. Java 21 = LTS. No Spring Security yet (it locks all endpoints before auth exists). No Lombok (want to explain every line). `.gitignore` keeps out generated files (`target/`), IDE settings (`.idea/`) and secrets (`.env`).
- **Problems:** Cloned the old repo by mistake (GitHub redirects renamed repos), so re-cloned the right one. `mvnw` failed because `JAVA_HOME` wasn't set, so I set it to JDK 21. IntelliJ auto-staged `.idea/`, fixed with `git restore --staged .idea`.

## 2026-11-25: Docker
- **Did:** Installed WSL 2 and Docker Desktop. `docker run hello-world` works.
- **Why:** Run MySQL (and later the app) in containers that behave the same everywhere. Docker needs WSL 2 on Windows because containers use Linux kernel features (namespaces, cgroups).

## 2026-11-30: MySQL in Docker
- **Did:** Branch `setup/docker-mysql`. Added `docker-compose.yml` (MySQL 8.4), `.env` (real secrets, ignored) and `.env.example` (template, committed). Container is up and healthy.
- **Why:** Same DB version on every machine with no manual install. Port 3307 on the laptop maps to 3306 in the container, because local MySQL already uses 3306. A named volume keeps data when the container is removed. The healthcheck shows when MySQL is actually ready.
- **Problems:** none.