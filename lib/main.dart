// lib/main.dart
import 'package:finance_tracker/core/di/di.dart';
import 'package:finance_tracker/data/models/transaction_model.dart';
import 'package:finance_tracker/presentation/cubit/transaction_cubit.dart';
import 'package:finance_tracker/presentation/screens/on_boarding_screen/on_boarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Hive lokal bazasini ishga tushirish
  await Hive.initFlutter();
  
  // Generatsiya qilinadigan Adapter'ni ro'yxatdan o'tkazish
  Hive.registerAdapter(TransactionModelAdapter());

  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TransactionCubit>()..fetchTransactions(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Finance Tracker',
        home: OnBoardingScreen(),
      ),
    );
  }
}