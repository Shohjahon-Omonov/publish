import 'package:injectable/injectable.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_local_datasource.dart';
import '../models/transaction_model.dart';

@LazySingleton(as: TransactionRepository)
class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDatasource _localDatasource;

  TransactionRepositoryImpl(this._localDatasource);

  @override
  Future<List<TransactionEntity>> getTransactions() async {
    try {
      final models = await _localDatasource.getCachedTransactions();
      return models; // TransactionModel TransactionEntity dan meros olgani uchun to'g'ridan-to'g'ri qaytarish mumkin
    } catch (e) {
      throw Exception('Tranzaksiyalarni olishda xatolik: $e');
    }
  }

  @override
  Future<void> addTransaction(TransactionEntity transaction) async {
    try {
      final model = TransactionModel.fromEntity(transaction);
      await _localDatasource.cacheTransaction(model);
    } catch (e) {
      throw Exception('Tranzaksiya qo‘shishda xatolik: $e');
    }
  }

  @override
  Future<void> deleteTransaction(String id) async {
    try {
      await _localDatasource.removeTransaction(id);
    } catch (e) {
      throw Exception('Tranzaksiyani o‘chirishda xatolik: $e');
    }
  }
}