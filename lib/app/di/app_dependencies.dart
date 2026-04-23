import '../../features/home/data/datasources/home_local_data_source.dart';
import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/domain/usecases/get_home_summary.dart';

class AppDependencies {
  AppDependencies({
    required this.getHomeSummary,
  });

  final GetHomeSummary getHomeSummary;

  factory AppDependencies.create() {
    final dataSource = HomeLocalDataSource();
    final repository = HomeRepositoryImpl(dataSource: dataSource);

    return AppDependencies(
      getHomeSummary: GetHomeSummary(repository),
    );
  }
}
