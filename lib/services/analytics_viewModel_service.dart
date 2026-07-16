import 'package:habittracker/data_models/dashboard_model.dart';
import 'package:habittracker/data_models/habit_model.dart';

import 'dashboard_controller_db.dart';
import 'habit_model_service.dart';

class AnalyticsViewmodelService {
  final HabitService _habitServ = HabitService();
  final DashboardControllerDb _dashboardDb = DashboardControllerDb();
  Future<List<HabitModel>> fetchAnalyticsData() async {
    try {
      final analyticsData = await _habitServ.getAllHabits();
      return analyticsData;
    } catch (e) {
      // Handle any errors that occur during data fetching
      print('Error fetching analytics data: $e');
      return [];
    }
  }

  Future<List<DashboardModel?>> fetchDashboardData(
    DateTime startDate,
    DateTime lastDate,
  ) async {
    try {
      final dashboardDataList = await _dashboardDb.getProgressRange(
        startDate,
        lastDate,
      );
      return dashboardDataList;
    } catch (e) {
      // Handle any errors that occur during data fetching
      print('Error fetching dashboard data: $e');
      return [];
    }
  }
}
