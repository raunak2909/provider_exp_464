import 'package:flutter/widgets.dart';

class ListProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _mContacts = [];

  List<Map<String, dynamic>> getContactList() => _mContacts;

  void addContact({required String name, required String mobNo}) {
    _mContacts.add({
      "name": name,
      "mobNo": mobNo,
    });
    notifyListeners();
  }

  void updateContact({required String updName, required String updMobNo, required int index}) {
    _mContacts[index] = {
      "name": updName,
      "mobNo": updMobNo,
    };
    notifyListeners();
  }

  void deleteContact({required int index}) {
    _mContacts.removeAt(index);
    notifyListeners();
  }
}
