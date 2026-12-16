/// Raw `Map` mock data for the Profile screen.
///
/// Structured like a backend JSON payload so integrating the real API later
/// only requires replacing the return value in `ProfileRemoteDSImpl`.
const Map<String, dynamic> profileMockData = {
  'user_name': 'Айгерим',
  'loyalty': {
    'club_name': 'Elemento Club',
    'tier': 'Gold',
    'bonuses': 12450,
    'next_tier_remaining': 45000,
    'currency': '₸',
    'background_url':
        'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=900&q=80',
  },
  'orders': [
    {
      'id': 'order_1',
      'status_title': 'Заказ в пути',
      'status_subtitle': 'Приедет завтра',
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=300&q=80',
    },
    {
      'id': 'order_2',
      'status_title': 'Доставлен',
      'status_subtitle': 'Оцените покупку',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=300&q=80',
    },
  ],
  'stylist_online': true,
};
