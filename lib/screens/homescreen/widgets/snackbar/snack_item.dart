class SnackItem {
  final String imagePath;
  final String title;
  final String subtitle;
  final String price;
  final int likes;

  const SnackItem({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.likes,
  });
}

const List<SnackItem> snackItems = [
  SnackItem(
    imagePath: 'assets/images/icons/cat_cupcake.png',
    title: "Mogli's Cup",
    subtitle: "Strawberry ice cream",
    price: "8.99",
    likes: 200,
  ),
  SnackItem(
    imagePath: 'assets/images/icons/Icecream.png',
    title: "Balu's Cup",
    subtitle: "Pistachio ice cream",
    price: "8.99",
    likes: 160,
  ),
  SnackItem(
    imagePath: 'assets/images/icons/cupcake_chick.png',
    title: "Chick Cup",
    subtitle: "Vanilla cupcake",
    price: "6.49",
    likes: 180,
  ),
  SnackItem(
    imagePath: 'assets/images/icons/icecream_stick.png',
    title: "Choco Stick",
    subtitle: "Dark chocolate",
    price: "5.99",
    likes: 120,
  ),
  SnackItem(
    imagePath: 'assets/images/icons/burger.png',
    title: "Angi’s Yummy Burger",
    subtitle: "Vegan Burger",
    price: "13.99",
    likes: 480,
  ),
];
