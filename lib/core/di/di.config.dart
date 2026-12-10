// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/datasources/transaction_local_datasource.dart' as _i633;
import '../../data/repositories/transaction_repository_impl.dart' as _i611;
import '../../domain/repositories/transaction_repository.dart' as _i302;
import '../../presentation/cubit/transaction_cubit.dart' as _i428;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  gh.lazySingleton<_i633.TransactionLocalDatasource>(
      () => _i633.TransactionLocalDatasourceImpl());
  gh.lazySingleton<_i302.TransactionRepository>(() =>
      _i611.TransactionRepositoryImpl(gh<_i633.TransactionLocalDatasource>()));
  gh.factory<_i428.TransactionCubit>(
      () => _i428.TransactionCubit(gh<_i302.TransactionRepository>()));
  return getIt;
}
