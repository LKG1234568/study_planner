import "package:path/path.dart";
import "package:sqflite/sqflite.dart";

//logic: all database code lives in this file
Database? _database;

//open (or create) goals.db and creats 
Future<Database> initializeDatabase() async {
  if (_database != null) return _database!;
  final path = join(await getDatabasesPath(), 'goals.db');
  _database = await openDatabase(
    path,
    version: 1,
    onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE goals(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          subject TEXT,
          hours INTEGER,
          done INTEGER
        )
      ''');
    },
  );
  return _database!;
}
//save a goal and returns its new id
Future<int> insertGoal(Map<String, dynamic> goal) async {
  final db = await initializeDatabase();
  return await db.insert('goals', {
    'subject': goal['subject'],
    'hours': goal['hours'],
    'done': goal['done'] ? 1 : 0,
  });
}

//returns all the saved goals as a list of maps
Future<List<Map<String, dynamic>>> getGoals() async {
  final db = await initializeDatabase();
  final rows = await db.query('goals');
  return rows.map((row) {
    return {
      'id': row['id'],
      'subject': row['subject'],
      'hours': row['hours'],
      'done': row['done'] == 1,
    };
  }).toList();
}

//changes the done value of one goal
Future<void> updateGoal(int id, bool done) async {
  final db = await initializeDatabase();
  await db.update(
    'goals',
    {'done': done ? 1 : 0},
    where: 'id = ?',
    whereArgs: [id],
  );
}

//removes one goal
Future<void> deleteGoal(int id) async {
  final db = await initializeDatabase();
  await db.delete(
    'goals',
    where: 'id = ?',
    whereArgs: [id],
  );
}