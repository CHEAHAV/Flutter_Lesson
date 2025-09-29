final List<Map<String, String>> menu = [
  {
    'name': 'Burger',
    'image': 'assets/images/burger.jpg',
    'price': '2.50',
    'des': 'This is a Burger for eating.',
  },
  {
    'name': 'Cake',
    'image': 'assets/images/cake.jpg',
    'price': '5.60',
    'des': 'This is a cake for eating.',
  },
  {
    'name': 'Coca',
    'image': 'assets/images/coca.jpg',
    'price': '1.50',
    'des': 'This is a cocacola for drinking.',
  },
  {
    'name': 'Coffee',
    'image': 'assets/images/coffee.jpg',
    'price': '1.75',
    'des': 'This is a coffee for drinking.',
  },
  {
    'name': 'Fanta',
    'image': 'assets/images/fanta.jpg',
    'price': '1.25',
    'des': 'This is a fanta for drinking.',
  },
  {
    'name': 'Pepsi',
    'image': 'assets/images/pepsi.jpg',
    'price': '1.75',
    'des': 'This is a pepsi for drinking.',
  },
  {
    'name': 'Pizza',
    'image': 'assets/images/pizza.jpg',
    'price': '3.20',
    'des': 'This is a pizza for eating.',
  },
  {
    'name': 'Sandwich',
    'image': 'assets/images/sandwich.jpg',
    'price': '2.60',
    'des': 'This is a sandwich for eating.',
  },
  {
    'name': 'Sting',
    'image': 'assets/images/sting.jpg',
    'price': '1.85',
    'des': 'This is a sting for drinking.',
  },
  {
    'name': 'Turkey',
    'image': 'assets/images/turkey.jpg',
    'price': '2.80',
    'des': 'This is a turkey for eating.',
  },
];

class MenuResponse {
  final String names;
  final String images;
  final String prices;
  final String dess;

  const MenuResponse({
    required this.names,
    required this.images,
    required this.prices,
    required this.dess,
  });
}
