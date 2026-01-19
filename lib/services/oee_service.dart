import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:oee_dashboard/models/oee_data_model.dart';
import 'package:oee_dashboard/constants/strings.dart';

class OEEService extends GetxService {
  final Rx<OEEDataModel> data = OEEDataModel.mock().obs;
  final RxString selectedMetric = AppStrings.metricAE.obs; 
  
  final RxString currentMachine = AppStrings.m11.obs;
  final RxString operatorId = "1201".obs;

  final Map<String, String> machineOperatorMap = {
    "M11-1020": "1201",
    "M11-1021": "1205",
    "M12-2020": "1301",
    "M12-2022": "1308",
  };

  void changeMachine(String machine) {
    currentMachine.value = machine;
    operatorId.value = machineOperatorMap[machine] ?? "Unknown";
    fetchData(); // Refetch data when machine changes
  }

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      // Use localhost:3000 for macOS/iOS simulator, 10.0.2.2 for Android emulator
      final response = await http.get(Uri.parse('http://localhost:3000/api/oee'));
      
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        data.value = OEEDataModel.fromJson(jsonData);
      } else {
        print("Failed to load OEE data: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching OEE data: $e");
    }
  }
}
