class Ingredient {
  final String name;
  double amount;
  final String unit;

  Ingredient({required this.name, required this.amount, required this.unit});

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      name: json["name"],
      amount: (json["amount"] as num).toDouble(),
      unit: json["unit"] ?? "",
    );
  }

  Ingredient copyWithAmount(double newAmount) =>
      Ingredient(name: name, amount: newAmount, unit: unit);
}
