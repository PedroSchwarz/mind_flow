import 'package:drift/drift.dart';
import 'package:mindflow/app/database/app_database.dart';

/// Every table's rows, by table name, as SQL stores them: text, numbers or
/// `null`, so they encode to JSON as they are.
typedef BackupTables = Map<String, List<Map<String, Object?>>>;

/// Reads the whole database out and writes it back, for backups. Rows are
/// copied as stored, so no column needs its own mapping and a new table only
/// needs adding to [_tables].
class BackupStore {
  BackupStore(this._db);

  final AppDatabase _db;

  /// The schema the rows are in, stored with them.
  int get schemaVersion => _db.schemaVersion;

  /// Parents before the rows that refer to them: the order they're written
  /// back in, and the reverse of the order they're deleted in. A test checks
  /// it's every table.
  List<TableInfo<Table, Object?>> get _tables => [
    _db.customTopics,
    _db.conversationEntries,
    _db.conversationMessages,
    _db.learningPaths,
    _db.pathSteps,
    _db.quizResults,
    _db.reviewCards,
    _db.reviewLogs,
  ];

  /// Emits after every write to a table the backup covers.
  Stream<void> watchChanges() => _db.watchTables(_tables).skip(1);

  /// One transaction, so a write in the middle doesn't split the snapshot.
  Future<BackupTables> exportAll() => _db.transaction(() async {
    final BackupTables tables = {};
    for (final TableInfo<Table, Object?> table in _tables) {
      final List<QueryRow> rows = await _db
          .customSelect('SELECT * FROM "${table.actualTableName}"')
          .get();
      tables[table.actualTableName] = [for (final row in rows) row.data];
    }
    return tables;
  });

  /// Replaces everything with [tables]. A table missing from them is left
  /// empty, and a column missing from a row takes its default, so a backup
  /// from before a column or table was added still restores.
  ///
  /// One transaction: if a row doesn't fit, nothing changes. Throws a
  /// [FormatException] for a row that isn't a row of its table.
  Future<void> replaceAll(BackupTables tables) => _db.transaction(() async {
    for (final TableInfo<Table, Object?> table in _tables.reversed) {
      await _db.delete(table).go();
    }
    for (final TableInfo<Table, Object?> table in _tables) {
      final String name = table.actualTableName;
      final Set<String> columns = {for (final c in table.$columns) c.name};
      for (final Map<String, Object?> row in tables[name] ?? const []) {
        final List<String> keys = row.keys.toList();
        if (keys.isEmpty || !columns.containsAll(keys)) {
          throw FormatException('Unknown columns in $name', keys.join(', '));
        }
        await _db.customInsert(
          'INSERT INTO "$name" (${keys.map((k) => '"$k"').join(', ')}) '
          'VALUES (${List.filled(keys.length, '?').join(', ')})',
          variables: [for (final k in keys) _variable(name, row[k])],
          updates: {table},
        );
      }
    }
  });

  static Variable<Object> _variable(String table, Object? value) {
    return switch (value) {
      null || String() || int() || double() => Variable<Object>(value),
      _ => throw FormatException('Not a column value in $table', value),
    };
  }
}
