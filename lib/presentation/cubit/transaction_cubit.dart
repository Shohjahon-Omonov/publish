import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';

// Holatlar (States)
abstract class TransactionState {}

class TransactionInitial extends TransactionState {}
class TransactionLoading extends TransactionState {}
class TransactionLoaded extends TransactionState {
  final List<TransactionEntity> transactions;
  TransactionLoaded(this.transactions);
}
class TransactionError extends TransactionState {
  final String message;
  TransactionError(this.message);
}

// Cubit
@injectable
class TransactionCubit extends Cubit<TransactionState> {
  final TransactionRepository _repository;

  TransactionCubit(this._repository) : super(TransactionInitial());

  // Tranzaksiyalarni olish
  Future<void> fetchTransactions() async {
    emit(TransactionLoading());
    try {
      final transactions = await _repository.getTransactions();
      emit(TransactionLoaded(transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  // Yangi tranzaksiya qo'shish
  Future<void> addTransaction(TransactionEntity transaction) async {
    try {
      await _repository.addTransaction(transaction);
      fetchTransactions(); // Qo'shilgandan keyin ro'yxatni yangilash
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  // O'chirish
  Future<void> deleteTransaction(String id) async {
    try {
      await _repository.deleteTransaction(id);
      fetchTransactions();
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }
}