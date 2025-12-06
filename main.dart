import 'dart:io';

class Mobile {
  int id = 1;
  String brand;
  String model;
  double price;

  Mobile (this.brand, this.model, this.price);
}
class Sale {
  int saleid = 1;
  Mobile mobile;
  int quantity;
  DateTime saleDate;

  Sale(this.mobile, this.quantity, this.saleDate);
}

List<Mobile> mobiles = [];
List<Sale> sales = [];

int mobilecounter = 1;
int salecounter = 1;

void main(){
  while (true){
    print("===MOBILE MARKET MANAGEMENT=== ");
    print("1. Add Mobile");
    print("2. View Mobiles");
    print("3. View Mobile");
    print("4. Update Mobile");
    print("5. Delete Mobile");
    print("6. Record Sale");
    print("7. View Sales");
    print("0. Exit");
    String choice = stdin.readLineSync()!;
    if(choice == '1'){
      addMobile();
    } else if (choice == '2'){
      viewMobiles();
    } else if (choice == '3'){
      viewMobile();
    } else if (choice == '4'){
      updateMobile();
    } else if (choice == '5'){
      deleteMobile();
    } else if (choice == '6'){
      recordSale();
    } else if (choice == '7'){
      viewSales();
    } else if (choice == '0'){
      print("Exiting...");
      break;
    } else {
      print("Invalid choice. Please try again.");
    }
  }
}
void addMobile() {
  print("Enter brand:");
  String brand = stdin.readLineSync()!;
  print("Enter model: ");
  String model = stdin.readLineSync()!;
  print("Enter price:");
  double price = double.parse(stdin.readLineSync()!);

  Mobile mobile = Mobile(brand, model, price);
  mobile.id = mobilecounter++;
  mobiles.add(mobile);
  print("Mobile added with ID: ${mobile.id}");
}
void viewMobiles() {
  if (mobiles.isEmpty) {
    print("No mobiles available.");
    return;
  }
  for (var mobile in mobiles) {
    print("ID: ${mobile.id}, Brand: ${mobile.brand}, Model: ${mobile.model}, Price: ${mobile.price}");
  }
}
void viewMobile() {
  print("Enter Mobile ID to view: 1");
  int id = int.parse(stdin.readLineSync()!);
  Mobile? mobile = mobiles.firstWhere((m) => m.id == id);
  if (mobile == null) {
    print("Mobile not found.");
    return;
  }
  print("ID: ${mobile.id}, Brand: ${mobile.brand}, Model: ${mobile.model}, Price: ${mobile.price}");
}
void updateMobile() {
  print("Enter Mobile ID to update: 1");
  int id = int.parse(stdin.readLineSync()!);
  Mobile? mobile = mobiles.firstWhere((m) => m.id == id);
  if (mobile == null) {
    print("Mobile not found.");
    return;
  }
  print("Enter new brand (current: ${mobile.brand}): Samsung");
  String brand = stdin.readLineSync()!;
  print("Enter new model (current: ${mobile.model}): Galaxy");
  String model = stdin.readLineSync()!;
  print("Enter new price (current: ${mobile.price}): 29999.0");
  double price = double.parse(stdin.readLineSync()!);

  mobile.brand = brand;
  mobile.model = model;
  mobile.price = price;
  print("Mobile updated.");
}
void deleteMobile() {
  print("Enter Mobile ID to delete: 1");
  int id = int.parse(stdin.readLineSync()!);
  mobiles.removeWhere((m) => m.id == id);
  print("Mobile deleted if it existed.");
}
void recordSale() {
  print("Enter Mobile ID to sell: 1");
  int id = int.parse(stdin.readLineSync()!);
  Mobile? mobile = mobiles.firstWhere((m) => m.id == id);
  if (mobile == null) {
    print("Mobile not found.");
    return;
  }
  print("Enter quantity sold: 2");
  int quantity = int.parse(stdin.readLineSync()!);
  DateTime saleDate = DateTime.now();

  Sale sale = Sale(mobile, quantity, saleDate);
  sale.saleid = salecounter++;
  sales.add(sale);
  print("Sale recorded with Sale ID: ${sale.saleid}");
}
void viewSales() {
  if (sales.isEmpty) {
    print("No sales recorded.");
    return;
  }
  for (var sale in sales) {
    print("Sale ID: ${sale.saleid}, Mobile ID: ${sale.mobile.id}, Quantity: ${sale.quantity}, Date: ${sale.saleDate}");
  }
}

