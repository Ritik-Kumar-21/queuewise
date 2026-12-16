/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class QueueSettings
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QueueSettings._({
    this.id,
    required this.departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    this.announcementBanner,
    DateTime? updatedAt,
  }) : maxQueueSize = maxQueueSize ?? 100,
       allowNewTokens = allowNewTokens ?? true,
       qrVerificationRequired = qrVerificationRequired ?? false,
       updatedAt = updatedAt ?? DateTime.now();

  factory QueueSettings({
    int? id,
    required int departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    String? announcementBanner,
    DateTime? updatedAt,
  }) = _QueueSettingsImpl;

  factory QueueSettings.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueSettings(
      id: jsonSerialization['id'] as int?,
      departmentId: jsonSerialization['departmentId'] as int,
      maxQueueSize: jsonSerialization['maxQueueSize'] as int?,
      allowNewTokens: jsonSerialization['allowNewTokens'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['allowNewTokens']),
      qrVerificationRequired:
          jsonSerialization['qrVerificationRequired'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['qrVerificationRequired'],
            ),
      announcementBanner: jsonSerialization['announcementBanner'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = QueueSettingsTable();

  static const db = QueueSettingsRepository._();

  @override
  int? id;

  int departmentId;

  int maxQueueSize;

  bool allowNewTokens;

  bool qrVerificationRequired;

  String? announcementBanner;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QueueSettings]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QueueSettings copyWith({
    int? id,
    int? departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    String? announcementBanner,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueSettings',
      if (id != null) 'id': id,
      'departmentId': departmentId,
      'maxQueueSize': maxQueueSize,
      'allowNewTokens': allowNewTokens,
      'qrVerificationRequired': qrVerificationRequired,
      if (announcementBanner != null) 'announcementBanner': announcementBanner,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueSettings',
      if (id != null) 'id': id,
      'departmentId': departmentId,
      'maxQueueSize': maxQueueSize,
      'allowNewTokens': allowNewTokens,
      'qrVerificationRequired': qrVerificationRequired,
      if (announcementBanner != null) 'announcementBanner': announcementBanner,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static QueueSettingsInclude include() {
    return QueueSettingsInclude._();
  }

  static QueueSettingsIncludeList includeList({
    _is.WhereExpressionBuilder<QueueSettingsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueSettingsTable>? orderBy,
    _is.OrderByListBuilder<QueueSettingsTable>? orderByList,
    QueueSettingsInclude? include,
  }) {
    return QueueSettingsIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QueueSettings.t),
      orderByList: orderByList?.call(QueueSettings.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueSettingsImpl extends QueueSettings {
  _QueueSettingsImpl({
    int? id,
    required int departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    String? announcementBanner,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         departmentId: departmentId,
         maxQueueSize: maxQueueSize,
         allowNewTokens: allowNewTokens,
         qrVerificationRequired: qrVerificationRequired,
         announcementBanner: announcementBanner,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QueueSettings]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QueueSettings copyWith({
    Object? id = _Undefined,
    int? departmentId,
    int? maxQueueSize,
    bool? allowNewTokens,
    bool? qrVerificationRequired,
    Object? announcementBanner = _Undefined,
    DateTime? updatedAt,
  }) {
    return QueueSettings(
      id: id is int? ? id : this.id,
      departmentId: departmentId ?? this.departmentId,
      maxQueueSize: maxQueueSize ?? this.maxQueueSize,
      allowNewTokens: allowNewTokens ?? this.allowNewTokens,
      qrVerificationRequired:
          qrVerificationRequired ?? this.qrVerificationRequired,
      announcementBanner: announcementBanner is String?
          ? announcementBanner
          : this.announcementBanner,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class QueueSettingsUpdateTable extends _is.UpdateTable<QueueSettingsTable> {
  QueueSettingsUpdateTable(super.table);

  _is.ColumnValue<int, int> departmentId(int value) => _is.ColumnValue(
    table.departmentId,
    value,
  );

  _is.ColumnValue<int, int> maxQueueSize(int value) => _is.ColumnValue(
    table.maxQueueSize,
    value,
  );

  _is.ColumnValue<bool, bool> allowNewTokens(bool value) => _is.ColumnValue(
    table.allowNewTokens,
    value,
  );

  _is.ColumnValue<bool, bool> qrVerificationRequired(bool value) =>
      _is.ColumnValue(
        table.qrVerificationRequired,
        value,
      );

  _is.ColumnValue<String, String> announcementBanner(String? value) =>
      _is.ColumnValue(
        table.announcementBanner,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class QueueSettingsTable extends _is.Table<int?> {
  QueueSettingsTable({super.tableRelation})
    : super(tableName: 'queue_settings') {
    updateTable = QueueSettingsUpdateTable(this);
    departmentId = _is.ColumnInt(
      'departmentId',
      this,
    );
    maxQueueSize = _is.ColumnInt(
      'maxQueueSize',
      this,
      hasDefault: true,
    );
    allowNewTokens = _is.ColumnBool(
      'allowNewTokens',
      this,
      hasDefault: true,
    );
    qrVerificationRequired = _is.ColumnBool(
      'qrVerificationRequired',
      this,
      hasDefault: true,
    );
    announcementBanner = _is.ColumnString(
      'announcementBanner',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final QueueSettingsUpdateTable updateTable;

  late final _is.ColumnInt departmentId;

  late final _is.ColumnInt maxQueueSize;

  late final _is.ColumnBool allowNewTokens;

  late final _is.ColumnBool qrVerificationRequired;

  late final _is.ColumnString announcementBanner;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    departmentId,
    maxQueueSize,
    allowNewTokens,
    qrVerificationRequired,
    announcementBanner,
    updatedAt,
  ];
}

class QueueSettingsInclude extends _is.IncludeObject {
  QueueSettingsInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QueueSettings.t;
}

class QueueSettingsIncludeList extends _is.IncludeList {
  QueueSettingsIncludeList._({
    _is.WhereExpressionBuilder<QueueSettingsTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QueueSettings.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QueueSettings.t;
}

class QueueSettingsRepository {
  const QueueSettingsRepository._();

  /// Returns a list of [QueueSettings]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<QueueSettings>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueSettingsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueSettingsTable>? orderBy,
    _is.OrderByListBuilder<QueueSettingsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QueueSettings>(
      where: where?.call(QueueSettings.t),
      orderBy: orderBy?.call(QueueSettings.t),
      orderByList: orderByList?.call(QueueSettings.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QueueSettings]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `QueueSettings.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<QueueSettings>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueSettingsTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueSettingsTable>? orderBy,
    _is.OrderByListBuilder<QueueSettingsTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QueueSettings>(
      where: where?.call(QueueSettings.t),
      orderBy: orderBy?.call(QueueSettings.t),
      orderByList: orderByList?.call(QueueSettings.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QueueSettings] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<QueueSettings?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueSettingsTable>? where,
    int? offset,
    _is.OrderByBuilder<QueueSettingsTable>? orderBy,
    _is.OrderByListBuilder<QueueSettingsTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QueueSettings>(
      where: where?.call(QueueSettings.t),
      orderBy: orderBy?.call(QueueSettings.t),
      orderByList: orderByList?.call(QueueSettings.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QueueSettings] by its [id] or null if no such row exists.
  Future<QueueSettings?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QueueSettings>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QueueSettings]s in the list and returns the inserted rows.
  ///
  /// The returned [QueueSettings]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueSettings>> insert(
    _is.DatabaseSession session,
    List<QueueSettings> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QueueSettings>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QueueSettings] and returns the inserted row.
  ///
  /// The returned [QueueSettings] will have its `id` field set.
  Future<QueueSettings> insertRow(
    _is.DatabaseSession session,
    QueueSettings row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QueueSettings>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QueueSettings]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [QueueSettings]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueSettings>> upsert(
    _is.DatabaseSession session,
    List<QueueSettings> rows, {
    required _is.ColumnSelections<QueueSettingsTable> conflictColumns,
    _is.ColumnSelections<QueueSettingsTable>? updateColumns,
    _is.WhereExpressionBuilder<QueueSettingsTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QueueSettings>(
      rows,
      conflictColumns: conflictColumns(QueueSettings.t),
      updateColumns: updateColumns?.call(QueueSettings.t),
      updateWhere: updateWhere?.call(QueueSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QueueSettings] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [QueueSettings] will have its `id` field set.
  Future<QueueSettings?> upsertRow(
    _is.DatabaseSession session,
    QueueSettings row, {
    required _is.ColumnSelections<QueueSettingsTable> conflictColumns,
    _is.ColumnSelections<QueueSettingsTable>? updateColumns,
    _is.WhereExpressionBuilder<QueueSettingsTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QueueSettings>(
      row,
      conflictColumns: conflictColumns(QueueSettings.t),
      updateColumns: updateColumns?.call(QueueSettings.t),
      updateWhere: updateWhere?.call(QueueSettings.t),
      transaction: transaction,
    );
  }

  /// Updates all [QueueSettings]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueSettings>> update(
    _is.DatabaseSession session,
    List<QueueSettings> rows, {
    _is.ColumnSelections<QueueSettingsTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QueueSettings>(
      rows,
      columns: columns?.call(QueueSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QueueSettings]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QueueSettings> updateRow(
    _is.DatabaseSession session,
    QueueSettings row, {
    _is.ColumnSelections<QueueSettingsTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QueueSettings>(
      row,
      columns: columns?.call(QueueSettings.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QueueSettings] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QueueSettings?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QueueSettingsUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QueueSettings>(
      id,
      columnValues: columnValues(QueueSettings.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QueueSettings]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueSettings>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QueueSettingsUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QueueSettingsTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueSettingsTable>? orderBy,
    _is.OrderByListBuilder<QueueSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QueueSettings>(
      columnValues: columnValues(QueueSettings.t.updateTable),
      where: where(QueueSettings.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QueueSettings.t),
      orderByList: orderByList?.call(QueueSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QueueSettings]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueSettings>> delete(
    _is.DatabaseSession session,
    List<QueueSettings> rows, {
    _is.OrderByBuilder<QueueSettingsTable>? orderBy,
    _is.OrderByListBuilder<QueueSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QueueSettings>(
      rows,
      orderBy: orderBy?.call(QueueSettings.t),
      orderByList: orderByList?.call(QueueSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QueueSettings].
  Future<QueueSettings> deleteRow(
    _is.DatabaseSession session,
    QueueSettings row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QueueSettings>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueSettings>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QueueSettingsTable> where,
    _is.OrderByBuilder<QueueSettingsTable>? orderBy,
    _is.OrderByListBuilder<QueueSettingsTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QueueSettings>(
      where: where(QueueSettings.t),
      orderBy: orderBy?.call(QueueSettings.t),
      orderByList: orderByList?.call(QueueSettings.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueSettingsTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QueueSettings>(
      where: where?.call(QueueSettings.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QueueSettings] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QueueSettingsTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QueueSettings>(
      where: where(QueueSettings.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
