import 'package:bluegreen_app/src/pages/Q&A/diagnosis_result/diagnosis_result_controller.dart';
import 'package:get/get.dart';

class DiagnosisResultBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DiagnosisResultController>(() => DiagnosisResultController());
  }
}
