/// Raw `Map` mock data for the Product Detail flow.
///
/// Mirrors the expected backend JSON payload so integrating real API endpoints
/// later only requires replacing the return value in `ProductRemoteDSImpl`.
const Map<String, dynamic> productDetailDefaultMock = {
  'id': 'product_7801',
  'collection': 'Новая коллекция',
  'sku': 'Арт. 7801',
  'title': 'Платье в ёлочку на молнии',
  'short_title': 'Платье в ёлочку',
  'price': 54900,
  'currency': '₸',
  'delivery_short': 'Доставка 1–3 дня',
  'images': [
    'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=80',
    'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=900&q=80',
    'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=900&q=80',
    'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=900&q=80',
    'https://images.unsplash.com/photo-1485968579580-b6d095142e6e?auto=format&fit=crop&w=900&q=80',
  ],
  'colors': [
    {'id': 'grey_melange', 'name': 'серый меланж', 'color': 0xFF8E8C8A},
    {'id': 'chocolate', 'name': 'шоколад', 'color': 0xFF4A382E},
  ],
  'sizes': [
    {'label': 'XS', 'in_stock': true},
    {'label': 'S', 'in_stock': true},
    {'label': 'M', 'in_stock': true},
    {'label': 'L', 'in_stock': true},
    {'label': 'XL', 'in_stock': false},
  ],
  'description':
      'Прямое платье из ткани в ёлочку: молния по центру, пояс на талии, длина до колена. Рукава контрастного графитового цвета.',
  'composition': '65% шерсть, 35% вискоза',
  'care': 'Деликатная химчистка',
  'model_info': 'Размер S · рост 176 см',
  'delivery_details':
      'Курьерская доставка по Алматы и Астане — 1–2 дня, по Казахстану — 2–3 дня. Бесплатная примерка при получении.',
  'return_details':
      'Вы можете вернуть или обменять изделие в течение 14 дней с момента получения при сохранении бирок и товарного вида.',
  'wear_with': [
    {
      'id': 'wear_1',
      'title': 'Жакет-платье с запахом',
      'price': 68900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=500&q=80',
    },
    {
      'id': 'wear_2',
      'title': 'Платье-футляр миди',
      'price': 62500,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=500&q=80',
    },
    {
      'id': 'wear_3',
      'title': 'Образ «Шоколад и шерсть»',
      'subtitle': '2 вещи',
      'image_url':
          'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=500&q=80',
    },
  ],
};
