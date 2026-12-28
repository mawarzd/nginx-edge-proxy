# nginx-edge-proxy

Стенд reverse proxy: внешний nginx принимает HTTP и HTTPS, проксирует запросы на внутренний backend, пишет access log и ограничивает частоту запросов.

## Состав

| Сервис | Порт | Роль |
| --- | --- | --- |
| edge | 8089 / 8443 | TLS, rate limit, security headers |
| backend | внутри сети | Отдаёт страницу приложения |

## Запуск

```bash
make up
make smoke
```

Проверка:

- http://localhost:8089
- https://localhost:8443 (самоподписанный сертификат)

Остановка: `make down`.

Сертификат создаётся скриптом `scripts/gen-certs.sh` и в git не хранится.
