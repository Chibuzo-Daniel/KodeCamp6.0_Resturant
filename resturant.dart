import 'dart:io';

// initialising   privates menu item class and accessing it using getters.
class MenuItem {
  final String _name;
  final double _price;
  final String _category;

  MenuItem(this._name, this._price, this._category);

  // Getters
  String get name => _name;
  double get price => _price;
  String get category => _category;

  // Display Method
  void displayItem() {
    print('Name: $_name | Category: $_category | Price: ₦$_price');
  }
}

// food class inheritingfrom the super class MenuItem.
class Food extends MenuItem {
  final String portionSize;

  Food(String name, double price, this.portionSize) 
      : super(name, price, 'Food');

  // Override displayItem
  @override
  void displayItem() {
    print('Name: $name | Category: $category | Price: ₦$price | Portion: $portionSize');
  }
}

// Subclass: Drink still inheriting from MenuItem.
class Drink extends MenuItem {
  final String size;
  final bool isCold;

  Drink(String name, double price, this.size, this.isCold) 
      : super(name, price, 'Drink');

  // Override displayItem
  @override
  void displayItem() {
    String temp = isCold ? 'Cold' : 'Hot';
    print('Name: $name | Category: $category | Price: ₦$price | Size: $size | Temp: $temp');
  }
}

// Class: Order
class Order {
  String _customerName;
  final List<MenuItem> _items = [];
  double _total = 0.0;

  Order(this._customerName);

  // Getters
  String get customerName => _customerName;
  List<MenuItem> get items => _items;
  double get total => _total;

  // Add Item Method
  void addItem(MenuItem item) {
    _items.add(item);
    _total += item.price;
    print('${item.name} added to order.');
  }

  // Remove Item Method
  void removeItem(String name) {
    bool found = false;
    // make the input lower case and remove spaces for beter comparism
    String searchName = name.trim().toLowerCase();
    // looping through the items bought to find the specific one to remove.
    for (int i = 0; i < _items.length; i++) {
      if (_items[i].name.toLowerCase() == searchName) {
        String removedItem = _items[i].name;
        _total -= _items[i].price;
        _items.removeAt(i);
        print('Removed $removedItem.');
        found = true;
        break;
      }
    }
    if (!found) {
      print('Item not found in the order list.');
    }
  }

  // Print Bill Method
  void printBill() {
    print('$_customerName');
    for (var item in _items) {
      item.displayItem();
    }
    print('The total cost is ₦$_total');
    // Clear items and reset total so that the next order can start afresh.
    _items.clear();
    _total = 0;
  }
}

void main() {
  // update the content of the menu.
  Food eggSauce = Food('Egg Sauce', 1500, 'large');
  Food yamPottage = Food('Yam Pottage', 2000, 'small');
  Food Beans = Food('Beans', 2000, 'medium');
  Drink coldFanta = Drink('Fanta', 400, 'small', true);
   Drink coldWater = Drink('Water', 300, 'large', true);
  Drink hotCoffee = Drink('Coffee', 350, 'medium', false);
 
// collect customer's name for each order.
  stdout.write('Enter Customer Name: ');
  String customerName = stdin.readLineSync() ?? 'Customer';
  Order currentOrder = Order(customerName);

  bool exit = false;

  while (!exit) {
    print('\n1. View Menu\n2. Add Item to Order\n3. Remove Item from Order\n4. Print Bill\n5. Exit');
    stdout.write('Choose a number: ');
    String? choice = stdin.readLineSync();

    // Using if/else to decide what happens when a choice is made out of the menu.
    if (choice == '1') {
      // call available menu contents.
      eggSauce.displayItem();
      yamPottage.displayItem();
      Beans.displayItem();
      coldFanta.displayItem();
      hotCoffee.displayItem();
      coldWater.displayItem();
    } 
    else if (choice == '2') {
      // add items too orderlist.
      print('1. Egg Sauce\n2. Yam Pottage\n3. Beans\n4. Fanta\n5. Coffee\n6. Water');
      stdout.write('Chose what you you want to add. ');
      String? itemChoice = stdin.readLineSync();
      
        // using if/else to decide what food or drink to add.
      if (itemChoice == '1') {
        currentOrder.addItem(eggSauce);
      } else if (itemChoice == '2') {
        currentOrder.addItem(yamPottage);
      } else if (itemChoice == '3') {
        currentOrder.addItem(Beans);
      } else if (itemChoice == '4') {
        currentOrder.addItem(coldFanta);
      } else if (itemChoice == '5') {
        currentOrder.addItem(hotCoffee);
      } else if (itemChoice == '6') {
        currentOrder.addItem(coldWater);
      } else {
        print('Invalid choice.');
      }
    } 
    else if (choice == '3') {
       // remove items from the orderlist.
      stdout.write('Enter item name to remove: ');
      String? nameToRemove = stdin.readLineSync();
      currentOrder.removeItem(nameToRemove ?? '');
    } 
    else if (choice == '4') {
        // print the bill for the order.
      currentOrder.printBill();
    } 
    else if (choice == '5') {
      // exit the program.  
      exit = true;
    } 
    else {
      print('Invalid option.');
    }
  }
}