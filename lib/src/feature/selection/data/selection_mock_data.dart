/// Raw `Map` mock data for the Selection (AI Try-On Fitting Room) feature.
///
/// Mirrors the expected backend JSON shape so integrating real API endpoints
/// later only requires replacing the return value in `SelectionRemoteDSImpl`.
const Map<String, dynamic> selectionMockData = {
  'onboarding_image_url':
      'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=85',
  'recommended_size': 'S',
  'garments': [
    {
      'id': 'sel_garment_1',
      'product_id': 'product_women_1',
      'title': 'Платье в ёлочку на молнии',
      'price': 54900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=85',
      'sizes': [
        {'label': 'XS', 'in_stock': true},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': false},
      ],
    },
    {
      'id': 'sel_garment_2',
      'product_id': 'product_women_2',
      'title': 'Платье-футляр миди',
      'price': 62500,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1595777457583-95e059d581b8?auto=format&fit=crop&w=800&q=85',
      'sizes': [
        {'label': 'XS', 'in_stock': false},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': true},
      ],
    },
    {
      'id': 'sel_garment_3',
      'product_id': 'product_women_3',
      'title': 'Жакет-платье с запахом',
      'price': 68900,
      'currency': '₸',
      'image_url':
          'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?auto=format&fit=crop&w=800&q=85',
      'sizes': [
        {'label': 'XS', 'in_stock': true},
        {'label': 'S', 'in_stock': true},
        {'label': 'M', 'in_stock': true},
        {'label': 'L', 'in_stock': true},
        {'label': 'XL', 'in_stock': true},
      ],
    },
  ],
};
