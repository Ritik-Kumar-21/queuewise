/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:queuewise_server/src/generated/protocol.dart' as _i5zjrujq;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'user_role.dart' as _ir0y0iu6;

abstract class CampusUser
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusUser._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fullName,
    required this.campusId,
    _ir0y0iu6.UserRole? role,
    this.assignedDepartmentId,
    DateTime? createdAt,
  }) : role = role ?? _ir0y0iu6.UserRole.student,
       createdAt = createdAt ?? DateTime.now();

  factory CampusUser({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String campusId,
    _ir0y0iu6.UserRole? role,
    int? assignedDepartmentId,
    DateTime? createdAt,
  }) = _CampusUserImpl;

  factory CampusUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusUser(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i5zjrujq.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      campusId: jsonSerialization['campusId'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _ir0y0iu6.UserRole.fromJson((jsonSerialization['role'] as String)),
      assignedDepartmentId: jsonSerialization['assignedDepartmentId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CampusUserTable();

  static const db = CampusUserRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  String fullName;

  String campusId;

  _ir0y0iu6.UserRole role;

  int? assignedDepartmentId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusUser copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedCampusUser$authUser(),
    String? fullName,
    String? campusId,
    _ir0y0iu6.UserRole? role,
    int? assignedDepartmentId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'campusId': campusId,
      'role': role.toJson(),
      if (assignedDepartmentId != null)
        'assignedDepartmentId': assignedDepartmentId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'campusId': campusId,
      'role': role.toJson(),
      if (assignedDepartmentId != null)
        'assignedDepartmentId': assignedDepartmentId,
      'createdAt': createdAt.toJson(),
    };
  }

  static CampusUserInclude include({_iacs.AuthUserInclude? authUser}) {
    return CampusUserInclude._(authUser: authUser);
  }

  static CampusUserIncludeList includeList({
    _is.WhereExpressionBuilder<CampusUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusUserTable>? orderBy,
    _is.OrderByListBuilder<CampusUserTable>? orderByList,
    CampusUserInclude? include,
  }) {
    return CampusUserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusUser.t),
      orderByList: orderByList?.call(CampusUser.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCampusUser$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedCampusUser$authUser();
}

class _CampusUserImpl extends CampusUser {
  _CampusUserImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required String fullName,
    required String campusId,
    _ir0y0iu6.UserRole? role,
    int? assignedDepartmentId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         campusId: campusId,
         role: role,
         assignedDepartmentId: assignedDepartmentId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusUser]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusUser copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedCampusUser$authUser(),
    String? fullName,
    String? campusId,
    _ir0y0iu6.UserRole? role,
    Object? assignedDepartmentId = _Undefined,
    DateTime? createdAt,
  }) {
    return CampusUser(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      campusId: campusId ?? this.campusId,
      role: role ?? this.role,
      assignedDepartmentId: assignedDepartmentId is int?
          ? assignedDepartmentId
          : this.assignedDepartmentId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CampusUserUpdateTable extends _is.UpdateTable<CampusUserTable> {
  CampusUserUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> campusId(String value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<_ir0y0iu6.UserRole, _ir0y0iu6.UserRole> role(
    _ir0y0iu6.UserRole value,
  ) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<int, int> assignedDepartmentId(int? value) => _is.ColumnValue(
    table.assignedDepartmentId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CampusUserTable extends _is.Table<int?> {
  CampusUserTable({super.tableRelation}) : super(tableName: 'campus_user') {
    updateTable = CampusUserUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    campusId = _is.ColumnString(
      'campusId',
      this,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    assignedDepartmentId = _is.ColumnInt(
      'assignedDepartmentId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CampusUserUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnString fullName;

  late final _is.ColumnString campusId;

  late final _is.ColumnEnum<_ir0y0iu6.UserRole> role;

  late final _is.ColumnInt assignedDepartmentId;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: CampusUser.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    fullName,
    campusId,
    role,
    assignedDepartmentId,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class CampusUserInclude extends _is.IncludeObject {
  CampusUserInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => CampusUser.t;
}

class CampusUserIncludeList extends _is.IncludeList {
  CampusUserIncludeList._({
    _is.WhereExpressionBuilder<CampusUserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusUser.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusUser.t;
}

class CampusUserRepository {
  const CampusUserRepository._();

  final attachRow = const CampusUserAttachRowRepository._();

  /// Returns a list of [CampusUser]s matching the given query parameters.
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
  Future<List<CampusUser>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusUserTable>? orderBy,
    _is.OrderByListBuilder<CampusUserTable>? orderByList,
    _is.Transaction? transaction,
    CampusUserInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusUser>(
      where: where?.call(CampusUser.t),
      orderBy: orderBy?.call(CampusUser.t),
      orderByList: orderByList?.call(CampusUser.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusUser]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CampusUser.t`.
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
  _ida.Stream<List<CampusUser>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusUserTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusUserTable>? orderBy,
    _is.OrderByListBuilder<CampusUserTable>? orderByList,
    CampusUserInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusUser>(
      where: where?.call(CampusUser.t),
      orderBy: orderBy?.call(CampusUser.t),
      orderByList: orderByList?.call(CampusUser.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusUser] matching the given query parameters.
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
  Future<CampusUser?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusUserTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusUserTable>? orderBy,
    _is.OrderByListBuilder<CampusUserTable>? orderByList,
    _is.Transaction? transaction,
    CampusUserInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusUser>(
      where: where?.call(CampusUser.t),
      orderBy: orderBy?.call(CampusUser.t),
      orderByList: orderByList?.call(CampusUser.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusUser] by its [id] or null if no such row exists.
  Future<CampusUser?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    CampusUserInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusUser>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusUser]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusUser]s will have their `id` fields set.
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
  Future<List<CampusUser>> insert(
    _is.DatabaseSession session,
    List<CampusUser> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusUser>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusUser] and returns the inserted row.
  ///
  /// The returned [CampusUser] will have its `id` field set.
  Future<CampusUser> insertRow(
    _is.DatabaseSession session,
    CampusUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusUser>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusUser]s in the list and returns the resulting rows.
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
  /// The returned [CampusUser]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusUser>> upsert(
    _is.DatabaseSession session,
    List<CampusUser> rows, {
    required _is.ColumnSelections<CampusUserTable> conflictColumns,
    _is.ColumnSelections<CampusUserTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusUserTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusUser>(
      rows,
      conflictColumns: conflictColumns(CampusUser.t),
      updateColumns: updateColumns?.call(CampusUser.t),
      updateWhere: updateWhere?.call(CampusUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusUser] and returns the resulting row.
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
  /// The returned [CampusUser] will have its `id` field set.
  Future<CampusUser?> upsertRow(
    _is.DatabaseSession session,
    CampusUser row, {
    required _is.ColumnSelections<CampusUserTable> conflictColumns,
    _is.ColumnSelections<CampusUserTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusUserTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusUser>(
      row,
      conflictColumns: conflictColumns(CampusUser.t),
      updateColumns: updateColumns?.call(CampusUser.t),
      updateWhere: updateWhere?.call(CampusUser.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusUser]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusUser>> update(
    _is.DatabaseSession session,
    List<CampusUser> rows, {
    _is.ColumnSelections<CampusUserTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusUser>(
      rows,
      columns: columns?.call(CampusUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusUser]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusUser> updateRow(
    _is.DatabaseSession session,
    CampusUser row, {
    _is.ColumnSelections<CampusUserTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusUser>(
      row,
      columns: columns?.call(CampusUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusUser] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusUser?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusUserUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusUser>(
      id,
      columnValues: columnValues(CampusUser.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusUser]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusUser>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusUserUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CampusUserTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusUserTable>? orderBy,
    _is.OrderByListBuilder<CampusUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusUser>(
      columnValues: columnValues(CampusUser.t.updateTable),
      where: where(CampusUser.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusUser.t),
      orderByList: orderByList?.call(CampusUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusUser]s in the list and returns the deleted rows.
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
  Future<List<CampusUser>> delete(
    _is.DatabaseSession session,
    List<CampusUser> rows, {
    _is.OrderByBuilder<CampusUserTable>? orderBy,
    _is.OrderByListBuilder<CampusUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusUser>(
      rows,
      orderBy: orderBy?.call(CampusUser.t),
      orderByList: orderByList?.call(CampusUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusUser].
  Future<CampusUser> deleteRow(
    _is.DatabaseSession session,
    CampusUser row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusUser>(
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
  Future<List<CampusUser>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusUserTable> where,
    _is.OrderByBuilder<CampusUserTable>? orderBy,
    _is.OrderByListBuilder<CampusUserTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusUser>(
      where: where(CampusUser.t),
      orderBy: orderBy?.call(CampusUser.t),
      orderByList: orderByList?.call(CampusUser.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusUserTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusUser>(
      where: where?.call(CampusUser.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusUser] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusUserTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusUser>(
      where: where(CampusUser.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class CampusUserAttachRowRepository {
  const CampusUserAttachRowRepository._();

  /// Creates a relation between the given [CampusUser] and [AuthUser]
  /// by setting the [CampusUser]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    CampusUser campusUser,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (campusUser.id == null) {
      throw ArgumentError.notNull('campusUser.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $campusUser = campusUser.copyWith(authUserId: authUser.id);
    await session.db.updateRow<CampusUser>(
      $campusUser,
      columns: [CampusUser.t.authUserId],
      transaction: transaction,
    );
  }
}
