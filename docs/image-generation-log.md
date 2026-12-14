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
| `udalennaya-rabota-v-poezdke-i-otpuske` | /article/udalennaya-rabota-v-poezdke-i-otpuske/ | `images/editorial/travel-hotel-desk.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) | `images/editorial/travel-hotel-desk.prompt.txt` | обложка статьи, 1376×774 |
| `v-kakoj-komnate-luchshe-rabotat-na-udalenke` | /article/v-kakoj-komnate-luchshe-rabotat-na-udalenke/ | `images/editorial/rooms-three-corners.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) | `images/editorial/rooms-three-corners.prompt.txt` | обложка статьи, 1376×774 |
| `rabochee-mesto-v-odnushke-s-rebenkom` | /article/rabochee-mesto-v-odnushke-s-rebenkom/ | `images/editorial/one-room-adult-and-kid.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) | `images/editorial/one-room-adult-and-kid.prompt.txt` | обложка статьи, 1376×774 |
| `rabochee-mesto-v-semnoy-kvartire` | /article/rabochee-mesto-v-semnoy-kvartire/ | `images/editorial/rental-clamp-desk.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) | `images/editorial/rental-clamp-desk.prompt.txt` | обложка статьи, 1376×774 |
| `5-luchshih-ergonomichnyh-kresel-rejting` | /article/5-luchshih-ergonomichnyh-kresel-rejting/ | `images/editorial/10-5-luchshih-ergonomichnyh-kresel-rejting.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) + подписи SVG/sharp | `images/editorial/10-5-luchshih-ergonomichnyh-kresel-rejting.prompt.txt` | обложка статьи вместо SVG-кадра, 1376×768, 52 КБ |
| `akusticheskie-paneli-dlya-domashnego-kabineta` | /article/akusticheskie-paneli-dlya-domashnego-kabineta/ | `images/editorial/13-akusticheskie-paneli-dlya-domashnego-kabineta.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) + подписи SVG/sharp | `images/editorial/13-akusticheskie-paneli-dlya-domashnego-kabineta.prompt.txt` | обложка статьи вместо SVG-кадра, 1376×768, 58 КБ |
| `balans-raboty-i-lichnoj-zhizni-na-udalenke` | /article/balans-raboty-i-lichnoj-zhizni-na-udalenke/ | `images/editorial/15-balans-raboty-i-lichnoj-zhizni-na-udalenke.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen), итерация 2 + подписи SVG/sharp | `images/editorial/15-balans-raboty-i-lichnoj-zhizni-na-udalenke.prompt.txt` | обложка статьи вместо SVG-кадра, 1376×768, 75 КБ |
| `chto-podarit-udelenshchiku` | /article/chto-podarit-udelenshchiku/ | `images/editorial/16-chto-podarit-udelenshchiku.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) + подписи SVG/sharp | `images/editorial/16-chto-podarit-udelenshchiku.prompt.txt` | обложка статьи вместо SVG-кадра, 1376×768, 101 КБ |
| `domashnij-ofis-s-nulya-nedorogo` | /article/domashnij-ofis-s-nulya-nedorogo/ | `images/editorial/17-domashnij-ofis-s-nulya-nedorogo.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) + подписи SVG/sharp | `images/editorial/17-domashnij-ofis-s-nulya-nedorogo.prompt.txt` | обложка статьи вместо SVG-кадра, 1376×768, 91 КБ |
| `ergonomika-rabochego-mesta-nastroyka` | /article/ergonomika-rabochego-mesta-nastroyka/ | `images/editorial/18-ergonomika-rabochego-mesta-nastroyka.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen) + подписи SVG/sharp | `images/editorial/18-ergonomika-rabochego-mesta-nastroyka.prompt.txt` | обложка статьи вместо SVG-кадра, 1376×768, 43 КБ |

## Ревизии обложек по замечаниям владельца (2026-12-14)

| `rooms-three-corners` | ревизия обложки 2026-12-14 по замечаниям владельца | `images/editorial/rooms-three-corners.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen), итерация 3 | `images/editorial/rooms-three-corners.prompt.txt` | замена первой версии на текущую |
| `one-room-adult-and-kid` | ревизия обложки 2026-12-14 по замечанию владельца: игрушки вместо двух рюкзаков на полке, один рюкзак на полу; возвращена спокойная композиция прошлых образцов | `images/editorial/one-room-adult-and-kid.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen), итерация 4 | `images/editorial/one-room-adult-and-kid.prompt.txt` | финальная версия, 1376×774 |
| `rental-clamp-desk` | ревизия обложки 2026-12-14 по замечаниям владельца | `images/editorial/rental-clamp-desk.jpg` | 2026-12-14 | Codebuff, generate_image (image-gen), итерация 3 | `images/editorial/rental-clamp-desk.prompt.txt` | замена первой версии на текущую |
