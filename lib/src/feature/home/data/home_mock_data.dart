/// Raw `Map` mock data for the Home screen.
///
/// Mirrors the expected backend JSON shape so integrating real API endpoints
/// later only requires replacing the return value in `HomeRemoteDSImpl`.
const List<Map<String, dynamic>> homeMockCategories = [
  {'id': 'women', 'label': 'Женщины'},
  {'id': 'men', 'label': 'Мужчины'},
  {'id': 'home', 'label': 'Дом'},
  {'id': 'sale', 'label': 'Sale'},
];

const Map<String, Map<String, dynamic>> homeMockDataByCategory = {
  'women': {
    'categories': homeMockCategories,
    'hero': {
      'season': 'Осень — Зима 2026',
      'title': 'Новая коллекция',
      'image_url': 'assets/images/png/model-women.jpg',
      'tags': ['Платья', 'Жакеты', 'Трикотаж'],
      'slides': [
        {
          'type': 'collection',
          'season': 'Осень — Зима 2026',
          'title': 'Новая коллекция',
          'image_url': 'assets/images/png/model-women.jpg',
          'tags': ['Платья', 'Жакеты', 'Трикотаж'],
        },
        {
          'type': 'photoshoot',
          'id': 'shoot_women_2',
          'season': 'Фотосессия · Осень — Зима 2026',
          'title': 'Шоколад и шерсть',
          'image_url':
              'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=900&q=85',
          'cta': 'Смотреть съёмку',
        },
        {
          'type': 'video',
          'id': 'video_shoot_1',
          'season': 'За кадром съёмки · Студия',
          'title': 'Фильм коллекции',
          'image_url':
              'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=900&q=85',
          'cta': 'Смотреть фильм',
        },
        {
          'type': 'lookbook',
          'id': 'lookbook_week',
          'season': 'Лукбук · Осень — Зима 2026',
          'title': 'Три образа на неделю',
          'image_url':
              'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=85',
          'cta': 'Смотреть образы',
        },
      ],
    },
    'photoshoots': [
      {
        'id': 'shoot_women_1',
        'title': 'Городская графика',
        'subtitle': 'Осень — Зима 2026',
        'image_url':
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=700&q=80',
      },
      {
        'id': 'shoot_women_2',
        'title': 'Шоколад и шерсть',
        'subtitle': 'Студия',
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=700&q=80',
      },
      {
        'id': 'shoot_women_3',
        'title': 'Тихая роскошь',
        'subtitle': 'Капсула',
        'image_url':
            'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=700&q=80',
      },
    ],
    'new_arrivals': [
      {
        'id': 'product_women_1',
        'title': 'Платье в ёлочку на молнии',
        'price': 54900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_women_2',
        'title': 'Платье-футляр миди',
        'price': 62500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_women_3',
        'title': 'Жакет-кимоно из шерсти',
        'price': 68900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_women_4',
        'title': 'Кардиган из кашемира',
        'price': 49500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1485968579580-b6d095142e6e?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
  'men': {
    'categories': homeMockCategories,
    'hero': {
      'season': 'Осень — Зима 2026',
      'title': 'Мужская линия',
      'image_url': 'assets/images/png/model-women.jpg',
      'tags': ['Пальто', 'Костюмы', 'Трикотаж'],
    },
    'photoshoots': [
      {
        'id': 'shoot_men_1',
        'title': 'Архитектура кроя',
        'subtitle': 'Осень — Зима 2026',
        'image_url':
            'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=700&q=80',
      },
      {
        'id': 'shoot_men_2',
        'title': 'Кашемир и графит',
        'subtitle': 'Студия',
        'image_url':
            'https://images.unsplash.com/photo-1617137984095-74e4e5e3613f?auto=format&fit=crop&w=700&q=80',
      },
    ],
    'new_arrivals': [
      {
        'id': 'product_men_1',
        'title': 'Пальто двубортное шерстяное',
        'price': 98000,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_men_2',
        'title': 'Пиджак приталенного кроя',
        'price': 74500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1617137984095-74e4e5e3613f?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
  'home': {
    'categories': homeMockCategories,
    'hero': {
      'season': 'Коллекция для дома',
      'title': 'Уют и текстуры',
      'image_url': 'assets/images/png/model-women.jpg',
      'tags': ['Текстиль', 'Свечи', 'Посуда'],
    },
    'photoshoots': [
      {
        'id': 'shoot_home_1',
        'title': 'Тёплый минимализм',
        'subtitle': 'Интерьер',
        'image_url':
            'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?auto=format&fit=crop&w=700&q=80',
      },
      {
        'id': 'shoot_home_2',
        'title': 'Лён и керамика',
        'subtitle': 'Студия',
        'image_url':
            'https://images.unsplash.com/photo-1615873968403-89e068629265?auto=format&fit=crop&w=700&q=80',
      },
    ],
    'new_arrivals': [
      {
        'id': 'product_home_1',
        'title': 'Плед из мериносовой шерсти',
        'price': 38900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_home_2',
        'title': 'Набор льняных салфеток',
        'price': 16500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1615873968403-89e068629265?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
  'sale': {
    'categories': homeMockCategories,
    'hero': {
      'season': 'Сезонное предложение',
      'title': 'Архив и Sale',
      'image_url': 'assets/images/png/model-women.jpg',
      'tags': ['До -30%', 'Платья', 'Верхняя одежда'],
    },
    'photoshoots': [
      {
        'id': 'shoot_sale_1',
        'title': 'Избранные образы',
        'subtitle': 'Архив 2025',
        'image_url':
            'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=700&q=80',
      },
    ],
    'new_arrivals': [
      {
        'id': 'product_sale_1',
        'title': 'Платье миди с поясом',
        'price': 39900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_sale_2',
        'title': 'Жакет оверсайз',
        'price': 47900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
};

const List<Map<String, dynamic>> homeSearchMockCategories = [
  {'id': 'women', 'label': 'Женщины'},
  {'id': 'men', 'label': 'Мужчины'},
  {'id': 'home', 'label': 'Дом'},
];

const Map<String, Map<String, dynamic>> homeSearchMockDataByCategory = {
  'women': {
    'categories': homeSearchMockCategories,
    'recent_queries': ['платье миди', 'жакет шоколад', 'сапоги'],
    'recently_viewed': [
      {
        'id': 'product_women_1',
        'title': 'Платье в ёлочку на молнии',
        'price': 54900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_women_2',
        'title': 'Платье-футляр миди',
        'price': 62500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_women_3',
        'title': 'Жакет-платье из шерсти',
        'price': 68900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
  'men': {
    'categories': homeSearchMockCategories,
    'recent_queries': ['пальто шерсть', 'пиджак', 'кашемир'],
    'recently_viewed': [
      {
        'id': 'product_men_1',
        'title': 'Пальто двубортное шерстяное',
        'price': 98000,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_men_2',
        'title': 'Пиджак приталенного кроя',
        'price': 74500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1617137984095-74e4e5e3613f?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
  'home': {
    'categories': homeSearchMockCategories,
    'recent_queries': ['плед меринос', 'лён', 'свечи'],
    'recently_viewed': [
      {
        'id': 'product_home_1',
        'title': 'Плед из мериносовой шерсти',
        'price': 38900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_home_2',
        'title': 'Набор льняных салфеток',
        'price': 16500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1615873968403-89e068629265?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
};

const Map<String, dynamic> homeSaleMockData = {
  'filters': [
    {'id': 'all', 'label': 'Все'},
    {'id': 'discount_20', 'label': '−20%'},
    {'id': 'discount_30', 'label': '−30%'},
    {'id': 'last_sizes', 'label': 'Последние размеры'},
  ],
  'banner': {
    'badge': 'Только в приложении',
    'title': 'До −30% на осенние вещи',
    'image_url':
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=80',
  },
  'products': [
    {
      'id': 'sale_prod_1',
      'title': 'Платье в ёлочку на молнии',
      'sale_price': 38400,
      'original_price': 54900,
      'discount_percent': 30,
      'currency': '₸',
      'is_last_size': true,
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=500&q=80',
    },
    {
      'id': 'sale_prod_2',
      'title': 'Платье-футляр миди',
      'sale_price': 50000,
      'original_price': 62500,
      'discount_percent': 20,
      'currency': '₸',
      'is_last_size': false,
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
    },
    {
      'id': 'sale_prod_3',
      'title': 'Жакет-кимоно из шерсти',
      'sale_price': 55100,
      'original_price': 68900,
      'discount_percent': 20,
      'currency': '₸',
      'is_last_size': true,
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=500&q=80',
    },
    {
      'id': 'sale_prod_4',
      'title': 'Пальто приталенного кроя',
      'sale_price': 62300,
      'original_price': 89000,
      'discount_percent': 30,
      'currency': '₸',
      'is_last_size': true,
      'image_url':
          'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=500&q=80',
    },
  ],
};

const Map<String, Map<String, dynamic>> homePhotoshootMockDataById = {
  'shoot_women_2': {
    'id': 'shoot_women_2',
    'eyebrow': 'Фотосессия · Осень — Зима 2026',
    'title': 'Шоколад и шерсть',
    'meta': 'Студия · 18 кадров · 1 видео',
    'description':
        'Тёплый шоколадный цвет, плотная шерсть и чёткие плечи — съёмка о силуэте, который держит форму весь день.',
    'cover_image_url':
        'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=900&q=85',
    'video_id': 'video_shoot_1',
    'video_preview_url':
        'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=900&q=85',
    'video_duration': '0:08',
    'frames': [
      {
        'id': 'frame_1',
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=700&q=85',
        'caption': 'Жакет-платье с запахом',
      },
      {
        'id': 'frame_2',
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=700&q=85',
        'caption': 'Платье-футляр миди',
      },
      {
        'id': 'frame_3',
        'image_url':
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=700&q=85',
        'caption': 'Платье в ёлочку на молнии',
      },
      {
        'id': 'frame_4',
        'image_url':
            'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=700&q=85',
        'caption': 'Пальто из плотной шерсти',
      },
    ],
    'products': [
      {
        'id': 'product_women_3',
        'title': 'Жакет-платье с запахом',
        'price': 68900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_women_2',
        'title': 'Платье-футляр миди',
        'price': 62500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_women_1',
        'title': 'Платье в ёлочку на молнии',
        'price': 54900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
  'shoot_women_1': {
    'id': 'shoot_women_1',
    'eyebrow': 'Фотосессия · Осень — Зима 2026',
    'title': 'Городская графика',
    'meta': 'Локация · 14 кадров · 1 видео',
    'description':
        'Чёткие линии, графитовые оттенки и многослойность для динамичного ритма осеннего города.',
    'cover_image_url':
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=85',
    'video_id': 'video_shoot_1',
    'video_preview_url':
        'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=900&q=85',
    'video_duration': '0:08',
    'frames': [
      {
        'id': 'frame_g1',
        'image_url':
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=700&q=85',
        'caption': 'Платье в ёлочку на молнии',
      },
      {
        'id': 'frame_g2',
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=700&q=85',
        'caption': 'Платье-футляр миди',
      },
    ],
    'products': [
      {
        'id': 'product_women_1',
        'title': 'Платье в ёлочку на молнии',
        'price': 54900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=500&q=80',
      },
      {
        'id': 'product_women_2',
        'title': 'Платье-футляр миди',
        'price': 62500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
      },
    ],
  },
};

const Map<String, Map<String, dynamic>> homeVideoMockDataById = {
  'video_shoot_1': {
    'id': 'video_shoot_1',
    'title': 'За кадром съёмки',
    'caption': 'Фотосессия «Шоколад и шерсть» · студия',
    'duration_seconds': 8,
    'likes_count': 128,
    'is_liked': false,
    'poster_url':
        'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=900&q=85',
    'products': [
      {
        'id': 'product_women_2',
        'title': 'Платье-футляр миди',
        'price': 62500,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=400&q=80',
      },
      {
        'id': 'product_women_3',
        'title': 'Жакет-платье',
        'price': 68900,
        'currency': '₸',
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=400&q=80',
      },
    ],
  },
};

const Map<String, dynamic> homeLookbookMockData = {
  'tabs': [
    {'id': 'all', 'label': 'Все образы'},
    {'id': 'office', 'label': 'Офис'},
    {'id': 'evening', 'label': 'Вечер'},
  ],
  'title': 'Три образа на неделю',
  'subtitle':
      'Собрали готовые сочетания из новой коллекции — покупайте образ целиком или примерьте его с ИИ.',
  'looks': [
    {
      'id': 'look_1',
      'category': 'office',
      'title': 'Неделя в офисе',
      'items_summary': 'Платье в ёлочку + ботфорты',
      'price': 54900,
      'currency': '₸',
      'product_id': 'product_women_1',
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=85',
    },
    {
      'id': 'look_2',
      'category': 'evening',
      'title': 'Графитовый вечер',
      'items_summary': 'Платье-футляр миди + лодочки',
      'price': 62500,
      'currency': '₸',
      'product_id': 'product_women_2',
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=900&q=85',
    },
    {
      'id': 'look_3',
      'category': 'office',
      'title': 'Шоколад и шерсть',
      'items_summary': 'Жакет-платье с запахом · 100% шерсть',
      'price': 68900,
      'currency': '₸',
      'product_id': 'product_women_3',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=900&q=85',
    },
  ],
};
