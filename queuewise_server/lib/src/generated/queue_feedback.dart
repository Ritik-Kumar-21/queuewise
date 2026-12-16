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

abstract class QueueFeedback
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QueueFeedback._({
    this.id,
    required this.ticketId,
    required this.departmentId,
    required this.studentAuthUserId,
    required this.rating,
    this.comment,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory QueueFeedback({
    int? id,
    required int ticketId,
    required int departmentId,
    required _is.UuidValue studentAuthUserId,
    required int rating,
    String? comment,
    DateTime? createdAt,
  }) = _QueueFeedbackImpl;

  factory QueueFeedback.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueFeedback(
      id: jsonSerialization['id'] as int?,
      ticketId: jsonSerialization['ticketId'] as int,
      departmentId: jsonSerialization['departmentId'] as int,
      studentAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['studentAuthUserId'],
      ),
      rating: jsonSerialization['rating'] as int,
      comment: jsonSerialization['comment'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = QueueFeedbackTable();

  static const db = QueueFeedbackRepository._();

  @override
  int? id;

  int ticketId;

  int departmentId;

  _is.UuidValue studentAuthUserId;

  int rating;

  String? comment;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QueueFeedback]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QueueFeedback copyWith({
    int? id,
    int? ticketId,
    int? departmentId,
    _is.UuidValue? studentAuthUserId,
    int? rating,
    String? comment,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueFeedback',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      'departmentId': departmentId,
      'studentAuthUserId': studentAuthUserId.toJson(),
      'rating': rating,
      if (comment != null) 'comment': comment,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueFeedback',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      'departmentId': departmentId,
      'studentAuthUserId': studentAuthUserId.toJson(),
      'rating': rating,
      if (comment != null) 'comment': comment,
      'createdAt': createdAt.toJson(),
    };
  }

  static QueueFeedbackInclude include() {
    return QueueFeedbackInclude._();
  }

  static QueueFeedbackIncludeList includeList({
    _is.WhereExpressionBuilder<QueueFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueFeedbackTable>? orderBy,
    _is.OrderByListBuilder<QueueFeedbackTable>? orderByList,
    QueueFeedbackInclude? include,
  }) {
    return QueueFeedbackIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QueueFeedback.t),
      orderByList: orderByList?.call(QueueFeedback.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueFeedbackImpl extends QueueFeedback {
  _QueueFeedbackImpl({
    int? id,
    required int ticketId,
    required int departmentId,
    required _is.UuidValue studentAuthUserId,
    required int rating,
    String? comment,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ticketId: ticketId,
         departmentId: departmentId,
         studentAuthUserId: studentAuthUserId,
         rating: rating,
         comment: comment,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [QueueFeedback]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QueueFeedback copyWith({
    Object? id = _Undefined,
    int? ticketId,
    int? departmentId,
    _is.UuidValue? studentAuthUserId,
    int? rating,
    Object? comment = _Undefined,
    DateTime? createdAt,
  }) {
    return QueueFeedback(
      id: id is int? ? id : this.id,
      ticketId: ticketId ?? this.ticketId,
      departmentId: departmentId ?? this.departmentId,
      studentAuthUserId: studentAuthUserId ?? this.studentAuthUserId,
      rating: rating ?? this.rating,
      comment: comment is String? ? comment : this.comment,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class QueueFeedbackUpdateTable extends _is.UpdateTable<QueueFeedbackTable> {
  QueueFeedbackUpdateTable(super.table);

  _is.ColumnValue<int, int> ticketId(int value) => _is.ColumnValue(
    table.ticketId,
    value,
  );

  _is.ColumnValue<int, int> departmentId(int value) => _is.ColumnValue(
    table.departmentId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> studentAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.studentAuthUserId,
    value,
  );

  _is.ColumnValue<int, int> rating(int value) => _is.ColumnValue(
    table.rating,
    value,
  );

  _is.ColumnValue<String, String> comment(String? value) => _is.ColumnValue(
    table.comment,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class QueueFeedbackTable extends _is.Table<int?> {
  QueueFeedbackTable({super.tableRelation})
    : super(tableName: 'queue_feedback') {
    updateTable = QueueFeedbackUpdateTable(this);
    ticketId = _is.ColumnInt(
      'ticketId',
      this,
    );
    departmentId = _is.ColumnInt(
      'departmentId',
      this,
    );
    studentAuthUserId = _is.ColumnUuid(
      'studentAuthUserId',
      this,
    );
    rating = _is.ColumnInt(
      'rating',
      this,
    );
    comment = _is.ColumnString(
      'comment',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final QueueFeedbackUpdateTable updateTable;

  late final _is.ColumnInt ticketId;

  late final _is.ColumnInt departmentId;

  late final _is.ColumnUuid studentAuthUserId;

  late final _is.ColumnInt rating;

  late final _is.ColumnString comment;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ticketId,
    departmentId,
    studentAuthUserId,
    rating,
    comment,
    createdAt,
  ];
}

class QueueFeedbackInclude extends _is.IncludeObject {
  QueueFeedbackInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QueueFeedback.t;
}

class QueueFeedbackIncludeList extends _is.IncludeList {
  QueueFeedbackIncludeList._({
    _is.WhereExpressionBuilder<QueueFeedbackTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QueueFeedback.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QueueFeedback.t;
}

class QueueFeedbackRepository {
  const QueueFeedbackRepository._();

  /// Returns a list of [QueueFeedback]s matching the given query parameters.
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
  Future<List<QueueFeedback>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueFeedbackTable>? orderBy,
    _is.OrderByListBuilder<QueueFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QueueFeedback>(
      where: where?.call(QueueFeedback.t),
      orderBy: orderBy?.call(QueueFeedback.t),
      orderByList: orderByList?.call(QueueFeedback.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QueueFeedback]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `QueueFeedback.t`.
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
  _ida.Stream<List<QueueFeedback>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueFeedbackTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueFeedbackTable>? orderBy,
    _is.OrderByListBuilder<QueueFeedbackTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QueueFeedback>(
      where: where?.call(QueueFeedback.t),
      orderBy: orderBy?.call(QueueFeedback.t),
      orderByList: orderByList?.call(QueueFeedback.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QueueFeedback] matching the given query parameters.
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
  Future<QueueFeedback?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueFeedbackTable>? where,
    int? offset,
    _is.OrderByBuilder<QueueFeedbackTable>? orderBy,
    _is.OrderByListBuilder<QueueFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QueueFeedback>(
      where: where?.call(QueueFeedback.t),
      orderBy: orderBy?.call(QueueFeedback.t),
      orderByList: orderByList?.call(QueueFeedback.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QueueFeedback] by its [id] or null if no such row exists.
  Future<QueueFeedback?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QueueFeedback>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QueueFeedback]s in the list and returns the inserted rows.
  ///
  /// The returned [QueueFeedback]s will have their `id` fields set.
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
  Future<List<QueueFeedback>> insert(
    _is.DatabaseSession session,
    List<QueueFeedback> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QueueFeedback>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QueueFeedback] and returns the inserted row.
  ///
  /// The returned [QueueFeedback] will have its `id` field set.
  Future<QueueFeedback> insertRow(
    _is.DatabaseSession session,
    QueueFeedback row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QueueFeedback>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QueueFeedback]s in the list and returns the resulting rows.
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
  /// The returned [QueueFeedback]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueFeedback>> upsert(
    _is.DatabaseSession session,
    List<QueueFeedback> rows, {
    required _is.ColumnSelections<QueueFeedbackTable> conflictColumns,
    _is.ColumnSelections<QueueFeedbackTable>? updateColumns,
    _is.WhereExpressionBuilder<QueueFeedbackTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QueueFeedback>(
      rows,
      conflictColumns: conflictColumns(QueueFeedback.t),
      updateColumns: updateColumns?.call(QueueFeedback.t),
      updateWhere: updateWhere?.call(QueueFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QueueFeedback] and returns the resulting row.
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
  /// The returned [QueueFeedback] will have its `id` field set.
  Future<QueueFeedback?> upsertRow(
    _is.DatabaseSession session,
    QueueFeedback row, {
    required _is.ColumnSelections<QueueFeedbackTable> conflictColumns,
    _is.ColumnSelections<QueueFeedbackTable>? updateColumns,
    _is.WhereExpressionBuilder<QueueFeedbackTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QueueFeedback>(
      row,
      conflictColumns: conflictColumns(QueueFeedback.t),
      updateColumns: updateColumns?.call(QueueFeedback.t),
      updateWhere: updateWhere?.call(QueueFeedback.t),
      transaction: transaction,
    );
  }

  /// Updates all [QueueFeedback]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueFeedback>> update(
    _is.DatabaseSession session,
    List<QueueFeedback> rows, {
    _is.ColumnSelections<QueueFeedbackTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QueueFeedback>(
      rows,
      columns: columns?.call(QueueFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QueueFeedback]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QueueFeedback> updateRow(
    _is.DatabaseSession session,
    QueueFeedback row, {
    _is.ColumnSelections<QueueFeedbackTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QueueFeedback>(
      row,
      columns: columns?.call(QueueFeedback.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QueueFeedback] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QueueFeedback?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QueueFeedbackUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QueueFeedback>(
      id,
      columnValues: columnValues(QueueFeedback.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QueueFeedback]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QueueFeedback>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QueueFeedbackUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QueueFeedbackTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QueueFeedbackTable>? orderBy,
    _is.OrderByListBuilder<QueueFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QueueFeedback>(
      columnValues: columnValues(QueueFeedback.t.updateTable),
      where: where(QueueFeedback.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QueueFeedback.t),
      orderByList: orderByList?.call(QueueFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QueueFeedback]s in the list and returns the deleted rows.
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
  Future<List<QueueFeedback>> delete(
    _is.DatabaseSession session,
    List<QueueFeedback> rows, {
    _is.OrderByBuilder<QueueFeedbackTable>? orderBy,
    _is.OrderByListBuilder<QueueFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QueueFeedback>(
      rows,
      orderBy: orderBy?.call(QueueFeedback.t),
      orderByList: orderByList?.call(QueueFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QueueFeedback].
  Future<QueueFeedback> deleteRow(
    _is.DatabaseSession session,
    QueueFeedback row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QueueFeedback>(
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
  Future<List<QueueFeedback>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QueueFeedbackTable> where,
    _is.OrderByBuilder<QueueFeedbackTable>? orderBy,
    _is.OrderByListBuilder<QueueFeedbackTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QueueFeedback>(
      where: where(QueueFeedback.t),
      orderBy: orderBy?.call(QueueFeedback.t),
      orderByList: orderByList?.call(QueueFeedback.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QueueFeedbackTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QueueFeedback>(
      where: where?.call(QueueFeedback.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QueueFeedback] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QueueFeedbackTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QueueFeedback>(
      where: where(QueueFeedback.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
