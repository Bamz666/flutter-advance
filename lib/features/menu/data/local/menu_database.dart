import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'menu_database.g.dart';

@DataClassName('MenuRow')
class MenuTable extends Table {
  TextColumn get ownerUid => text()();
  TextColumn get id => text()();
  TextColumn get nama => text()();
  RealColumn get harga => real()();
  TextColumn get deskripsi => text().nullable()();
  TextColumn get kategori => text()();
  TextColumn get status => text()();
  IntColumn get terjual => integer().withDefault(const Constant(0))();
  IntColumn get dibuatPada => integer().nullable()();

  /// Waktu pembaruan terakhir menurut server (milidetik), sebagai penanda versi.
  IntColumn get diperbaruiPada => integer().nullable()();

  /// Lihat StatusSinkron. Dipakai pada Pertemuan 17.
  TextColumn get statusSinkron =>
      text().withDefault(const Constant('synced'))();

  /// Waktu perubahan lokal terakhir (milidetik). Dipakai pada Pertemuan 17.
  IntColumn get dimodifikasiLokal => integer().nullable()();

  @override
  Set<Column> get primaryKey => {ownerUid, id};
}

@DriftDatabase(tables: [MenuTable])
class MenuDatabase extends _$MenuDatabase {
  MenuDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'eatik'));

  @override
  int get schemaVersion => 1;
}
