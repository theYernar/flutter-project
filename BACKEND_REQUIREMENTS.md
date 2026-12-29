# Задачи для бэкенда — закрытие недостающих данных и API (ELEMENTO API v1)

Все основные разделы мобильного приложения (**Главная, Каталог, Карточка товара, Избранное/Образы, Корзина, Оформление заказа, Профиль, Мои заказы, Адреса, Возвраты, Отзывы, Elemento Club, Настройки, SMS-авторизация, Push-токены**) уже подключены к `http://89.35.124.191:8081/api/v1`.

Ниже — конкретный список доработок со стороны бэкенда (по приоритетам `P0` → `P1` → `P2`), чтобы полностью убрать оставшиеся моки/фолбэки и вывести приложение в продакшн.

---

## P0 — Обязательно до релиза


### 2. Заполнить конфиг `GET /api/v1/settings` и инфо-страницы `GET /api/v1/pages/{slug}`
- Заполнить ненулевыми значениями в `GET /api/v1/settings`:
  - `boutique_address` — адрес бутика для самовывоза и возврата;
  - `contact_phone`, `whatsapp_url`, `telegram_url` — контакты для связи со стилистом, записи на примерку и кнопки «Связаться» в заказе;
  - `pages`:
    ```json
    {
      "terms": "terms",
      "privacy": "privacy",
      "delivery": "delivery",
      "size_guide": "size-guide"
    }
    ```
- Наполнить соответствующие страницы в `GET /api/v1/pages/{slug}`.

---

## P1 — Закрыть моки в оформлении заказа (Checkout)

Сейчас временные слоты, способы оплаты и тестовые карты захардкожены в `lib/src/feature/cart/data/cart_mock_data.dart`.

### 4. Конфиг оформления заказа: доставка, слоты, бутики и расчёт стоимости
Добавить `GET /api/v1/checkout/config` (или `POST /api/v1/checkout/calculate` с адресом и корзиной):
```json
{
  "data": {
    "delivery_fee": 0,
    "free_delivery_from": 50000,
    "boutiques": [
      {
        "id": "almaty_esentai",
        "name": "Бутик Elemento78",
        "address": "Алматы, пр. Достык, 134"
      }
    ],
    "delivery_slots": [
      { "id": "tomorrow_10_14", "label": "Завтра, 10–14" },
      { "id": "tomorrow_14_18", "label": "Завтра, 14–18" }
    ],
    "pickup_slots": [
      { "id": "today_16_20", "label": "Сегодня, 16–20" },
      { "id": "tomorrow_10_14", "label": "Завтра, 10–14" }
    ],
    "payment_methods": [
      { "id": "apple_pay", "title": "Apple Pay", "subtitle": "Face ID или Touch ID" },
      { "id": "card_online", "title": "Картой онлайн", "subtitle": "Visa, Mastercard" },
      { "id": "cash_on_delivery", "title": "При получении", "subtitle": "Картой или наличными курьеру" }
    ]
  }
}
```

Расширить запросы `POST /api/v1/account/orders` и `POST /api/v1/orders`, чтобы принимали и сохраняли:
- `delivery_method`: `"courier"` | `"pickup"`
- `delivery_slot_id`: `string`
- `payment_method`: `"card_online"` | `"apple_pay"` | `"cash_on_delivery"`
- `card_id`: `string | int` (опционально, если выбрана сохранённая карта)
- `promo_code`: `string` (опционально)
- `use_bonuses`: `int` (опционально, количество бонусов к списанию)

Расширить ответы `GET /api/v1/account/orders` и `GET /api/v1/account/orders/{reference}` полями:
- `delivery_method`, `delivery_slot_label`, `delivery_fee`
- `payment_method`, `payment_card_last4`
- `receipt_url` — ссылка или PDF для кнопки **«Электронный чек»** в деталях доставленного заказа.

### 5. Онлайн-оплата и сохранённые карты
Интегрировать платёжный шлюз (CloudPayments / Freedom Pay / Kaspi / Halyk Epay):
- `GET /api/v1/account/cards` — список токенизированных карт:
  ```json
  {
    "data": [
      {
        "id": "card_1",
        "brand": "visa",
        "last4": "4417",
        "expiry": "08/28",
        "is_primary": true
      }
    ]
  }
  ```
- `POST /api/v1/account/cards` — привязка карты (или выдача URL/токена платёжного шлюза для привязки).
- `DELETE /api/v1/account/cards/{id}` — удаление сохранённой карты.
- `PATCH /api/v1/account/cards/{id}/primary` — выбор основной карты.
- В ответе `POST /api/v1/account/orders` / `POST /api/v1/orders` — статус и параметры оплаты (`payment_status`, `payment_url` / 3DS при необходимости) + вебхук обновления статуса заказа.

### 6. Промокоды и списание бонусов
- `POST /api/v1/account/cart/promo` (`{ "code": "WELCOME10" }`) и `DELETE /api/v1/account/cart/promo` — проверка/применение промокода и возврат `promo_code`, `discount_amount`, `discount_percent` и пересчитанного `total` в ответе корзины.
- Поддержка списания бонусов Elemento Club при расчёте и оформлении заказа + возврат максимально допустимой суммы списания.

---

## P2 — Закрыть моки в ИИ-примерочной («Подборка») и мелкие фолбэки

### 7. ИИ-примерочная (вкладка «Подборка» и кнопка «Примерить с ИИ» на товаре)
Сейчас полностью работает на моках (`lib/src/feature/selection/data/selection_mock_data.dart`):
- `GET /api/v1/selection` — список доступных для примерки вещей:
  ```json
  {
    "data": {
      "onboarding_image_url": "https://...",
      "recommended_size": "S",
      "garments": [
        {
          "id": "garment_1",
          "product_slug": "demo-dress-midi",
          "title": "Платье миди",
          "price": 54900,
          "currency": "KZT",
          "image_url": "https://...",
          "sizes": [{ "label": "S", "in_stock": true }]
        }
      ]
    }
  }
  ```
- `POST /api/v1/selection/try-on` (`multipart/form-data`: `garment_id` / `product_slug`, `photo` пользователя) → `{ "job_id": "...", "status": "queued" | "processing" | "ready", "result_image_url": "..." }`.
- `GET /api/v1/selection/try-on/{job_id}` — проверка статуса генерации и URL готового изображения.

### 8. Мелкие поля и улучшения существующих API
- **`GET /api/v1/account/club`**: добавить поле `background_url` для фона карточки лояльности (сейчас используется статический Unsplash-фолбэк).
- **Популярные поисковые запросы**: добавить `GET /api/v1/search/popular` (или поле `popular_queries` в `GET /api/v1/settings`), чтобы убрать захардкоженные `['платье', 'жакет', 'джемпер']`.
- **Мультиязычность (`Accept-Language`)**: если нужно переводить каталог, категории, статусы заказов и инфо-страницы на `kk` и `en` — поддержать заголовок `Accept-Language: ru | kk | en`.


---

## Чек-лист тестовых данных для QA на стенде
- 1 активный заказ (`status: "new"` или `"processing"`, `can_cancel: true`) — для проверки таймлайна и отмены.
- 1 доставленный заказ (`status: "completed"`, `can_return: true`, `return_until`, `items[].returnable_quantity >= 1`, `items[].can_review: true`) — для сквозной проверки возврата и отзыва с фото.
- Начисленные бонусы и минимум 2–3 транзакции в `GET /api/v1/account/club/history` (начисление и списание).
