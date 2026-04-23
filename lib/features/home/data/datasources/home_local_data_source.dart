import '../../domain/entities/home_summary.dart';

class HomeLocalDataSource {
  Future<HomeSummary> fetchSummary() async {
    return const HomeSummary(
      title: 'Assalamu Alaikum,\nOmar',
      subtitle: 'Tuesday, 24 April • 12 Shawwal',
      highlights: [
        'Feature-first folder structure',
        'Independent domain and data layers',
        'Two-page navigation ready for UI mapping',
      ],
    );
  }
}
