class GoldItem {
  final String name; // Gold item name, e.g., 'Gold 24K', 'Gold 22K'
  final double sellPrice; // Sell price of gold per unit, could be in MMK or another currency

  GoldItem({
    required this.name,
    required this.sellPrice,
  });
}
