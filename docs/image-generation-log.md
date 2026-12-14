# Реестр сгенерированных картинок

Одна строка на каждую генерацию: какая статья, что за файл, когда сделано, чем и по какому промпту.
Запись добавляется сразу после генерации, до вставки картинки на сайт.
Права: изображение создано моделью по нашему промпту, чужих произведений в нём нет, сторонние
лицензии не применяются (`images/SOURCES.md`).

Промпт хранится файлом рядом с картинкой: `images/editorial/<имя>.prompt.txt`.

| Статья (slug) | Ссылка | Файл картинки | Дата генерации | Модель / сервис | Промпт | Где стоит |
|---|---|---|---|---|---|---|
| `stol-s-elektroprivodom-polza-dlya-spiny` | /article/stol-s-elektroprivodom-polza-dlya-spiny/ | `images/keep-the-illustration-style-palette-both.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen), итерация 2 | `images/editorial/standing-desk-kinetics.prompt.txt`, блок «Промпт (итоговая итерация)» | не публикуется, исходник-основа |
| `stol-s-elektroprivodom-polza-dlya-spiny` | /article/stol-s-elektroprivodom-polza-dlya-spiny/ | `images/editorial/standing-desk-kinetics.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) + подписи SVG/sharp | `images/editorial/standing-desk-kinetics.prompt.txt` | обложка статьи, 1376×807, 105 КБ |
