import 'package:objectbox/objectbox.dart';

class ObjectBoxService{
  static late final _users;
  static late final _projects;
   late Store store;

  static late ObjectBoxService _instance;

  factory ObjectBoxService ()=> _instance;
  static ObjectBoxService get instance => _instance;

 Future<dynamic> create(){
   
 }

  static ObjectBoxService _internal() {}
}