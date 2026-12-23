/// Raw `Map` mock data for the Cart screen.
///
/// Mirrors the expected backend JSON shape so integrating real API endpoints
/// later only requires replacing the return value in `CartRemoteDSImpl`.
const Map<String, dynamic> cartMockData = {
  'currency': '₸',
  'items': [
    {
      'id': 'cart_item_1',
      'product_id': 'demo-dress-midi',
      'slug': 'demo-dress-midi',
      'variant_id': 13,
      'title': 'Демо · Платье миди',
      'color_name': 'Черный',
      'size': 'M',
      'quantity': 1,
      'price': 54900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=400&q=80',
      'sizes': [
        {'label': 'XS', 'in_stock': true},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': false},
      ],
    },
    {
      'id': 'cart_item_2',
      'product_id': 'demo-jacket-classic',
      'slug': 'demo-jacket-classic',
      'variant_id': 13,
      'title': 'Демо · Жакет классический',
      'color_name': 'Графит',
      'size': 'S',
      'quantity': 1,
      'price': 68900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=400&q=80',
      'sizes': [
        {'label': 'XS', 'in_stock': false},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': true},
      ],
    },
    {
      'id': 'cart_item_3',
      'product_id': 'demo-knit-jumper',
      'slug': 'demo-knit-jumper',
      'variant_id': 13,
      'title': 'Демо · Джемпер',
      'color_name': 'Шоколад',
      'size': 'M',
      'quantity': 1,
      'price': 39900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=400&q=80',
      'sizes': [
        {'label': 'XS', 'in_stock': true},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': false},
      ],
    },
  ],
  'from_favorites': [
    {
      'id': 'fav_item_1',
      'title': 'Платье в ёлочку на молнии',
      'price': 49400,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=500&q=80',
    },
    {
      'id': 'fav_item_2',
      'title': 'Платье-футляр миди',
      'price': 62500,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
    },
    {
      'id': 'fav_item_3',
      'title': 'Жакет-платье с запахом',
      'price': 68900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=500&q=80',
    },
  ],
};

/// Raw `Map` mock data for Checkout defaults, delivery slots, saved addresses, and payment options.
const Map<String, dynamic> checkoutMockConfig = {
  'default_city': 'Алматы',
  'default_street': 'пр. Достык, 97',
  'pickup_address': 'Алматы, ТРЦ Esentai Mall, 2 этаж, бутик Sartoria',
  'saved_addresses': [
    {
      'id': 'addr_home',
      'label_type': 'home',
      'label': 'Дом',
      'city': 'Алматы',
      'street': 'пр. Достык, 97',
      'apartment': '42',
      'entrance': '2',
      'floor': '6',
      'intercom': '42К',
      'comment': '',
      'formatted': 'Алматы, пр. Достык, 97, кв. 42',
    },
    {
      'id': 'addr_work',
      'label_type': 'work',
      'label': 'Работа',
      'city': 'Алматы',
      'street': 'пр. Аль-Фараби, 77/7',
      'apartment': 'офис 504',
      'entrance': '1',
      'floor': '5',
      'intercom': '',
      'comment': 'Оставить на ресепшене',
      'formatted': 'Алматы, пр. Аль-Фараби, 77/7, офис 504',
    },
  ],
  'delivery_slots': [
    {'id': 'tomorrow_10_14', 'label': 'Завтра, 10–14'},
    {'id': 'tomorrow_14_18', 'label': 'Завтра, 14–18'},
    {'id': 'fri_10_14', 'label': 'Пт, 10–14'},
  ],
  'pickup_slots': [
    {'id': 'today_16_20', 'label': 'Сегодня, 16–20'},
    {'id': 'tomorrow_10_14', 'label': 'Завтра, 10–14'},
    {'id': 'tomorrow_14_18', 'label': 'Завтра, 14–18'},
  ],
  'default_user': {'first_name': 'Айгерим', 'last_name': 'Нурланова', 'phone': '+7 701 234 56 78'},
  'saved_cards': [
    {'id': 'card_4417', 'brand': 'visa', 'last4': '4417', 'expiry': '08/28', 'is_primary': true},
    {
      'id': 'card_0921',
      'brand': 'mastercard',
      'last4': '0921',
      'expiry': '11/27',
      'is_primary': false,
    },
  ],
  'other_payment_methods': [
    {
      'id': 'cash_on_delivery',
      'title': 'При получении',
      'subtitle': 'Картой или наличными курьеру',
    },
  ],
  'payment_methods': [
    {'id': 'apple_pay', 'title': 'Apple Pay', 'subtitle': 'Face ID или Touch ID'},
    {'id': 'card_online', 'title': 'Картой онлайн', 'subtitle': 'Visa, Mastercard'},
  ],
};
