import 'package:path/path.dart' as path1;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class ProjectData {
  final int id;
  final String projectName;
  final String projectImage;

  ProjectData(
      {required this.id,
      required this.projectName,
      required this.projectImage});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'projectName': projectName,
      'projectImage': projectImage,
    };
  }
}

class DetailsLine {
  final int id;
  final String detailsLineName;
  final String detailsLineImage;
  final String projectId;

  DetailsLine(
      {required this.id,
      required this.detailsLineName,
      required this.detailsLineImage,
      required this.projectId});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'detailsLineName': detailsLineName,
      'detailsLineImage': detailsLineImage,
      'projectId': projectId,
    };
  }
}

class TowerData {
  final int towerId;
  final int projectId;
  final int detailsLineId;
  final String towerName;

  TowerData({
    required this.towerId,
    required this.projectId,
    required this.detailsLineId,
    required this.towerName,
  });

  Map<String, dynamic> toMap() {
    return {
      'towerId': towerId,
      'projectId': projectId,
      'detailsLineId': detailsLineId,
      'towerName': towerName,
    };
  }
}

class FloorData {
  final int floorId;
  final int towerId;
  final int projectId;
  final int detailsLineId;
  final String floorName;

  FloorData({
    required this.floorId,
    required this.towerId,
    required this.projectId,
    required this.detailsLineId,
    required this.floorName,
  });

  Map<String, dynamic> toMap() {
    return {
      'floorId': floorId,
      'towerId': towerId,
      'projectId': projectId,
      'detailsLineId': detailsLineId,
      'floorName': floorName,
    };
  }
}

class FlatData {
  final int flatId;
  final String towerId;
  final String projectId;
  final String detailsLineId;
  final String flatName;

  FlatData({
    required this.flatId,
    required this.towerId,
    required this.projectId,
    required this.detailsLineId,
    required this.flatName,
  });

  Map<String, dynamic> toMap() {
    return {
      'flatId': flatId,
      'towerId': towerId,
      'projectId': projectId,
      'detailsLineId': detailsLineId,
      'flatName': flatName,
    };
  }
}

///flat activity
class FlatActivity {
  final int id;
  final String name;
  final String projectId;
  final String towerId;
  final String flatId;
  final String description;
  final String writeDate;
  final String detailsLineIds;

  FlatActivity({
    required this.id,
    required this.name,
    required this.projectId,
    required this.towerId,
    required this.flatId,
    required this.description,
    required this.writeDate,
    required this.detailsLineIds,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'projectId': projectId,
      'towerId': towerId,
      'flatId': flatId,
      'description': description,
      'writeDate': writeDate,
      'detailsLineIds': detailsLineIds,
    };
  }
}

///floor activity
class FloorActivity {
  final int id;
  final String name;
  final String projectId;
  final String towerId;
  final String floorId;
  final String description;
  final String writeDate;
  final String detailsLineIds;

  FloorActivity({
    required this.id,
    required this.name,
    required this.projectId,
    required this.towerId,
    required this.floorId,
    required this.description,
    required this.writeDate,
    required this.detailsLineIds,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'projectId': projectId,
      'towerId': towerId,
      'floorId': floorId,
      'description': description,
      'writeDate': writeDate,
      'detailsLineIds': detailsLineIds,
    };
  }
}

class FloorActivityType {
  final int id;
  final String name;
  final String activityId;
  final String projectId;
  final String towerId;
  final String floorId;
  final String writeDate;
  final String status;
  final String progress;
  final String overallRemarks;
  final String detailsLineIds;

  FloorActivityType({
    required this.id,
    required this.name,
    required this.activityId,
    required this.projectId,
    required this.towerId,
    required this.floorId,
    required this.writeDate,
    required this.status,
    required this.progress,
    required this.overallRemarks,
    required this.detailsLineIds,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'activityId': activityId,
      'projectId': projectId,
      'towerId': towerId,
      'floorId': floorId,
      'writeDate': writeDate,
      'status': status,
      'progress': progress,
      'overallRemarks': overallRemarks,
      'detailsLineIds': detailsLineIds,
    };
  }
}

/// Flat activity Type
class FlatActivityType {
  final int id;
  final String name;
  final String activityId;
  final String projectId;
  final String towerId;
  final String flatId;
  final String writeDate;
  final String status;
  final String progress;
  final String overallRemarks;
  final String detailsLineIds;

  FlatActivityType({
    required this.id,
    required this.name,
    required this.activityId,
    required this.projectId,
    required this.towerId,
    required this.flatId,
    required this.writeDate,
    required this.status,
    required this.progress,
    required this.overallRemarks,
    required this.detailsLineIds,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'activityId': activityId,
      'projectId': projectId,
      'towerId': towerId,
      'flatId': flatId,
      'writeDate': writeDate,
      'status': status,
      'progress': progress,
      'overallRemarks': overallRemarks,
      'detailsLineIds': detailsLineIds,
    };
  }
}

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;

  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    var documentsDirectory = await getApplicationDocumentsDirectory();
    var path = path1.join(documentsDirectory.path, 'ProjectData.db');
    return await openDatabase(path, version: 2, onCreate: _createDatabase);
  }

  void _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS ProjectData (
        id INTEGER PRIMARY KEY,
        projectName TEXT,
        projectImage TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS DetailsLine (
        id INTEGER PRIMARY KEY,
        detailsLineName TEXT,
        detailsLineImage TEXT,
        projectId TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS TowerData (
        towerId INTEGER PRIMARY KEY,
        projectId TEXT,
        detailsLineId TEXT,
        towerName TEXT
      )
    ''');
    await db.execute('''
     CREATE TABLE IF NOT EXISTS FloorData (
       floorId INTEGER PRIMARY KEY,
       towerId TEXT,
       projectId TEXT,
       detailsLineId TEXT,
       floorName TEXT
     )
    ''');
    await db.execute('''
     CREATE TABLE IF NOT EXISTS FlatData (
       flatId INTEGER PRIMARY KEY,
       towerId TEXT,
       projectId TEXT,
       detailsLineId TEXT,
       flatName TEXT
     )
    ''');
    await db.execute('''
     CREATE TABLE IF NOT EXISTS FlatActivity (
       id INTEGER PRIMARY KEY,
       name TEXT,
       projectId TEXT,
       towerId TEXT,
       flatId TEXT,
       description TEXT,
       writeDate TEXT,
       detailsLineIds TEXT
     )
    ''');
    await db.execute('''
     CREATE TABLE IF NOT EXISTS FloorActivity (
       id INTEGER PRIMARY KEY,
       name TEXT,
       projectId TEXT,
       towerId TEXT,
       floorId TEXT,
       description TEXT,
       writeDate TEXT,
       detailsLineIds TEXT
     )
    ''');
    await db.execute('''
     CREATE TABLE IF NOT EXISTS FloorActivityType (
       id INTEGER PRIMARY KEY,
       name TEXT,
       activityId TEXT,
       projectId TEXT,
       towerId TEXT,
       floorId TEXT,
       writeDate TEXT,
       status TEXT,
       progress TEXT,
       overallRemarks TEXT,
       detailsLineIds TEXT
     )
    ''');

    await db.execute('''
     CREATE TABLE IF NOT EXISTS FlatActivityType (
       id INTEGER PRIMARY KEY,
       name TEXT,
       activityId TEXT,
       projectId TEXT,
       towerId TEXT,
       flatId TEXT,
       writeDate TEXT,
       status TEXT,
       progress TEXT,
       overallRemarks TEXT,
       detailsLineIds TEXT
     )
    ''');
  }

  ///project data
  Future<int> insertProjectDetails(ProjectData data) async {
    Database db = await database;
    return await db.insert('ProjectData', data.toMap());
  }

  ///details Line data
  Future<int> insertDetailsLine(DetailsLine data) async {
    Database db = await database;
    return await db.insert('DetailsLine', data.toMap());
  }

  ///Tower Data
  Future<int> insertTowerdata(TowerData data) async {
    Database db = await database;
    return await db.insert('TowerData', data.toMap());
  }

  ///Floor Data
  Future<int> insertFloordata(FloorData data) async {
    Database db = await database;
    return await db.insert('FloorData', data.toMap());
  }

  ///Flat Data
  Future<int> insertFlatdata(FlatData data) async {
    Database db = await database;
    return await db.insert('FlatData', data.toMap());
  }

  ///FlatActivity Data
  Future<int> insertFlatActivity(FlatActivity data) async {
    Database db = await database;
    return await db.insert('FlatActivity', data.toMap());
  }

  ///FloorActivity Data
  Future<int> insertFloorActivity(FloorActivity data) async {
    Database db = await database;
    return await db.insert('FloorActivity', data.toMap());
  }

  ///FloorActivityType Data
  Future<int> insertFloorActivityType(FloorActivityType data) async {
    Database db = await database;
    return await db.insert('FloorActivityType', data.toMap());
  }

  ///FlatActivityType Data
  Future<int> insertFlatActivityType(FlatActivityType data) async {
    Database db = await database;
    return await db.insert('FlatActivityType', data.toMap());
  }

  Future<void> deleteAllData(String tableName) async {
    Database db = await database;
    await db.delete(tableName);
  }

  Future<Map<String, dynamic>?> getDataById(
      {required String tableName, required int id}) async {
    Database db = await database;
    List<Map<String, dynamic>> results =
        await db.query(tableName, where: 'id = ?', whereArgs: [id]);
    if (results.isNotEmpty) {
      return results.first;
    }
    return null;
  }

  Future<Map<String, dynamic>?> getSingleDataFromTable(
      {required String tableName,
      required String where,
      required int id}) async {
    Database db = await database;
    List<Map<String, dynamic>> results =
        await db.query(tableName, where: '$where = ?', whereArgs: [id]);
    if (results.isNotEmpty) {
      return results.first;
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> getDataFromTable(
      {required String tableName,
      required String where,
      required int id}) async {
    Database db = await database;
    List<Map<String, dynamic>> results =
        await db.query(tableName, where: '$where = ?', whereArgs: [id]);
    return results;
  }

  Future<List<Map<String, dynamic>>> fetchData(
      {required String projectName}) async {
    Database db = await database;
    return await db.query(projectName);
  }

  Future<int> updateData(Map<String, dynamic> data,
      {required String projectName}) async {
    Database db = await database;
    return await db
        .update(projectName, data, where: 'id = ?', whereArgs: [data['id']]);
  }

  Future<int> deleteData(int id, {required String projectName}) async {
    Database db = await database;
    return await db.delete(projectName, where: 'id = ?', whereArgs: [id]);
  }
}
