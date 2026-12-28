# 05_Website_Landing — сайт и лендинг

Каталог для исходников статического сайта и материалов публикации.

## Что здесь хранить

- `index.html` — главную страницу лендинга и, при необходимости, отдельные страницы;
- статические ресурсы: CSS, JavaScript, изображения, иконки, шрифты;
- технические файлы публикации: `robots.txt`, `sitemap.xml`, `404.html`, `CNAME`, инструкции GitHub Pages;
- документацию по Яндекс Метрике, карте целей и UTM-разметке (только публичный ID счётчика).

## Правила

- Сайт статический: HTML/CSS/JS, хостинг GitHub Pages, аналитика Яндекс Метрика.
- Контент, тарифы, адреса и преимущества сверять с `../PROJECT_CONTEXT.md`.
- Секретные ключи, `.env` и локальные БД в каталог не помещать. После задачи обновить `../ROADMAP.md`.

## Публикация на GitHub Pages

- Репозиторий: `https://github.com/alexpaa-create/shin-otel73`, ветка `main`, публикуется корень этой папки.
- Живой сайт: `https://alexpaa-create.github.io/shin-otel73/`.
- Первичная настройка уже выполнена: `git init -b main`, `git remote add origin …`, `git fetch origin main`, `git reset --mixed origin/main` (рабочий свежий `index.html` при этом сохранён), далее `git add .`, `git commit -m "Update landing"`, `git push origin main`.
- `deploy.bat` автоматизирует публикацию: `git add .` → при наличии изменений `git commit -m "Update landing"` → `git push origin main`. Запуск — двойным кликом или из терминала: `deploy.bat --no-pause`.
- Аутентификация Git хранится в Windows Credential Manager (Git Credential Manager), а не в `deploy.bat`, `.git/config` или репозитории. Токен в коде и документации отсутствует.
- Если меняете `index.html`, достаточно сохранить файл и запустить `deploy.bat`; через некоторое время GitHub Pages обновит сайт. Статус сборки: `https://github.com/alexpaa-create/shin-otel73/actions`.
