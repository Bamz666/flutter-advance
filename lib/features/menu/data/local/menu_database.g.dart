// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_database.dart';

// ignore_for_file: type=lint
class $MenuTableTable extends MenuTable
    with TableInfo<$MenuTableTable, MenuRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MenuTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ownerUidMeta = const VerificationMeta(
    'ownerUid',
  );
  @override
  late final GeneratedColumn<String> ownerUid = GeneratedColumn<String>(
    'owner_uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaMeta = const VerificationMeta('harga');
  @override
  late final GeneratedColumn<double> harga = GeneratedColumn<double>(
    'harga',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deskripsiMeta = const VerificationMeta(
    'deskripsi',
  );
  @override
  late final GeneratedColumn<String> deskripsi = GeneratedColumn<String>(
    'deskripsi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kategoriMeta = const VerificationMeta(
    'kategori',
  );
  @override
  late final GeneratedColumn<String> kategori = GeneratedColumn<String>(
    'kategori',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _terjualMeta = const VerificationMeta(
    'terjual',
  );
  @override
  late final GeneratedColumn<int> terjual = GeneratedColumn<int>(
    'terjual',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diperbaruiPadaMeta = const VerificationMeta(
    'diperbaruiPada',
  );
  @override
  late final GeneratedColumn<int> diperbaruiPada = GeneratedColumn<int>(
    'diperbarui_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusSinkronMeta = const VerificationMeta(
    'statusSinkron',
  );
  @override
  late final GeneratedColumn<String> statusSinkron = GeneratedColumn<String>(
    'status_sinkron',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('synced'),
  );
  static const VerificationMeta _dimodifikasiLokalMeta = const VerificationMeta(
    'dimodifikasiLokal',
  );
  @override
  late final GeneratedColumn<int> dimodifikasiLokal = GeneratedColumn<int>(
    'dimodifikasi_lokal',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ownerUid,
    id,
    nama,
    harga,
    deskripsi,
    kategori,
    status,
    terjual,
    dibuatPada,
    diperbaruiPada,
    statusSinkron,
    dimodifikasiLokal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'menu_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MenuRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_uid')) {
      context.handle(
        _ownerUidMeta,
        ownerUid.isAcceptableOrUnknown(data['owner_uid']!, _ownerUidMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerUidMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('harga')) {
      context.handle(
        _hargaMeta,
        harga.isAcceptableOrUnknown(data['harga']!, _hargaMeta),
      );
    } else if (isInserting) {
      context.missing(_hargaMeta);
    }
    if (data.containsKey('deskripsi')) {
      context.handle(
        _deskripsiMeta,
        deskripsi.isAcceptableOrUnknown(data['deskripsi']!, _deskripsiMeta),
      );
    }
    if (data.containsKey('kategori')) {
      context.handle(
        _kategoriMeta,
        kategori.isAcceptableOrUnknown(data['kategori']!, _kategoriMeta),
      );
    } else if (isInserting) {
      context.missing(_kategoriMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('terjual')) {
      context.handle(
        _terjualMeta,
        terjual.isAcceptableOrUnknown(data['terjual']!, _terjualMeta),
      );
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diperbarui_pada')) {
      context.handle(
        _diperbaruiPadaMeta,
        diperbaruiPada.isAcceptableOrUnknown(
          data['diperbarui_pada']!,
          _diperbaruiPadaMeta,
        ),
      );
    }
    if (data.containsKey('status_sinkron')) {
      context.handle(
        _statusSinkronMeta,
        statusSinkron.isAcceptableOrUnknown(
          data['status_sinkron']!,
          _statusSinkronMeta,
        ),
      );
    }
    if (data.containsKey('dimodifikasi_lokal')) {
      context.handle(
        _dimodifikasiLokalMeta,
        dimodifikasiLokal.isAcceptableOrUnknown(
          data['dimodifikasi_lokal']!,
          _dimodifikasiLokalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerUid, id};
  @override
  MenuRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MenuRow(
      ownerUid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_uid'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      harga: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}harga'],
      )!,
      deskripsi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deskripsi'],
      ),
      kategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      terjual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}terjual'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      ),
      diperbaruiPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diperbarui_pada'],
      ),
      statusSinkron: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status_sinkron'],
      )!,
      dimodifikasiLokal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dimodifikasi_lokal'],
      ),
    );
  }

  @override
  $MenuTableTable createAlias(String alias) {
    return $MenuTableTable(attachedDatabase, alias);
  }
}

class MenuRow extends DataClass implements Insertable<MenuRow> {
  final String ownerUid;
  final String id;
  final String nama;
  final double harga;
  final String? deskripsi;
  final String kategori;
  final String status;
  final int terjual;
  final int? dibuatPada;

  /// Waktu pembaruan terakhir menurut server (milidetik), sebagai penanda versi.
  final int? diperbaruiPada;

  /// Lihat StatusSinkron. Dipakai pada Pertemuan 17.
  final String statusSinkron;

  /// Waktu perubahan lokal terakhir (milidetik). Dipakai pada Pertemuan 17.
  final int? dimodifikasiLokal;
  const MenuRow({
    required this.ownerUid,
    required this.id,
    required this.nama,
    required this.harga,
    this.deskripsi,
    required this.kategori,
    required this.status,
    required this.terjual,
    this.dibuatPada,
    this.diperbaruiPada,
    required this.statusSinkron,
    this.dimodifikasiLokal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_uid'] = Variable<String>(ownerUid);
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    map['harga'] = Variable<double>(harga);
    if (!nullToAbsent || deskripsi != null) {
      map['deskripsi'] = Variable<String>(deskripsi);
    }
    map['kategori'] = Variable<String>(kategori);
    map['status'] = Variable<String>(status);
    map['terjual'] = Variable<int>(terjual);
    if (!nullToAbsent || dibuatPada != null) {
      map['dibuat_pada'] = Variable<int>(dibuatPada);
    }
    if (!nullToAbsent || diperbaruiPada != null) {
      map['diperbarui_pada'] = Variable<int>(diperbaruiPada);
    }
    map['status_sinkron'] = Variable<String>(statusSinkron);
    if (!nullToAbsent || dimodifikasiLokal != null) {
      map['dimodifikasi_lokal'] = Variable<int>(dimodifikasiLokal);
    }
    return map;
  }

  MenuTableCompanion toCompanion(bool nullToAbsent) {
    return MenuTableCompanion(
      ownerUid: Value(ownerUid),
      id: Value(id),
      nama: Value(nama),
      harga: Value(harga),
      deskripsi: deskripsi == null && nullToAbsent
          ? const Value.absent()
          : Value(deskripsi),
      kategori: Value(kategori),
      status: Value(status),
      terjual: Value(terjual),
      dibuatPada: dibuatPada == null && nullToAbsent
          ? const Value.absent()
          : Value(dibuatPada),
      diperbaruiPada: diperbaruiPada == null && nullToAbsent
          ? const Value.absent()
          : Value(diperbaruiPada),
      statusSinkron: Value(statusSinkron),
      dimodifikasiLokal: dimodifikasiLokal == null && nullToAbsent
          ? const Value.absent()
          : Value(dimodifikasiLokal),
    );
  }

  factory MenuRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MenuRow(
      ownerUid: serializer.fromJson<String>(json['ownerUid']),
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      harga: serializer.fromJson<double>(json['harga']),
      deskripsi: serializer.fromJson<String?>(json['deskripsi']),
      kategori: serializer.fromJson<String>(json['kategori']),
      status: serializer.fromJson<String>(json['status']),
      terjual: serializer.fromJson<int>(json['terjual']),
      dibuatPada: serializer.fromJson<int?>(json['dibuatPada']),
      diperbaruiPada: serializer.fromJson<int?>(json['diperbaruiPada']),
      statusSinkron: serializer.fromJson<String>(json['statusSinkron']),
      dimodifikasiLokal: serializer.fromJson<int?>(json['dimodifikasiLokal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ownerUid': serializer.toJson<String>(ownerUid),
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'harga': serializer.toJson<double>(harga),
      'deskripsi': serializer.toJson<String?>(deskripsi),
      'kategori': serializer.toJson<String>(kategori),
      'status': serializer.toJson<String>(status),
      'terjual': serializer.toJson<int>(terjual),
      'dibuatPada': serializer.toJson<int?>(dibuatPada),
      'diperbaruiPada': serializer.toJson<int?>(diperbaruiPada),
      'statusSinkron': serializer.toJson<String>(statusSinkron),
      'dimodifikasiLokal': serializer.toJson<int?>(dimodifikasiLokal),
    };
  }

  MenuRow copyWith({
    String? ownerUid,
    String? id,
    String? nama,
    double? harga,
    Value<String?> deskripsi = const Value.absent(),
    String? kategori,
    String? status,
    int? terjual,
    Value<int?> dibuatPada = const Value.absent(),
    Value<int?> diperbaruiPada = const Value.absent(),
    String? statusSinkron,
    Value<int?> dimodifikasiLokal = const Value.absent(),
  }) => MenuRow(
    ownerUid: ownerUid ?? this.ownerUid,
    id: id ?? this.id,
    nama: nama ?? this.nama,
    harga: harga ?? this.harga,
    deskripsi: deskripsi.present ? deskripsi.value : this.deskripsi,
    kategori: kategori ?? this.kategori,
    status: status ?? this.status,
    terjual: terjual ?? this.terjual,
    dibuatPada: dibuatPada.present ? dibuatPada.value : this.dibuatPada,
    diperbaruiPada: diperbaruiPada.present
        ? diperbaruiPada.value
        : this.diperbaruiPada,
    statusSinkron: statusSinkron ?? this.statusSinkron,
    dimodifikasiLokal: dimodifikasiLokal.present
        ? dimodifikasiLokal.value
        : this.dimodifikasiLokal,
  );
  MenuRow copyWithCompanion(MenuTableCompanion data) {
    return MenuRow(
      ownerUid: data.ownerUid.present ? data.ownerUid.value : this.ownerUid,
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      harga: data.harga.present ? data.harga.value : this.harga,
      deskripsi: data.deskripsi.present ? data.deskripsi.value : this.deskripsi,
      kategori: data.kategori.present ? data.kategori.value : this.kategori,
      status: data.status.present ? data.status.value : this.status,
      terjual: data.terjual.present ? data.terjual.value : this.terjual,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diperbaruiPada: data.diperbaruiPada.present
          ? data.diperbaruiPada.value
          : this.diperbaruiPada,
      statusSinkron: data.statusSinkron.present
          ? data.statusSinkron.value
          : this.statusSinkron,
      dimodifikasiLokal: data.dimodifikasiLokal.present
          ? data.dimodifikasiLokal.value
          : this.dimodifikasiLokal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MenuRow(')
          ..write('ownerUid: $ownerUid, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('harga: $harga, ')
          ..write('deskripsi: $deskripsi, ')
          ..write('kategori: $kategori, ')
          ..write('status: $status, ')
          ..write('terjual: $terjual, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diperbaruiPada: $diperbaruiPada, ')
          ..write('statusSinkron: $statusSinkron, ')
          ..write('dimodifikasiLokal: $dimodifikasiLokal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    ownerUid,
    id,
    nama,
    harga,
    deskripsi,
    kategori,
    status,
    terjual,
    dibuatPada,
    diperbaruiPada,
    statusSinkron,
    dimodifikasiLokal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MenuRow &&
          other.ownerUid == this.ownerUid &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.harga == this.harga &&
          other.deskripsi == this.deskripsi &&
          other.kategori == this.kategori &&
          other.status == this.status &&
          other.terjual == this.terjual &&
          other.dibuatPada == this.dibuatPada &&
          other.diperbaruiPada == this.diperbaruiPada &&
          other.statusSinkron == this.statusSinkron &&
          other.dimodifikasiLokal == this.dimodifikasiLokal);
}

class MenuTableCompanion extends UpdateCompanion<MenuRow> {
  final Value<String> ownerUid;
  final Value<String> id;
  final Value<String> nama;
  final Value<double> harga;
  final Value<String?> deskripsi;
  final Value<String> kategori;
  final Value<String> status;
  final Value<int> terjual;
  final Value<int?> dibuatPada;
  final Value<int?> diperbaruiPada;
  final Value<String> statusSinkron;
  final Value<int?> dimodifikasiLokal;
  final Value<int> rowid;
  const MenuTableCompanion({
    this.ownerUid = const Value.absent(),
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.harga = const Value.absent(),
    this.deskripsi = const Value.absent(),
    this.kategori = const Value.absent(),
    this.status = const Value.absent(),
    this.terjual = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diperbaruiPada = const Value.absent(),
    this.statusSinkron = const Value.absent(),
    this.dimodifikasiLokal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MenuTableCompanion.insert({
    required String ownerUid,
    required String id,
    required String nama,
    required double harga,
    this.deskripsi = const Value.absent(),
    required String kategori,
    required String status,
    this.terjual = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diperbaruiPada = const Value.absent(),
    this.statusSinkron = const Value.absent(),
    this.dimodifikasiLokal = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : ownerUid = Value(ownerUid),
       id = Value(id),
       nama = Value(nama),
       harga = Value(harga),
       kategori = Value(kategori),
       status = Value(status);
  static Insertable<MenuRow> custom({
    Expression<String>? ownerUid,
    Expression<String>? id,
    Expression<String>? nama,
    Expression<double>? harga,
    Expression<String>? deskripsi,
    Expression<String>? kategori,
    Expression<String>? status,
    Expression<int>? terjual,
    Expression<int>? dibuatPada,
    Expression<int>? diperbaruiPada,
    Expression<String>? statusSinkron,
    Expression<int>? dimodifikasiLokal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ownerUid != null) 'owner_uid': ownerUid,
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (harga != null) 'harga': harga,
      if (deskripsi != null) 'deskripsi': deskripsi,
      if (kategori != null) 'kategori': kategori,
      if (status != null) 'status': status,
      if (terjual != null) 'terjual': terjual,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diperbaruiPada != null) 'diperbarui_pada': diperbaruiPada,
      if (statusSinkron != null) 'status_sinkron': statusSinkron,
      if (dimodifikasiLokal != null) 'dimodifikasi_lokal': dimodifikasiLokal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MenuTableCompanion copyWith({
    Value<String>? ownerUid,
    Value<String>? id,
    Value<String>? nama,
    Value<double>? harga,
    Value<String?>? deskripsi,
    Value<String>? kategori,
    Value<String>? status,
    Value<int>? terjual,
    Value<int?>? dibuatPada,
    Value<int?>? diperbaruiPada,
    Value<String>? statusSinkron,
    Value<int?>? dimodifikasiLokal,
    Value<int>? rowid,
  }) {
    return MenuTableCompanion(
      ownerUid: ownerUid ?? this.ownerUid,
      id: id ?? this.id,
      nama: nama ?? this.nama,
      harga: harga ?? this.harga,
      deskripsi: deskripsi ?? this.deskripsi,
      kategori: kategori ?? this.kategori,
      status: status ?? this.status,
      terjual: terjual ?? this.terjual,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diperbaruiPada: diperbaruiPada ?? this.diperbaruiPada,
      statusSinkron: statusSinkron ?? this.statusSinkron,
      dimodifikasiLokal: dimodifikasiLokal ?? this.dimodifikasiLokal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerUid.present) {
      map['owner_uid'] = Variable<String>(ownerUid.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (harga.present) {
      map['harga'] = Variable<double>(harga.value);
    }
    if (deskripsi.present) {
      map['deskripsi'] = Variable<String>(deskripsi.value);
    }
    if (kategori.present) {
      map['kategori'] = Variable<String>(kategori.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (terjual.present) {
      map['terjual'] = Variable<int>(terjual.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diperbaruiPada.present) {
      map['diperbarui_pada'] = Variable<int>(diperbaruiPada.value);
    }
    if (statusSinkron.present) {
      map['status_sinkron'] = Variable<String>(statusSinkron.value);
    }
    if (dimodifikasiLokal.present) {
      map['dimodifikasi_lokal'] = Variable<int>(dimodifikasiLokal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MenuTableCompanion(')
          ..write('ownerUid: $ownerUid, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('harga: $harga, ')
          ..write('deskripsi: $deskripsi, ')
          ..write('kategori: $kategori, ')
          ..write('status: $status, ')
          ..write('terjual: $terjual, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diperbaruiPada: $diperbaruiPada, ')
          ..write('statusSinkron: $statusSinkron, ')
          ..write('dimodifikasiLokal: $dimodifikasiLokal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$MenuDatabase extends GeneratedDatabase {
  _$MenuDatabase(QueryExecutor e) : super(e);
  $MenuDatabaseManager get managers => $MenuDatabaseManager(this);
  late final $MenuTableTable menuTable = $MenuTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [menuTable];
}

typedef $$MenuTableTableCreateCompanionBuilder = MenuTableCompanion Function({
  required String ownerUid,
  required String id,
  required String nama,
  required double harga,
  Value<String?> deskripsi,
  required String kategori,
  required String status,
  Value<int> terjual,
  Value<int?> dibuatPada,
  Value<int?> diperbaruiPada,
  Value<String> statusSinkron,
  Value<int?> dimodifikasiLokal,
  Value<int> rowid,
});
typedef $$MenuTableTableUpdateCompanionBuilder = MenuTableCompanion Function({
  Value<String> ownerUid,
  Value<String> id,
  Value<String> nama,
  Value<double> harga,
  Value<String?> deskripsi,
  Value<String> kategori,
  Value<String> status,
  Value<int> terjual,
  Value<int?> dibuatPada,
  Value<int?> diperbaruiPada,
  Value<String> statusSinkron,
  Value<int?> dimodifikasiLokal,
  Value<int> rowid,
});

class $$MenuTableTableFilterComposer
    extends Composer<_$MenuDatabase, $MenuTableTable> {
  $$MenuTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get ownerUid => $composableBuilder(
    column: $table.ownerUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get harga => $composableBuilder(
    column: $table.harga,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deskripsi => $composableBuilder(
    column: $table.deskripsi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get terjual => $composableBuilder(
    column: $table.terjual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diperbaruiPada => $composableBuilder(
    column: $table.diperbaruiPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statusSinkron => $composableBuilder(
    column: $table.statusSinkron,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dimodifikasiLokal => $composableBuilder(
    column: $table.dimodifikasiLokal,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MenuTableTableOrderingComposer
    extends Composer<_$MenuDatabase, $MenuTableTable> {
  $$MenuTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get ownerUid => $composableBuilder(
    column: $table.ownerUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get harga => $composableBuilder(
    column: $table.harga,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deskripsi => $composableBuilder(
    column: $table.deskripsi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get terjual => $composableBuilder(
    column: $table.terjual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diperbaruiPada => $composableBuilder(
    column: $table.diperbaruiPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusSinkron => $composableBuilder(
    column: $table.statusSinkron,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dimodifikasiLokal => $composableBuilder(
    column: $table.dimodifikasiLokal,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MenuTableTableAnnotationComposer
    extends Composer<_$MenuDatabase, $MenuTableTable> {
  $$MenuTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get ownerUid =>
      $composableBuilder(column: $table.ownerUid, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<double> get harga =>
      $composableBuilder(column: $table.harga, builder: (column) => column);

  GeneratedColumn<String> get deskripsi =>
      $composableBuilder(column: $table.deskripsi, builder: (column) => column);

  GeneratedColumn<String> get kategori =>
      $composableBuilder(column: $table.kategori, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get terjual =>
      $composableBuilder(column: $table.terjual, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diperbaruiPada => $composableBuilder(
    column: $table.diperbaruiPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get statusSinkron => $composableBuilder(
    column: $table.statusSinkron,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dimodifikasiLokal => $composableBuilder(
    column: $table.dimodifikasiLokal,
    builder: (column) => column,
  );
}

class $$MenuTableTableTableManager
    extends
        RootTableManager<
          _$MenuDatabase,
          $MenuTableTable,
          MenuRow,
          $$MenuTableTableFilterComposer,
          $$MenuTableTableOrderingComposer,
          $$MenuTableTableAnnotationComposer,
          $$MenuTableTableCreateCompanionBuilder,
          $$MenuTableTableUpdateCompanionBuilder,
          (MenuRow, BaseReferences<_$MenuDatabase, $MenuTableTable, MenuRow>),
          MenuRow,
          PrefetchHooks Function()
        > {
  $$MenuTableTableTableManager(_$MenuDatabase db, $MenuTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MenuTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MenuTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MenuTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> ownerUid = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<double> harga = const Value.absent(),
                Value<String?> deskripsi = const Value.absent(),
                Value<String> kategori = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> terjual = const Value.absent(),
                Value<int?> dibuatPada = const Value.absent(),
                Value<int?> diperbaruiPada = const Value.absent(),
                Value<String> statusSinkron = const Value.absent(),
                Value<int?> dimodifikasiLokal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MenuTableCompanion(
                ownerUid: ownerUid,
                id: id,
                nama: nama,
                harga: harga,
                deskripsi: deskripsi,
                kategori: kategori,
                status: status,
                terjual: terjual,
                dibuatPada: dibuatPada,
                diperbaruiPada: diperbaruiPada,
                statusSinkron: statusSinkron,
                dimodifikasiLokal: dimodifikasiLokal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String ownerUid,
                required String id,
                required String nama,
                required double harga,
                Value<String?> deskripsi = const Value.absent(),
                required String kategori,
                required String status,
                Value<int> terjual = const Value.absent(),
                Value<int?> dibuatPada = const Value.absent(),
                Value<int?> diperbaruiPada = const Value.absent(),
                Value<String> statusSinkron = const Value.absent(),
                Value<int?> dimodifikasiLokal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MenuTableCompanion.insert(
                ownerUid: ownerUid,
                id: id,
                nama: nama,
                harga: harga,
                deskripsi: deskripsi,
                kategori: kategori,
                status: status,
                terjual: terjual,
                dibuatPada: dibuatPada,
                diperbaruiPada: diperbaruiPada,
                statusSinkron: statusSinkron,
                dimodifikasiLokal: dimodifikasiLokal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MenuTableTable, MenuRow>(table),
                  BaseReferences<_$MenuDatabase, $MenuTableTable, MenuRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MenuTableTableProcessedTableManager =
    ProcessedTableManager<
      _$MenuDatabase,
      $MenuTableTable,
      MenuRow,
      $$MenuTableTableFilterComposer,
      $$MenuTableTableOrderingComposer,
      $$MenuTableTableAnnotationComposer,
      $$MenuTableTableCreateCompanionBuilder,
      $$MenuTableTableUpdateCompanionBuilder,
      (MenuRow, BaseReferences<_$MenuDatabase, $MenuTableTable, MenuRow>),
      MenuRow,
      PrefetchHooks Function()
    >;

class $MenuDatabaseManager {
  final _$MenuDatabase _db;
  $MenuDatabaseManager(this._db);
  $$MenuTableTableTableManager get menuTable =>
      $$MenuTableTableTableManager(_db, _db.menuTable);
}
