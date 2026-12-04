// Data class to keep the string and have an abbreviation function

class GroceryItem {
  GroceryItem({
    required this.name,
    this.quantity = 1,
    this.cost = 0.0,
  });

  int quantity;
  String name;

  // Cost of one unit of the grocery item.
  double cost;

  // Calculate the estimated total cost for this item.
  double get estimatedCost => cost * quantity;

  void increment() {
    quantity++;
  }

  void decrement() {
    quantity--;
  }
}

