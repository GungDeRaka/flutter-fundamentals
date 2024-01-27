import 'package:bfaf_restaurant_app/data/models/retaurants_model.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static DatabaseHelper? _instance;
  static Database? _database;
 
  DatabaseHelper._internal() {
    _instance = this;
  }
 
  factory DatabaseHelper() => _instance ?? DatabaseHelper._internal();
 
  static const String _tblFavourites = 'favourites';

//To preparing database (init)
  Future<Database> _initializeDb() async {
    var path = await getDatabasesPath();
    var db = openDatabase(
      '$path/restaurantsapp.db',
      onCreate: (db, version) async {
        await db.execute('''CREATE TABLE $_tblFavourites (
             id TEXT PRIMARY KEY,
             name TEXT,
             description TEXT,
             pictureId TEXT,
             city TEXT,
             rating INTEGER
           )     
        ''');
      },
      version: 1,
    );
 
    return db;
  }
 
  Future<Database?> get database async {
    _database ??= await _initializeDb();
 
    return _database;
  }

//Untuk menympan data favourite
  Future<void> insertFavourite(RestaurantElement restaurant) async {
  final db = await database;
  await db!.insert(_tblFavourites, restaurant.toMap());
}

// To get favourites
Future<List<RestaurantElement>> getFavourites() async {
  final db = await database;
  List<Map<String, dynamic>> results = await db!.query(_tblFavourites);
 
  return results.map((res) => RestaurantElement.fromMap(res)).toList();
}

Future<Map> getFavouriteById(String id) async {
  final db = await database;
 
  List<Map<String, dynamic>> results = await db!.query(
    _tblFavourites,
    where: 'id = ?',
    whereArgs: [id],
  );
 
  if (results.isNotEmpty) {
    return results.first;
  } else {
    return {};
  }
}

// To remove from favourites
Future<void> removeFavourite(String id) async {
  final db = await database;
 
  await db!.delete(
    _tblFavourites,
    where: 'id = ?',
    whereArgs: [id],
  );
}
}