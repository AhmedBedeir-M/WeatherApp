import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:weatherapp/modle/currentWeatherData.dart' show CurrentWeatherData;
import 'package:weatherapp/modle/five_days_data.dart' show FiveDayData;
import 'package:weatherapp/service/weather_service.dart' show WeatherService;

class HomeController extends GetxController {
  String? city;
  String? searchText;

  // ✅ خليهم Rx
  var currentWeatherData = CurrentWeatherData().obs;
  var dataList = <CurrentWeatherData>[].obs;
  var fiveDaysData = <FiveDayData>[].obs;

  HomeController({required this.city});

  @override
  void onInit() {
    initState();
    getTopFiveCities();
    super.onInit();
  }

  void updateWeather() {
    initState();
  }

  void initState() {
    getCurrentWeatherData();
    getFiveDaysData();
  }

  void getCurrentWeatherData() {
    WeatherService(city: '$city').getCurrentWeatherData(
        onSuccess: (data) {
          currentWeatherData.value = data; // ✅ .value
          update();
        },
        onError: (error) {
          print(error);
          update();
        });
  }

  void getFiveDaysData() {
    WeatherService(city: '$city').getFiveDaysThreeHoursForcastData(
        onSuccess: (data) {
          fiveDaysData.value = data; // ✅ .value
          update();
        },
        onError: (error) {
          print(error);
          update();
        });
  }

  void getTopFiveCities() {
    List<String> cities = ['zagazig', 'cairo', 'alexandria', 'ismailia', 'mansoura'];
    cities.forEach((c) {
      WeatherService(city: '$c').getCurrentWeatherData(
          onSuccess: (data) {
            dataList.add(data); // ✅ RxList.add() بيعمل notify تلقائي
            update();
          },
          onError: (error) {
            print(error);
            update();
          });
    });
  }
}