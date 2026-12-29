/// Fallback configuration for Checkout delivery slots and payment options
/// until the backend provides dedicated endpoints for slots, saved cards,
/// and online payment methods.
const Map<String, dynamic> checkoutMockConfig = {
  'default_city': 'Алматы',
  'default_street': '',
  'pickup_address': 'Алматы, ТРЦ Esentai Mall, 2 этаж, бутик Sartoria',
  'saved_addresses': <Map<String, dynamic>>[],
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
  'default_user': <String, dynamic>{},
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
