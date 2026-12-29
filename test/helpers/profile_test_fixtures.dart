/// Raw `Map` mock data for the Profile and Orders screens.
///
/// Structured like a backend JSON payload so integrating the real API later
/// only requires replacing the return value in `ProfileRemoteDSImpl`.
const Map<String, dynamic> profileMockData = {
  'user_name': 'Айгерим',
  'last_name': 'Нурланова',
  'phone': '+7 701 123 45 67',
  'email': 'aigerim@elemento78.kz',
  'birthday': '',
  'loyalty': {
    'club_name': 'Elemento Club',
    'tier': 'Gold',
    'next_tier': 'Platinum',
    'tier_progress': 0.64,
    'bonuses': 12450,
    'next_tier_remaining': 45000,
    'cashback_percent': 7,
    'period': 'год',
    'expiring_bonuses': 1200,
    'expiring_date': '1 июня',
    'currency': '₸',
    'background_url':
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=80',
    'tiers': [
      {'name': 'Silver', 'description': 'от 0 ₸ · 3 % бонусами', 'is_current': false},
      {
        'name': 'Gold',
        'description': 'от 250 000 ₸ · 7 % бонусами, личный стилист',
        'is_current': true,
      },
      {
        'name': 'Platinum',
        'description': 'от 600 000 ₸ · 10 % бонусами, закрытые показы',
        'is_current': false,
      },
    ],
    'transactions': [
      {'id': 'tx_1', 'title': 'Покупка, заказ № 78104', 'date': '12 мая', 'amount': 4823},
      {'id': 'tx_2', 'title': 'Списание при оплате', 'date': '10 мая', 'amount': -2000},
      {'id': 'tx_3', 'title': 'Подарок ко дню рождения', 'date': '1 мая', 'amount': 5000},
      {'id': 'tx_4', 'title': 'Возврат, заказ № 77890', 'date': '5 мая', 'amount': -1500},
    ],
  },
  'orders': [
    {
      'id': 'order_1',
      'order_number': '78412',
      'status': 'in_transit',
      'status_title': 'В пути',
      'status_subtitle': 'Приедет завтра, 10–14',
      'detail_title': 'Приедет завтра',
      'detail_subtitle': 'С 10 до 14, курьер позвонит заранее',
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=300&q=80',
      'total': 54900,
      'delivery_fee': 0,
      'currency': '₸',
      'delivery_method': 'courier',
      'address': 'Алматы, пр. Достык, 97, кв. 42',
      'recipient': 'Айгерим',
      'payment_card_last4': '4242',
      'timeline': [
        {'title': 'Оформлен', 'subtitle': '18 мая, 14:20', 'state': 'completed'},
        {'title': 'Собран', 'subtitle': '18 мая, 17:05', 'state': 'completed'},
        {'title': 'В пути', 'subtitle': 'Передан курьеру', 'state': 'current'},
        {'title': 'Доставлен', 'subtitle': 'Завтра, 10–14', 'state': 'upcoming'},
      ],
      'items': [
        {
          'id': 'item_1',
          'title': 'Платье-футляр миди',
          'size': 'S',
          'color': 'графит',
          'price': 54900,
          'currency': '₸',
          'image_url':
              'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=300&q=80',
        },
      ],
    },
    {
      'id': 'order_2',
      'order_number': '78425',
      'status': 'assembling',
      'status_title': 'Собираем',
      'status_subtitle': 'Передадим курьеру 19 мая',
      'detail_title': 'Собираем',
      'detail_subtitle': 'Передадим курьеру 19 мая, курьер позвонит заранее',
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=300&q=80',
      'total': 123800,
      'delivery_fee': 0,
      'currency': '₸',
      'delivery_method': 'courier',
      'address': 'Алматы, пр. Достык, 97, кв. 42',
      'recipient': 'Айгерим',
      'payment_card_last4': '4242',
      'timeline': [
        {'title': 'Оформлен', 'subtitle': '18 мая, 18:10', 'state': 'completed'},
        {'title': 'Собран', 'subtitle': 'Упаковываем заказ', 'state': 'current'},
        {'title': 'В пути', 'subtitle': '19 мая', 'state': 'upcoming'},
        {'title': 'Доставлен', 'subtitle': '20 мая', 'state': 'upcoming'},
      ],
      'items': [
        {
          'id': 'item_2',
          'title': 'Трикотажное платье миди',
          'size': 'S',
          'color': 'серый',
          'price': 54900,
          'currency': '₸',
          'image_url':
              'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=300&q=80',
        },
        {
          'id': 'item_3',
          'title': 'Жакет-платье с запахом',
          'size': 'M',
          'color': 'шоколад',
          'price': 68900,
          'currency': '₸',
          'image_url':
              'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=300&q=80',
        },
      ],
    },
    {
      'id': 'order_3',
      'order_number': '78104',
      'status': 'delivered',
      'status_title': 'Доставлен',
      'status_subtitle': '12 мая',
      'detail_title': 'Доставлен',
      'detail_subtitle': '12 мая, 15:40',
      'return_until': '26 мая',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=300&q=80',
      'total': 68900,
      'delivery_fee': 0,
      'currency': '₸',
      'delivery_method': 'courier',
      'address': 'Алматы, пр. Достык, 97, кв. 42',
      'recipient': 'Айгерим',
      'payment_card_last4': '4242',
      'items': [
        {
          'id': 'item_4',
          'title': 'Жакет-платье с запахом',
          'size': 'M',
          'color': 'шоколад',
          'price': 68900,
          'currency': '₸',
          'image_url':
              'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=300&q=80',
        },
      ],
    },
    {
      'id': 'order_4',
      'order_number': '77890',
      'status': 'cancelled',
      'status_title': 'Отменён',
      'status_subtitle': '5 мая · деньги вернули на карту',
      'detail_title': 'Отменён',
      'detail_subtitle': '5 мая · деньги вернули на карту',
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=300&q=80',
      'total': 84500,
      'delivery_fee': 0,
      'currency': '₸',
      'delivery_method': 'courier',
      'address': 'Алматы, пр. Достык, 97, кв. 42',
      'recipient': 'Айгерим',
      'payment_card_last4': '4242',
      'items': [
        {
          'id': 'item_5',
          'title': 'Пальто с поясом',
          'size': 'S',
          'color': 'серый',
          'price': 84500,
          'currency': '₸',
          'image_url':
              'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=300&q=80',
        },
      ],
    },
  ],
  'returns': [
    {
      'id': 'return_1',
      'order_number': '78104',
      'status': 'inspecting',
      'status_title': 'Проверяем вещь',
      'status_subtitle': 'Деньги вернём до 24 мая',
      'total': 68900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=300&q=80',
      'items': [
        {
          'id': 'item_4',
          'title': 'Жакет-платье с запахом',
          'size': 'M',
          'color': 'шоколад',
          'price': 68900,
          'currency': '₸',
          'image_url':
              'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=300&q=80',
        },
      ],
    },
    {
      'id': 'return_2',
      'order_number': '77890',
      'status': 'refunded',
      'status_title': 'Деньги вернули',
      'status_subtitle': '8 мая',
      'total': 84500,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=300&q=80',
      'items': [
        {
          'id': 'item_5',
          'title': 'Пальто с поясом',
          'size': 'S',
          'color': 'серый',
          'price': 84500,
          'currency': '₸',
          'image_url':
              'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=300&q=80',
        },
      ],
    },
  ],
  'stylist_online': true,
};
