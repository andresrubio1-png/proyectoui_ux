import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SqliteHandeler {
  Future<Database> getDb() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'database_sqlite.db');

    return await openDatabase(
      path,
      version: 3, // <- subimos versión para aplicar onUpgrade
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }
}

void _onCreate(Database db, int version) async {
  // ------------------ USUARIO ------------------
  await db.execute('''
    CREATE TABLE usuario(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nombre TEXT,
      apellido TEXT,
      telefono TEXT,
      correo TEXT,
      contrasena TEXT,
      fecha_nacimiento TEXT,
      sexo TEXT,
      oficio TEXT,
      direccion TEXT
    );
  ''');

  // ------------------ DOCTOR -------------------
  await db.execute('''
    CREATE TABLE doctor(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nombre TEXT,
      correo TEXT,
      contrasena TEXT
    );
  ''');

  // ------------------ HISTORIAL ----------------
  await db.execute('''
    CREATE TABLE historial(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      usuario_id INTEGER,
      FOREIGN KEY(usuario_id) REFERENCES usuario(id)
    );
  ''');

  // ------------------ CONSULTA -----------------
  await db.execute('''
    CREATE TABLE consulta(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      historial_id INTEGER,
      doctor_id INTEGER,
      motivo TEXT,
      exploracion TEXT,
      temperatura REAL,
      frecuencia_cardiaca INTEGER,
      frecuencia_respiratoria INTEGER,
      saturacion REAL,
      tension_sistolica INTEGER,
      tension_diastolica INTEGER,
      fecha TEXT,
      FOREIGN KEY(historial_id) REFERENCES historial(id),
      FOREIGN KEY(doctor_id) REFERENCES doctor(id)
    );
  ''');

  // ------------------ DIAGNOSTICO --------------
  await db.execute('''
    CREATE TABLE diagnostico(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      consulta_id INTEGER,
      descripcion TEXT,
      FOREIGN KEY(consulta_id) REFERENCES consulta(id)
    );
  ''');

  // ------------------ ENFERMEDAD ---------------
  await db.execute('''
    CREATE TABLE enfermedad(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      nombre TEXT
    );
  ''');

  // ------------------ ANTECEDENTE --------------
  await db.execute('''
    CREATE TABLE antecedente(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      usuario_id INTEGER,
      enfermedad_id INTEGER,
      nota TEXT,
      FOREIGN KEY(usuario_id) REFERENCES usuario(id),
      FOREIGN KEY(enfermedad_id) REFERENCES enfermedad(id)
    );
  ''');

  // ------------------ SINTOMAS -----------------
  await db.execute('''
    CREATE TABLE sintomas(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      usuario_id INTEGER,
      descripcion TEXT,
      intensidad TEXT,
      medicamentos TEXT,
      contacto_enfermos TEXT,
      empeoramiento TEXT,
      fecha TEXT,
      FOREIGN KEY(usuario_id) REFERENCES usuario(id)
    );
  ''');

  await db.execute('''
    CREATE TABLE medicamentos(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      usuario_id INTEGER,
      nombre TEXT,
      frecuencia TEXT,
      dosis TEXT,
      fecha_inicio TEXT,
      FOREIGN KEY(usuario_id) REFERENCES usuario(id)
    );
  ''');

  await db.execute('''
    CREATE TABLE foros(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      usuario_id INTEGER,
      tema TEXT,
      contenido TEXT,
      fecha TEXT,
      FOREIGN KEY(usuario_id) REFERENCES usuario(id)
    );
  ''');
}

Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {

  if (oldVersion < 2) {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS doctor(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT,
        correo TEXT,
        contrasena TEXT
      );
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS sintomas(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usuario_id INTEGER,
        descripcion TEXT,
        intensidad TEXT,
        medicamentos TEXT,
        contacto_enfermos TEXT,
        empeoramiento TEXT,
        fecha TEXT,
        FOREIGN KEY(usuario_id) REFERENCES usuario(id)
      );
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS medicamentos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usuario_id INTEGER,
        nombre TEXT,
        frecuencia TEXT,
        dosis TEXT,
        fecha_inicio TEXT,
        FOREIGN KEY(usuario_id) REFERENCES usuario(id)
      );
    ''');
  }

  if (oldVersion < 3) {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS foros(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usuario_id INTEGER,
        tema TEXT,
        contenido TEXT,
        fecha TEXT,
        FOREIGN KEY(usuario_id) REFERENCES usuario(id)
      );
    ''');
  }
}
