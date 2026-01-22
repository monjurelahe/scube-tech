import 'package:get/get.dart';

class DashboardController extends GetxController {
  var weatherIndex = 0.obs;
  var selectedTabIndex = 0.obs;
  var isSourceSelected = true.obs;

  final List<Map<String, dynamic>> weatherData = [
    {
      "temp": "17°C",
      "time": "11:00 am - 12:00 pm",
      "wind": "26 MPH / NW",
      "irr": "15.20 w/m²",
      "icon": "assets/images/windsun.png",
    },
    {
      "temp": "30°C",
      "time": "12:00 pm - 01:00 pm",
      "wind": "26 MPH / NW",
      "irr": "15.20 w/m²",
      "icon": "assets/images/sun.png",
    },
    {
      "temp": "19°C",
      "time": "02:30 pm - 03:30 pm",
      "wind": "26 MPH / NW",
      "irr": "15.20 w/m²",
      "icon": "assets/images/moon.png",
    },
  ];

  void updateWeatherIndex(int index) => weatherIndex.value = index;
  void updateTab(int index) => selectedTabIndex.value = index;
  void toggleSource(bool source) => isSourceSelected.value = source;
}
