import 'package:flutter/foundation.dart';

import '../../domain/entities/home_summary.dart';
import '../../domain/usecases/get_home_summary.dart';

class HomeController extends ChangeNotifier {
  HomeController({required GetHomeSummary getHomeSummary})
      : _getHomeSummary = getHomeSummary;

  final GetHomeSummary _getHomeSummary;

  bool _isLoading = false;
  HomeSummary? _summary;

  bool get isLoading => _isLoading;
  HomeSummary? get summary => _summary;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    _summary = await _getHomeSummary();

    _isLoading = false;
    notifyListeners();
  }
}
