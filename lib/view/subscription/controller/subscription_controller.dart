import 'package:get/get.dart';

class SubscriptionController extends GetxController {}

class SubscriptionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SubscriptionController());
  }
}
