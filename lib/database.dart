import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AdvanceTodoDatabase {
  Future<Database> createDB() async {
    Database database = await openDatabase(
      join(await getDatabasesPath(), "AdvancedToDoDB.db"),
      version: 1,
      onCreate: (db, version) {
        db.execute('''
            CREATE TABLE AdvancedTodo(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            description TEXT,
            date TEXT
            )
          ''');
      },
    );
    return database;
  }

  ///GET DATA
  Future<List<Map>> getAdvancedTodoItems() async {
    Database localDb = await createDB();
    List<Map> advancedTodoList = await localDb.query("AdvancedTodo");
    return advancedTodoList;
  }

  ///INSERT DATA
  void insertAdvancedTodoItems(Map<String, dynamic> advancedTodoObj) async {
    Database localDb = await createDB();
    await localDb.insert(
      "AdvancedTodo",
      advancedTodoObj,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  ///INSERT DATA
  void updateAdvancedTodoItems(Map<String, dynamic> advancedTodoObj) async {
    Database localDb = await createDB();
    await localDb.update(
      "AdvancedTodo",
      advancedTodoObj,
      where: "id=?",
      whereArgs: [advancedTodoObj['id']],
    );
  }

  ///INSERT DATA
  void deleteAdvancedTodoItems(int id) async {
    Database localDb = await createDB();
    await localDb.delete("AdvancedTodo", where: "id=?", whereArgs: [id]);
  }
}
