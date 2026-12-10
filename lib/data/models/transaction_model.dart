// lib/data/models/transaction_model.dart
import 'package:hive/hive.dart';
import '../../domain/entities/transaction_entity.dart';

part 'transaction_model.g.dart'; // <-- Bu qator juda muhim

@HiveType(typeId: 0)
class TransactionModel extends TransactionEntity {
  @override
  @HiveField(0)
  final String id;

  @override
  @HiveField(1)
  final String title;

  @override
  @HiveField(2)
  final double amount;

  @override
  @HiveField(3)
  final DateTime date;

  @override
  @HiveField(4)
  final String category;

  @override
  @HiveField(5)
  final bool isIncome;

  const TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    required this.isIncome,
  }) : super(
          id: id,
          title: title,
          amount: amount,
          date: date,
          category: category,
          isIncome: isIncome,
        );

  factory TransactionModel.fromEntity(TransactionEntity entity) {
    return TransactionModel(
      id: entity.id,
      title: entity.title,
      amount: entity.amount,
      date: entity.date,
      category: entity.category,
      isIncome: entity.isIncome,
    );
  }
}