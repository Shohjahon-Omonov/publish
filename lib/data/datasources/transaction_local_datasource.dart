// lib/data/datasources/transaction_local_datasource.dart
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import '../models/transaction_model.dart';

abstract class TransactionLocalDatasource {
  Future<List<TransactionModel>> getCachedTransactions();
  Future<void> cacheTransaction(TransactionModel transaction);
  Future<void> removeTransaction(String id);
}

@LazySingleton(as: TransactionLocalDatasource)
class TransactionLocalDatasourceImpl implements TransactionLocalDatasource {
  static const String boxName = 'transactions_box';

  Future<Box<TransactionModel>> get _box async =>
      await Hive.openBox<TransactionModel>(boxName);

  @override
  Future<List<TransactionModel>> getCachedTransactions() async {
    final box = await _box;
    return box.values.toList();
  }

  @override
  Future<void> cacheTransaction(TransactionModel transaction) async {
    final box = await _box;
    // id ni kalit (key) sifatida ishlatib saqlaymiz
    await box.put(transaction.id, transaction);
  }

  @override
  Future<void> removeTransaction(String id) async {
    final box = await _box;
    await box.delete(id);
  }
}