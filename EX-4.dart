import 'dart:io';

enum DeliveryType {Delivery , PickUp}

class Product {
  final int _id;
  final String _name;
  final double _price;
  int _stockQuantity;

  Product ({required int id, required String name, required double price, required int stockQuantity }) 
    : _id = id,
      _name = name,
      _price = price,
      _stockQuantity = stockQuantity;
    
  // getter
  int get id => _id;
  String get name => _name;
  double get price => _price;
  int get stockQuantity => _stockQuantity;

  bool hasEnoughStock(int quantity) => _stockQuantity >= quantity;

  void reduceStock(int quantity) {
    if (hasEnoughStock(quantity)) {
      _stockQuantity -= quantity;
    } else {
      throw Exception('Not enough stock for $_name');
    }
  }
  @override
  String toString () {
    return 'ID: $id, Name: $name, Price: \$${price}, StockQuanity: $stockQuantity';
  }
}

class OrderItem{
  Product product;
  int quantity;

  OrderItem ({required this.product, required this.quantity});

  double getTotal() {
    return (quantity * product.price);
  }

  @override
  String toString () {
    return '${product.name}   $quantity';
  }
}

class Address {
  final String _street;
  final String _city;
  final String _zipCode;

  Address (this._city, this._street, this._zipCode);

  String get street => _street;
  String get city => _city;
  String get zipCode => _zipCode;

  @override
  String toString () {
    return 'Street: $street, City: $city, ZipCode: $zipCode';
  }
}

class Order {
  int id;
  List<OrderItem> orderItems = [];
  Address address;
  DeliveryType deliveryType;

  Order ({required this.id, required this.address, required this.deliveryType});

  void addOrder (OrderItem orderItem) {
    this.orderItems.add(orderItem);
  }

  double getTotalAmount () {
    double totalAmount = 0;
    for ( var orderItem in orderItems) {
      totalAmount += orderItem.getTotal();
    }
    if (deliveryType == DeliveryType.Delivery) totalAmount += 2.0;
    return totalAmount;
  }

  @override
  String toString() {
    String items = orderItems.map((i) => i.toString()).join('\n');
    return '''

---- Order Summary ----

$items
Delivery: ${deliveryType.name}
Address: ${address}

-----------------------
Total: \$${getTotalAmount().toStringAsFixed(2)}
      ''';
    }
}

void clearScreen() {
  try {
    // Clear screen using ANSI escape codes
    // This works on most Unix-like terminals and modern Windows terminals.
    print('\x1B[2J\x1B[3J\x1B[H');
  } catch (e) {
    // Fallback for environments where ANSI codes aren't supported
    // Printing a large number of newlines
    print('\n' * 50); 
  }
}

void main() {
  List<Product> products = [
    Product(id: 1, name: "Laptop", price: 1200.0, stockQuantity: 5),
    Product(id: 2, name: "Mouse", price: 25.0, stockQuantity: 20),
    Product(id: 3, name: "Keyboard", price: 45.0, stockQuantity: 10),
    Product(id: 4, name: "Monitor", price: 250.0, stockQuantity: 8),
    Product(id: 5, name: "Headset", price: 75.0, stockQuantity: 15)
  ];

  bool shopping = true;
  int orderId = 1;

  while (shopping) {
    clearScreen();
    print('\n\t\t\tWelcome to Our Shop\n');
    print('*** Available Products ***');
    for (var product in products) {
      print(product);
    }

    // Create a temporary order (address and type decided later)
    Address tempAddress = Address('N/A', 'N/A', 'N/A');
    var order = Order(id: orderId, address: tempAddress, deliveryType: DeliveryType.PickUp);

    bool addingProducts = true;
    Product? product;

    while (addingProducts) {
      stdout.write('\nEnter Product ID: ');
      int id = int.parse(stdin.readLineSync()!);

      try {
        product = products.firstWhere(
          (p) => p.id == id,
        );
      } catch (e) {
        print('Product with ID $id not found.');
        continue;
      }


      stdout.write('Enter Quantity: ');
      int qty = int.parse(stdin.readLineSync()!);

      if (!product.hasEnoughStock(qty)) {
        print('Not enough stock! Available: ${product.stockQuantity}');
        continue;
      }

      product.reduceStock(qty);
      order.addOrder(OrderItem(product: product, quantity: qty));

      String another = '';
      while (true) {
        stdout.write('Add another product? (Y/N): ');
        another = stdin.readLineSync()!.toUpperCase();
        if (another == 'Y' || another == 'N') {
          break; // valid input
        } else {
          print('Invalid input! Please enter Y or N.');
        }
      }
      if (another == 'N') addingProducts = false;
    }

    // After adding products → clear screen and ask for delivery
    clearScreen();
    print('Choose your delivery option:');

    DeliveryType deliveryType;
    while (true) {
      stdout.write('Delivery (D) or PickUp (P)? ');
      String choice = stdin.readLineSync()!.toUpperCase();

      if (choice == 'D') {
        deliveryType = DeliveryType.Delivery;
        break;
      } else if (choice == 'P') {
        deliveryType = DeliveryType.PickUp;
        break;
      } else {
        print('Invalid input! Please enter D or P.');
      }
    }

    Address address;
    if (deliveryType == DeliveryType.Delivery) {
      clearScreen();
      print('\nEnter your address details:');
      stdout.write('Street: ');
      String street = stdin.readLineSync()!;
      stdout.write('City: ');
      String city = stdin.readLineSync()!;
      stdout.write('Zip code: ');
      String zip = stdin.readLineSync()!;
      address = Address(street, city, zip);
    } else {
      address = Address('N/A', 'N/A', 'N/A');
    }

    // Update order info
    order.deliveryType = deliveryType;
    order.address = address;

    // Clear again before showing the summary
    clearScreen();
    print(order);

    while (true) {
      stdout.write('\nDo you want to shop again? (Y/N): ');
      String again = stdin.readLineSync()!.toUpperCase();

      if (again == 'Y') {
        shopping = true;
        break; 
      } else if (again == 'N') {
        shopping = false;
        print('Thank you for your order!');
        break; 
      } else {
        print('Invalid input! Please enter Y or N.');
      }
    }
    orderId++;
  }
}