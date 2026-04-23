import '../../domain/entities/home_summary.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_local_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl({required HomeLocalDataSource dataSource})
      : _dataSource = dataSource;

  final HomeLocalDataSource _dataSource;

  @override
  Future<HomeSummary> getSummary() {
    return _dataSource.fetchSummary();
  }
}
