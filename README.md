# Actividad EA2 — Despliegue de Grafana con Docker Compose y AWS ECS

**INY1105 — Infraestructura de Aplicaciones I**  
DuocUC · Escuela de Informática y Telecomunicaciones · 2026/1

---

## Instrucciones

### 1. Crea tu rama de trabajo

Clona este repositorio y crea una rama con tu nombre antes de escribir cualquier código:

```bash
git clone https://github.com/raggon-cl/iny1105-ea2-grafana-base.git
cd iny1105-ea2-grafana-base
git checkout -b nombre-apellido
```

> **Importante:** todo tu trabajo debe quedar en tu rama. No hagas commits directamente en `main`.

---

### 2. Estructura del proyecto

Este repositorio ya contiene la estructura base. Tu tarea es completar los archivos marcados con `# TODO`:

```
actividad-ea2-grafana/
├── Dockerfile            ← completar: LABEL y VOLUME
├── docker-compose.yml    ← completar: Named Volume, Bind Mount y variable de entorno
├── .dockerignore         ← ya configurado
├── .gitignore            ← ya configurado
├── README.md             ← este archivo
└── logs/                 ← directorio para el Bind Mount (no se sube a Git)
```

---

### 3. Flujo de trabajo

```
[1] Completar Dockerfile y docker-compose.yml
        ↓
[2] Validar localmente con Docker Compose
        ↓
[3] Publicar imagen en Amazon ECR
        ↓
[4] Desplegar en AWS ECS Fargate
        ↓
[5] Hacer push de tu rama a GitHub con las evidencias
```

---

### 4. Comandos de validación local

Una vez completados los archivos, verifica que todo funciona:

```bash
# Construir la imagen
docker compose build

# Iniciar el servicio
docker compose up -d

# Verificar que está corriendo
docker compose ps

# Revisar logs en tiempo real
docker compose logs -f grafana

# Verificar el Bind Mount (deben aparecer archivos de Grafana)
ls -la ./logs/

# Inspeccionar el Named Volume
docker volume inspect actividad-ea2-grafana_grafana_data
```

Accede a Grafana en: **http://localhost:3000**  
Usuario: `admin` · Contraseña: `clinica2026`

---

### 5. Entregables

Al finalizar la actividad, tu rama debe contener:

| # | Archivo / evidencia | Descripción |
|---|---|---|
| 1 | `Dockerfile` | Completado con LABEL y VOLUME |
| 2 | `docker-compose.yml` | Completado con Named Volume, Bind Mount y variable de entorno |
| 3 | `evidencias/01_compose_ps.png` | Captura: `docker compose ps` con estado `running` |
| 4 | `evidencias/02_grafana_local.png` | Captura: interfaz de Grafana en `http://localhost:3000` |
| 5 | `evidencias/03_logs_host.png` | Captura: contenido del directorio `./logs/` |
| 6 | `evidencias/04_ecr_imagen.png` | Captura: imagen `grafana-clinica:1.0.0` visible en la consola ECR |
| 7 | `evidencias/05_ecs_running.png` | Captura: tarea ECS en estado `RUNNING` con IP pública |
| 8 | `evidencias/06_grafana_aws.png` | Captura: interfaz de Grafana accesible desde la IP pública de ECS |

Crea el directorio `evidencias/` en tu rama y agrega las capturas antes de hacer push.

---

### 6. Subir tu trabajo

```bash
# Agregar todos los cambios
git add .
git commit -m "feat: Grafana containerizado con persistencia dual - Nombre Apellido"

# Subir tu rama
git push origin nombre-apellido
```

---

*Docente: Rodrigo Aguilar G. — r.aguilarg@profesor.duoc.cl*
