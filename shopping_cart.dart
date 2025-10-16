// Online Shopping Cart System in Dart

//  Standard Function to calculate total price with optional tax
double calculateTotal(List<double> prices, {double taxRate = 0.0}) {
  double subtotal = prices.fold(0.0, (sum, price) => sum + price);
  double taxAmount = subtotal * taxRate;
  return subtotal + taxAmount;
}

//  Recursive Function to calculate factorial discount percentage
int calculateFactorialDiscount(int n) {
  if (n <= 1) return 1;
  return n * calculateFactorialDiscount(n - 1);
}

//  Higher-Order Function to apply discount
List<double> applyDiscount(
    List<double> prices, double Function(double) discountFunction) {
  return prices.map((price) => discountFunction(price)).toList();
}

void main() {
  // Original cart prices
  List<double> cart = [5.0, 20.0, 50.0, 8.0, 30.0];

  print("🛍 Original cart: $cart");

  // Step 1: Filter out items below $10 (Anonymous Function)
  cart = cart.where((price) => price >= 10.0).toList();
  print("✅ After filtering (<\$10 removed): $cart");

  // Step 2: Apply discount (10%)
  double discountRate = 0.10;
  double discountFunction(double price) => price - (price * discountRate);

  List<double> discountedCart = applyDiscount(cart, discountFunction);
  print("💸 After 10% discount: $discountedCart");

  // Step 3: Calculate total with tax (5%)
  double totalWithTax = calculateTotal(discountedCart, taxRate: 0.05);
  print("🧾 Total after 5% tax: \$${totalWithTax.toStringAsFixed(2)}");

  //  Step 4: Factorial discount based on item count
  int itemCount = discountedCart.length;
  int factorialDiscount = calculateFactorialDiscount(itemCount);
  double specialDiscountRate = factorialDiscount / 100;

  double finalPrice = totalWithTax - (totalWithTax * specialDiscountRate);

  //  Step 5: Display final price
  print("🎯 Factorial discount: $factorialDiscount%");
  print("✅ Final price after all discounts: \$${finalPrice.toStringAsFixed(2)}");
}
