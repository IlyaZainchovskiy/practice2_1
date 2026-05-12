# AI Session Log

## 1. User Request
- Створити REST API на Node.js/Express для управління нотатками з PostgreSQL.
- Додати маршрути: GET /notes, POST /notes, GET /notes/:id, PUT /notes/:id, DELETE /notes/:id, GET /health.
- Використовувати змінні оточення для підключення до БД.
- Написати SQL-скрипт для ініціалізації таблиці notes.

## 2. Реалізовані файли
- `package.json`
- `server.js`
- `.env`
- `init.sql`
- `README.md`
- `Dockerfile`
- `.dockerignore`
- `docker-compose.yml`
- `.env.example`

## 3. Docker та Docker Compose
- Створено Multi-stage Dockerfile з `node:18-alpine`.
- Забезпечено запуск від non-root користувача.
- Додано `HEALTHCHECK` для `/health`.
- Створено `docker-compose.yml` з двома сервісами: `app` та `db`.
- Налаштування volume для збереження даних PostgreSQL.
- Додано healthcheck для PostgreSQL через `pg_isready`.

## 4. Промти та результати
### Запит 1
- Промт: "Створи REST API на Node.js/Express для управління нотатками..."
- Результат: реалізовано сервер, маршрути і SQL-скрипт.

### Запит 2
- Промт: "Напиши Multi-stage Dockerfile..."
- Результат: створено Dockerfile і .dockerignore.

### Запит 3
- Промт: "Створи файл docker-compose.yml..."
- Результат: створено docker-compose.yml та .env.example.

## 5. Подальші кроки
- Перевірити роботу Docker Compose.
- Додати приклади тестів або Postman collection.
- Верифікувати безпечність `process.env` та production-конфігурацію.