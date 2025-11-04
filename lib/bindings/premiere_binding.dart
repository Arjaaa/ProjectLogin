import 'package:get/get.dart';
import 'package:latihan2/controllers/premier_table_controller.dart';

class PremiereBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(PremierTableController());
  }

  
}