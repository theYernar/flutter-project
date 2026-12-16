/// Raw `Map` mock data for the Favorite screen (items and saved AI looks).
///
/// Mirrors the expected backend JSON shape so integrating real API endpoints
/// later only requires replacing the return value in `FavoriteRemoteDSImpl`.
const Map<String, dynamic> favoriteMockData = {
  'items': [
    {
      'id': 'fav_item_1',
      'title': 'Платье в ёлочку на молнии',
      'color_name': 'Серый меланж',
      'sale_price': 49400,
      'price': 54900,
      'currency': '₸',
      'badge': 'Цена снизилась',
      'price_dropped': true,
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=600&q=80',
      'sizes': [
        {'label': 'XS', 'in_stock': true},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': false},
      ],
    },
    {
      'id': 'fav_item_2',
      'title': 'Платье-футляр миди',
      'color_name': 'Графит',
      'price': 62500,
      'currency': '₸',
      'price_dropped': false,
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=600&q=80',
      'sizes': [
        {'label': 'XS', 'in_stock': false},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': true},
      ],
    },
    {
      'id': 'fav_item_3',
      'title': 'Жакет-платье с запахом',
      'color_name': 'Шоколад',
      'price': 68900,
      'currency': '₸',
      'badge': 'Нет вашего размера',
      'price_dropped': false,
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=600&q=80',
      'sizes': [
        {'label': 'XS', 'in_stock': false},
        {'label': 'S', 'in_stock': false},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': true},
      ],
    },
    {
      'id': 'fav_item_4',
      'title': 'Платье в ёлочку на молнии',
      'color_name': 'Графит',
      'price': 54900,
      'currency': '₸',
      'price_dropped': false,
      'image_url':
          'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=600&q=80',
      'sizes': [
        {'label': 'XS', 'in_stock': true},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': false},
      ],
    },
  ],
  'looks': [
    {
      'id': 'fav_look_1',
      'title': 'Неделя в офисе',
      'subtitle': 'Платье + ботфорты',
      'price': 54900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=80',
    },
    {
      'id': 'fav_look_2',
      'title': 'Шоколад и шерсть',
      'subtitle': 'Жакет-платье',
      'price': 68900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=800&q=80',
    },
  ],
};
