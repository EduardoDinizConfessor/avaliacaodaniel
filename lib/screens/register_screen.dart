import 'package:flutter/foundation.dart';
import '../models/destination.dart';


class CartItem {
final Destination dest;
int nights;
int people;
String paymentMethod;


CartItem({required this.dest, this.nights = 0, this.people = 0, this.paymentMethod = 'card'});


int get subtotal => (nights * dest.diaria) + (people * dest.perPerson);


double totalWithDiscount() {
double total = subtotal.toDouble();
if (paymentMethod == 'pix') total *= 0.9;
return total;
}
}


class CartProvider with ChangeNotifier {
final Map<String, CartItem> _items = {};


List<CartItem> get items => _items.values.toList();


void addDestination(Destination dest) {
if (!_items.containsKey(dest.id)) {
_items[dest.id] = CartItem(dest: dest);
notifyListeners();
}
}


void updateNights(String id, int nights) {
if (_items.containsKey(id)) {
_items[id]!.nights = nights;
notifyListeners();
}
}


void updatePeople(String id, int people) {
if (_items.containsKey(id)) {
_items[id]!.people = people;
notifyListeners();
}
}


void updatePayment(String id, String method) {
if (_items.containsKey(id)) {
_items[id]!.paymentMethod = method;
notifyListeners();
}
}


double get grandTotal {
double t = 0;
for (var item in items) t += item.totalWithDiscount();
return t;
}
}