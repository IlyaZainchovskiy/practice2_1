# Notes API

REST API для керування нотатками на Node.js, Express та PostgreSQL.

## Налаштування

1. Встановіть залежності:
   ```
   npm install
   ```

2. Налаштуйте базу PostgreSQL та виконайте скрипт ініціалізації:
   ```
   psql -U your_username -d notes_db -f init.sql
   ```

3. Створіть файл `.env` з параметрами підключення:
   ```
   DB_HOST=localhost
   DB_PORT=5432
   DB_NAME=notes_db
   DB_USER=your_username
   DB_PASSWORD=your_password
   PORT=3000
   ```

4. Запустіть сервер:
   ```
   npm start
   ```

## Docker

1. Збірка образу:
   ```
   docker build -t notes-api .
   ```

2. Запуск контейнера:
   ```
   docker run -p 3000:3000 --env-file .env notes-api
   ```

Образ запускається від non-root користувача та містить healthcheck.

## Docker Compose

1. Скопіюйте `.env.example` до `.env` та змініть значення:
   ```
   cp .env.example .env
   ```

2. Запустіть сервіси:
   ```
   docker-compose up -d
   ```

3. Перегляньте логи:
   ```
   docker-compose logs -f
   ```

4. Зупиніть сервіси:
   ```
   docker-compose down
   ```

Це налаштування використовує спільну мережу, зберігає дані БД у volume і має healthchecks для обох сервісів.

## API Endpoints

### GET /notes
Отримати всі нотатки.

```bash
curl -X GET http://localhost:3000/notes
```

### POST /notes
Створити нотатку.

```bash
curl -X POST http://localhost:3000/notes \
  -H "Content-Type: application/json" \
  -d '{"title":"Нова нотатка","content":"Текст нотатки","tags":["важливо","todo"]}'
```

### GET /notes/:id
Отримати нотатку за ідентифікатором.

```bash
curl -X GET http://localhost:3000/notes/1
```

### PUT /notes/:id
Оновити нотатку за ідентифікатором.

```bash
curl -X PUT http://localhost:3000/notes/1 \
  -H "Content-Type: application/json" \
  -d '{"title":"Оновлена нотатка","content":"Новий текст","tags":["оновлено"]}'
```

### DELETE /notes/:id
Видалити нотатку за ідентифікатором.

```bash
curl -X DELETE http://localhost:3000/notes/1
```

### GET /health
Health check сервісу.

```bash
curl -X GET http://localhost:3000/health
```
