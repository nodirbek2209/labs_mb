// lab4_solutions.dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

// -----------------------------
// 1 Classes
// -----------------------------

// Sample Task: Car (already shown in your lab; including again for completeness)
class Car {
  String make;
  String model;
  int year;

  Car(this.make, this.model, this.year);

  void displayInfo() {
    print('Car Information: $year $make $model');
  }
}

// Task 2: Book
class Book {
  String title;
  String author;
  int numberOfPages;

  Book(this.title, this.author, this.numberOfPages);

  @override
  String toString() =>
      'Book(title: $title, author: $author, pages: $numberOfPages)';
}

// Task 3: Student
class Student {
  String name;
  int age;
  List<double> grades;

  Student(this.name, this.age, this.grades);

  double calculateAverageGrade() {
    if (grades.isEmpty) return 0.0;
    final sum = grades.reduce((a, b) => a + b);
    return sum / grades.length;
  }

  @override
  String toString() => 'Student(name: $name, age: $age, grades: $grades)';
}

// Task 4: BankAccount
class BankAccount {
  String accountNumber;
  String accountHolderName;
  double balance;

  BankAccount(this.accountNumber, this.accountHolderName, [this.balance = 0]);

  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    balance += amount;
    print('Deposited \$${amount.toStringAsFixed(2)}. New balance: \$${balance.toStringAsFixed(2)}');
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print('Withdraw amount must be positive.');
      return;
    }
    if (amount > balance) {
      print('Insufficient funds. Withdrawal denied.');
      return;
    }
    balance -= amount;
    print('Withdrew \$${amount.toStringAsFixed(2)}. New balance: \$${balance.toStringAsFixed(2)}');
  }

  @override
  String toString() =>
      'BankAccount($accountNumber, $accountHolderName, balance: \$${balance.toStringAsFixed(2)})';
}

// Task 5: Rectangle with getters
class RectangleClass {
  double width;
  double height;

  RectangleClass(this.width, this.height);

  double get area => width * height;
  double get perimeter => 2 * (width + height);

  @override
  String toString() => 'Rectangle(width: $width, height: $height)';
}

// -----------------------------
// 2 Enums
// -----------------------------

// Sample Task: DaysOfWeek
enum DaysOfWeek { monday, tuesday, wednesday, thursday, friday, saturday, sunday }

void checkDay(DaysOfWeek day) {
  switch (day) {
    case DaysOfWeek.saturday:
    case DaysOfWeek.sunday:
      print('$day is on the weekend!');
      break;
    default:
      print('$day is a weekday.');
  }
}

// Task 2: OrderStatus
enum OrderStatus { pending, processing, shipped, delivered, cancelled }

// Task 3: TrafficLight
enum TrafficLight { red, yellow, green }

String trafficAction(TrafficLight light) {
  switch (light) {
    case TrafficLight.red:
      return 'Stop';
    case TrafficLight.yellow:
      return 'Caution';
    case TrafficLight.green:
      return 'Go';
  }
}

// Task 4: User Roles
enum UserRole { admin, editor, guest }

class User {
  String name;
  UserRole role;

  User(this.name, this.role);

  bool hasEditPermission() => role == UserRole.admin || role == UserRole.editor;

  @override
  String toString() => 'User($name, role: $role)';
}

// Task 5: Enums with properties (TrafficLight durations)
extension TrafficLightDuration on TrafficLight {
  int get durationInSeconds {
    switch (this) {
      case TrafficLight.red:
        return 30;
      case TrafficLight.yellow:
        return 5;
      case TrafficLight.green:
        return 45;
    }
  }
}

// -----------------------------
// 3 Inheritance
// -----------------------------

// Sample: Vehicle & Car
class Vehicle {
  String make;
  String model;

  Vehicle(this.make, this.model);

  void display() {
    print('Vehicle: $make $model');
  }
}

class CarVehicle extends Vehicle {
  int numberOfDoors;

  CarVehicle(String make, String model, this.numberOfDoors) : super(make, model);

  @override
  void display() {
    super.display();
    print('Doors: $numberOfDoors');
  }
}

// Task 2: Animal Sounds
class Animal {
  void makeSound() {
    print('Some animal sound');
  }
}

class Dog extends Animal {
  @override
  void makeSound() => print('Woof!');
}

class Cat extends Animal {
  @override
  void makeSound() => print('Meow!');
}

// Task 3: Shape hierarchy
class ShapeBase {
  String color;
  ShapeBase(this.color);
}

class CircleShape extends ShapeBase {
  double radius;
  CircleShape(String color, this.radius) : super(color);
}

class SquareShape extends ShapeBase {
  double sideLength;
  SquareShape(String color, this.sideLength) : super(color);
}

// Task 4: Employee and Manager
class Employee {
  String name;
  double baseSalary;

  Employee(this.name, this.baseSalary);

  double calculateSalary() => baseSalary;
}

class Manager extends Employee {
  double bonus;

  Manager(String name, double baseSalary, this.bonus) : super(name, baseSalary);

  @override
  double calculateSalary() => baseSalary + bonus;
}

// Task 5: Library Items
abstract class LibraryItem {
  String title;
  int id;

  LibraryItem(this.title, this.id);

  String getDetails();
}

class BookItem extends LibraryItem {
  String author;
  BookItem(String title, int id, this.author) : super(title, id);

  @override
  String getDetails() => 'Book: $title (ID: $id) by $author';
}

class DVDItem extends LibraryItem {
  String director;
  DVDItem(String title, int id, this.director) : super(title, id);

  @override
  String getDetails() => 'DVD: $title (ID: $id) directed by $director';
}

// -----------------------------
// 4 Mixins
// -----------------------------

// Sample: Swimmer
mixin Swimmer {
  void swim() => print('Moving through the water...');
}

class Human with Swimmer {
  String name;
  Human(this.name);
}

class Fish with Swimmer {
  String species;
  Fish(this.species);
}

// Task 2: Flyer mixin
mixin Flyer {
  void fly() => print('Taking off!');
}

class Bird with Flyer {
  String species;
  Bird(this.species);
}

class Plane with Flyer {
  String model;
  Plane(this.model);
}

// Task 3: Logger mixin
mixin Logger {
  void log(String message) => print('[LOG] $message');
}

class DataService with Logger {
  void fetchData() {
    print("Fetching data...");

    // simulate
    print('Data fetched.');
  }
}

// Task 4: Validator mixin
mixin Validator {
  bool isEmailValid(String email) {
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return regex.hasMatch(email);
  }

  bool isPasswordStrong(String password) {
    return password.length >= 8;
  }
}

class UserSignup with Validator {
  void signup(String email, String password) {
    print('Email valid: ${isEmailValid(email)}');
    print('Password strong: ${isPasswordStrong(password)}');
  }
}

// Task 5: Combining mixins
mixin Performer {
  void perform() => print('Performing on stage!');
}

mixin Musician {
  void playInstrument() => print('Playing an instrument!');
}

class Artist {
  String name;
  Artist(this.name);
}

class Dancer extends Artist with Performer {
  Dancer(String name) : super(name);
}

class Guitarist extends Artist with Performer, Musician {
  Guitarist(String name) : super(name);
}

// -----------------------------
// 5 Polymorphism
// -----------------------------

// Sample: Shape abstract
abstract class ShapePoly {
  double area();
}

class CirclePoly extends ShapePoly {
  double radius;
  CirclePoly(this.radius);

  @override
  double area() => pi * radius * radius;
}

class RectanglePoly extends ShapePoly {
  double width, height;
  RectanglePoly(this.width, this.height);

  @override
  double area() => width * height;
}

// Task 2: Weapon actions
abstract class Weapon {
  void action();
}

class Sword extends Weapon {
  @override
  void action() => print('Swinging!');
}

class Bow extends Weapon {
  @override
  void action() => print('Firing!');
}

// Task 3: Animal feeder
class AnimalPoly {
  void eat() => print('Animal is eating.');
}

class Lion extends AnimalPoly {
  @override
  void eat() => print('Eating meat.');
}

class Goat extends AnimalPoly {
  @override
  void eat() => print('Eating grass.');
}

void feed(AnimalPoly animal) => animal.eat();

// Task 4: Payment processing
abstract class PaymentMethod {
  void pay(double amount);
}

class CreditCard extends PaymentMethod {
  String cardNumber;
  CreditCard(this.cardNumber);

  @override
  void pay(double amount) => print('Paid \$${amount.toStringAsFixed(2)} with Credit Card $cardNumber');
}

class PayPal extends PaymentMethod {
  String account;
  PayPal(this.account);

  @override
  void pay(double amount) => print('Paid \$${amount.toStringAsFixed(2)} via PayPal account $account');
}

void processPayment(PaymentMethod method, double amount) => method.pay(amount);

// Task 5: Data Formatting System
abstract class DataFormatter {
  String format(Map<String, dynamic> data);
}

class JSONFormatter extends DataFormatter {
  @override
  String format(Map<String, dynamic> data) => jsonEncode(data);
}

class KeyValueFormatter extends DataFormatter {
  @override
  String format(Map<String, dynamic> data) {
    final buffer = StringBuffer();
    data.forEach((k, v) => buffer.writeln('$k: $v'));
    return buffer.toString();
  }
}

// -----------------------------
// 6 Async Programming
// -----------------------------

// Sample: fetch user data
Future<Map<String, dynamic>> fetchUserData() async {
  print('Fetching user data...');
  await Future.delayed(Duration(seconds: 2));
  print('Data fetched!');
  return {'id': 101, 'name': 'Alice'};
}

// Task 2: Future with .then()
Future<String> generateReport() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Report generated!';
}

// Task 3: Rewriting with async/await is simply using the above in async form

// Task 4: Chaining async calls
Future<int> fetchUserId() async {
  await Future.delayed(Duration(seconds: 1));
  return 123;
}

Future<String> fetchUserDetails(int userId) async {
  await Future.delayed(Duration(seconds: 1));
  return 'User#$userId: Bob';
}

// Task 5: Concurrent futures
Future<String> fetchConfiguration() async {
  await Future.delayed(Duration(seconds: 1));
  return 'config';
}

Future<String> loadResources() async {
  await Future.delayed(Duration(seconds: 2));
  return 'resources';
}

// -----------------------------
// 7 Exceptions
// -----------------------------

// Sample: Division with exception handling
void divide(int a, int b) {
  try {
    final result = a ~/ b;
    print('Result: $result');
  } on IntegerDivisionByZeroException {
    print('Error: Cannot divide by zero.');
  } catch (e) {
    print('An unexpected error occurred: $e');
  }
}

// Task 2: Index out of bounds
void printElementAt(List list, int index) {
  try {
    print('Element at $index: ${list[index]}');
  } on RangeError {
    print('Error: Invalid index.');
  } catch (e) {
    print('Unexpected error: $e');
  }
}

// Task 3: Catching FormatException
void parseAge(String input) {
  try {
    final age = int.parse(input);
    print('Parsed age: $age');
  } on FormatException {
    print('Error: Invalid number format for age.');
  } catch (e) {
    print('Unexpected error: $e');
  }
}

// Task 4: Custom exception
class InvalidInputException implements Exception {
  final String message;
  InvalidInputException(this.message);

  @override
  String toString() => 'InvalidInputException: $message';
}

void processText(String input) {
  if (input.trim().isEmpty) {
    throw InvalidInputException('Input cannot be empty.');
  }
  print('Processed: $input');
}

// Task 5: finally block
void simulateDatabaseRead(bool throwError) {
  try {
    print('Opening DB connection...');
    if (throwError) {
      throw Exception('DB read failed');
    }
    print('Reading data...');
  } catch (e) {
    print('Caught error: $e');
  } finally {
    print('Database connection closed.');
  }
}

// -----------------------------
// main: run demonstrations for all tasks
// -----------------------------
Future<void> main() async {
  print('--- Lab 4: Dart Console Programming Exercises — Solutions Demo ---\n');

  // 1 Classes
  print('1.1 Car sample:');
  Car('Toyota', 'Corolla', 2022).displayInfo();
  print('');

  print('1.2 Book:');
  var book = Book('Clean Code', 'Robert C. Martin', 464);
  print(book);
  print('');

  print('1.3 Student:');
  var student = Student('Alice', 20, [88.5, 92.0, 76.5]);
  print(student);
  print('Average grade: ${student.calculateAverageGrade().toStringAsFixed(2)}');
  print('');

  print('1.4 BankAccount:');
  var acc = BankAccount('ACC123', 'Alice', 100.0);
  print(acc);
  acc.deposit(50);
  acc.withdraw(30);
  acc.withdraw(500); // insufficient
  print('');

  print('1.5 Rectangle getters:');
  var rect = RectangleClass(5, 3);
  print(rect);
  print('Area: ${rect.area}, Perimeter: ${rect.perimeter}');
  print('\n');

  // 2 Enums
  print('2.1 DaysOfWeek:');
  checkDay(DaysOfWeek.monday);
  checkDay(DaysOfWeek.saturday);
  print('');

  print('2.2 OrderStatus:');
  OrderStatus status = OrderStatus.processing;
  print('OrderStatus: $status');
  print('');

  print('2.3 TrafficLight actions:');
  for (var light in TrafficLight.values) {
    print('$light -> ${trafficAction(light)} (${light.durationInSeconds}s)');
  }
  print('');

  print('2.4 UserRoles:');
  var u1 = User('AdminUser', UserRole.admin);
  var u2 = User('GuestUser', UserRole.guest);
  print('${u1.name} has edit permission: ${u1.hasEditPermission()}');
  print('${u2.name} has edit permission: ${u2.hasEditPermission()}');
  print('');

  // 3 Inheritance
  print('3.1 Vehicle hierarchy:');
  CarVehicle('Honda', 'Civic', 4).display();
  print('');

  print('3.2 Animal sounds:');
  Dog().makeSound();
  Cat().makeSound();
  print('');

  print('3.3 Shape hierarchy:');
  var circle = CircleShape('red', 2.5);
  var square = SquareShape('blue', 4.0);
  print('Circle: color=${circle.color}, radius=${circle.radius}');
  print('Square: color=${square.color}, side=${square.sideLength}');
  print('');

  print('3.4 Employee & Manager:');
  var emp = Employee('Bob', 2000);
  var mgr = Manager('Carol', 3000, 500);
  print('${emp.name} salary: ${emp.calculateSalary()}');
  print('${mgr.name} salary: ${mgr.calculateSalary()}');
  print('');

  print('3.5 Library items:');
  var libBook = BookItem('1984', 1, 'George Orwell');
  var libDvd = DVDItem('Inception', 2, 'Christopher Nolan');
  print(libBook.getDetails());
  print(libDvd.getDetails());
  print('');

  // 4 Mixins
  print('4.1 Swimmer:');
  Human('Alice').swim();
  Fish('Tuna').swim();
  print('');

  print('4.2 Flyer:');
  Bird('Sparrow').fly();
  Plane('Boeing 737').fly();
  print('');

  print('4.3 Logger mixin:');
  DataService().fetchData();
  print('');

  print('4.4 Validator mixin:');
  var signup = UserSignup();
  signup.signup('test@example.com', 'password123');
  print('');

  print('4.5 Combining mixins:');
  Dancer('Maria').perform();
  Guitarist('John').playInstrument();
  print('');

  // 5 Polymorphism
  print('5.1 Shape areas:');
  List<ShapePoly> shapes = [CirclePoly(5.0), RectanglePoly(4.0, 6.0)];
  for (var s in shapes) {
    print('A ${s.runtimeType} has area: ${s.area().toStringAsFixed(2)}');
  }
  print('');

  print('5.2 Weapons:');
  List<Weapon> weapons = [Sword(), Bow()];
  for (var w in weapons) w.action();
  print('');

  print('5.3 Animal feeder:');
  feed(Lion());
  feed(Goat());
  print('');

  print('5.4 Payment processing:');
  processPayment(CreditCard('1111-2222-3333-4444'), 49.99);
  processPayment(PayPal('user@example.com'), 19.99);
  print('');

  print('5.5 Data formatting:');
  var data = {'name': 'Alice', 'score': 95};
  List<DataFormatter> formatters = [JSONFormatter(), KeyValueFormatter()];
  for (var f in formatters) {
    print('Formatted by ${f.runtimeType}:\n${f.format(data)}');
  }
  print('');

  // 6 Async Programming
  print('6.1 Fetch user data (async/await):');
  final userData = await fetchUserData();
  print('User name: ${userData['name']}');
  print('');

  print('6.2 Future with .then():');
  generateReport().then((res) => print(res));
  // wait a bit so .then() prints before continuing (or await)
  await Future.delayed(Duration(milliseconds: 1100));
  print('');

  print('6.4 Chaining async calls:');
  final userId = await fetchUserId();
  final userDetails = await fetchUserDetails(userId);
  print(userDetails);
  print('');

  print('6.5 Concurrent futures with Future.wait:');
  final results = await Future.wait([fetchConfiguration(), loadResources()]);
  print('Both done: ${results.join(', ')} -> System Ready');
  print('');

  // 7 Exceptions
  print('7.1 Division by zero handling:');
  divide(10, 2);
  divide(10, 0);
  print('');

  print('7.2 Index out of bounds:');
  printElementAt([1, 2, 3], 1);
  printElementAt([1, 2, 3], 10);
  print('');

  print('7.3 FormatException handling:');
  parseAge('25');
  parseAge('abc');
  print('');

  print('7.4 Custom exception:');
  try {
    processText('Hello world');
    processText('   '); // will throw
  } on InvalidInputException catch (e) {
    print('Caught custom exception: $e');
  }
  print('');

  print('7.5 finally block:');
  simulateDatabaseRead(false);
  simulateDatabaseRead(true);
  print('');

  print('--- Demo finished ---');
}
