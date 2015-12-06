# Mis Notas — App de notas con Vue.js 1.0

App de notas hecha con **Vue.js 1.0**: crear, editar y borrar notas contra una API REST en **PHP 5.6** con **MySQL**.

## Stack

- **Vue.js 1.0** (CDN) — `v-model`, `v-for`, `v-on`, `v-if`
- **PHP 5.6** + PDO (API REST sin framework)
- **MySQL 5.6**
- **Bootstrap 3.3** + **jQuery 1.11** (CDN, para las llamadas AJAX)
- **Docker** (opcional, para correrla hoy)

## Estructura

```
├── app/
│   ├── config.php       # Configuración y credenciales (desde .env)
│   ├── db.php           # Conexión PDO
│   └── env.php          # Carga del archivo .env
├── api/
│   └── notas.php        # API REST: GET, POST, PUT y DELETE
├── js/
│   └── app.js           # Instancia de Vue con los métodos del CRUD
├── css/
│   └── style.css
├── index.html           # Interfaz con las directivas de Vue
├── notas.sql            # Dump de la base de datos (con datos de ejemplo)
└── docker/              # Dockerfile para correrla hoy
```

## Configuración

```bash
cp .env.example .env
```

> Sin Docker usa `DB_HOST=127.0.0.1`. El dump `notas.sql` sí va en el repo.

## Correr con Docker

```bash
docker compose up -d --build
```

| Servicio   | URL                    |
|------------|------------------------|
| App        | http://localhost:8115/ |
| phpMyAdmin | http://localhost:8116/ |
| MySQL      | localhost:3325         |

## API

| Método | Ruta                 | Descripción         |
|--------|----------------------|---------------------|
| GET    | /api/notas.php       | Lista las notas     |
| POST   | /api/notas.php       | Crea una nota       |
| PUT    | /api/notas.php       | Actualiza una nota  |
| DELETE | /api/notas.php?id=N  | Elimina una nota    |
