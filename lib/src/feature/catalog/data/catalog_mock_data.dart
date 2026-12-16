/// Raw `Map` mock data for the Catalog screen.
///
/// Mirrors the expected backend JSON shape so integrating real API endpoints
/// later only requires replacing the return value in `CatalogRemoteDSImpl`.
const List<Map<String, dynamic>> catalogMockTabs = [
  {'id': 'women', 'label': 'Женщины'},
  {'id': 'men', 'label': 'Мужчины'},
  {'id': 'home', 'label': 'Дом'},
];

const Map<String, Map<String, dynamic>> catalogMockDataBySection = {
  'women': {
    'tabs': catalogMockTabs,
    'banner': {
      'season': 'Осень — Зима 2026',
      'title': 'Новая коллекция',
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=900&q=80',
    },
    'categories': [
      {'id': 'new', 'title': 'Новинки'},
      {'id': 'dresses', 'title': 'Платья'},
      {'id': 'jackets', 'title': 'Жакеты'},
      {'id': 'knitwear', 'title': 'Трикотаж'},
      {'id': 'coats', 'title': 'Пальто и тренчи'},
      {'id': 'shoes', 'title': 'Обувь'},
      {'id': 'accessories', 'title': 'Аксессуары'},
      {'id': 'sale', 'title': 'Sale', 'trailing_text': 'до −30%', 'is_accent': true},
    ],
  },
  'men': {
    'tabs': catalogMockTabs,
    'banner': {
      'season': 'Осень — Зима 2026',
      'title': 'Мужская коллекция',
      'image_url':
          'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=900&q=80',
    },
    'categories': [
      {'id': 'new', 'title': 'Новинки'},
      {'id': 'suits', 'title': 'Костюмы'},
      {'id': 'blazers', 'title': 'Пиджаки'},
      {'id': 'knitwear', 'title': 'Трикотаж'},
      {'id': 'outerwear', 'title': 'Пальто и куртки'},
      {'id': 'shoes', 'title': 'Обувь'},
      {'id': 'accessories', 'title': 'Аксессуары'},
      {'id': 'sale', 'title': 'Sale', 'trailing_text': 'до −30%', 'is_accent': true},
    ],
  },
  'home': {
    'tabs': catalogMockTabs,
    'banner': {
      'season': 'Коллекция для дома',
      'title': 'Уют и текстуры',
      'image_url':
          'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?auto=format&fit=crop&w=900&q=80',
    },
    'categories': [
      {'id': 'new', 'title': 'Новинки'},
      {'id': 'textile', 'title': 'Текстиль'},
      {'id': 'blankets', 'title': 'Пледы и подушки'},
      {'id': 'tableware', 'title': 'Посуда'},
      {'id': 'aroma', 'title': 'Свечи и ароматы'},
      {'id': 'decor', 'title': 'Декор'},
      {'id': 'sale', 'title': 'Sale', 'trailing_text': 'до −30%', 'is_accent': true},
    ],
  },
};

const Map<String, Map<String, dynamic>> catalogCategoryMockDataById = {
  'dresses': {
    'total_count': 48,
    'sub_filters': [
      {'id': 'all', 'label': 'Все'},
      {'id': 'midi', 'label': 'Миди'},
      {'id': 'sheath', 'label': 'Футляр'},
      {'id': 'wrap', 'label': 'С запахом'},
      {'id': 'knitwear', 'label': 'Трикотаж'},
    ],
    'editorial_banner': {
      'id': 'shoot_chocolate_wool',
      'eyebrow': 'Съёмка · 18 кадров',
      'title': 'Шоколад и шерсть',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=900&q=80',
    },
    'products': [
      {
        'id': 'cat_dress_1',
        'title': 'Платье в ёлочку на молнии',
        'price': 54900,
        'currency': '₸',
        'badge': 'Новинка',
        'sub_filter': 'midi',
        'is_favorite': false,
        'colors': [0xFF8E8E93, 0xFF4A3728],
        'image_url':
            'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=600&q=80',
      },
      {
        'id': 'cat_dress_2',
        'title': 'Платье-футляр миди',
        'price': 62500,
        'currency': '₸',
        'sub_filter': 'sheath',
        'is_favorite': false,
        'colors': [0xFF3E3E42, 0xFF1A1A1A],
        'image_url':
            'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=600&q=80',
      },
      {
        'id': 'cat_dress_3',
        'title': 'Платье с запахом из шерсти',
        'price': 68900,
        'currency': '₸',
        'sub_filter': 'wrap',
        'is_favorite': false,
        'colors': [0xFF5C4636, 0xFF1A1A1A],
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=600&q=80',
      },
      {
        'id': 'cat_dress_4',
        'title': 'Трикотажное платье макси',
        'price': 57000,
        'currency': '₸',
        'badge': 'Новинка',
        'sub_filter': 'knitwear',
        'is_favorite': false,
        'colors': [0xFFD6C7B2, 0xFF6E6259],
        'image_url':
            'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=600&q=80',
      },
    ],
  },
  'jackets': {
    'total_count': 24,
    'sub_filters': [
      {'id': 'all', 'label': 'Все'},
      {'id': 'single', 'label': 'Однобортные'},
      {'id': 'oversize', 'label': 'Оверсайз'},
      {'id': 'wool', 'label': 'Шерсть'},
    ],
    'editorial_banner': {
      'id': 'shoot_city_graphics',
      'eyebrow': 'Съёмка · 14 кадров',
      'title': 'Городская графика',
      'image_url':
          'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=900&q=80',
    },
    'products': [
      {
        'id': 'cat_jacket_1',
        'title': 'Жакет-кимоно из шерсти',
        'price': 68900,
        'currency': '₸',
        'badge': 'Новинка',
        'sub_filter': 'wool',
        'is_favorite': false,
        'colors': [0xFF5C4636, 0xFF1A1A1A],
        'image_url':
            'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=600&q=80',
      },
      {
        'id': 'cat_jacket_2',
        'title': 'Жакет приталенного кроя',
        'price': 74500,
        'currency': '₸',
        'sub_filter': 'single',
        'is_favorite': false,
        'colors': [0xFF2C2C2E, 0xFF8C857F],
        'image_url':
            'https://images.unsplash.com/photo-1485968579580-b6d095142e6e?auto=format&fit=crop&w=600&q=80',
      },
    ],
  },
};
