import 'package:get/get.dart';
import 'package:habittracker/controllers/dashboard_controller/dashboard_controller.dart';
import 'package:habittracker/controllers/profile_controller/Profile_viewModel.dart';

import '../controllers/analytics_viewModel.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
    Get.lazyPut<AnalyticsViewmodel>(() => AnalyticsViewmodel(), fenix: true);
    // Get.lazyPut<CommunityController>(() => CommunityController(), fenix: true);
  }
}
