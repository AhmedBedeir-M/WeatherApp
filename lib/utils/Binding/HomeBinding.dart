import 'package:get/instance_manager.dart';
import 'package:weatherapp/controller/HomeController.dart';
class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController(city: "cairo"));
  }

}
