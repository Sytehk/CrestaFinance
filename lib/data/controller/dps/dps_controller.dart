import 'package:get/get.dart';
import 'package:cresta_finance/core/route/route.dart';

class DPSController extends GetxController{

  bool isPlan = true;
  void changeTab(bool isPlan){
    this.isPlan = isPlan;
    update();
  }

  String getPreviousRoute(){
    String previousRoute = Get.previousRoute;
    if(previousRoute==RouteHelper.notificationScreen){
      return RouteHelper.notificationScreen;
    } else{
      return RouteHelper.homeScreen;
    }
  }


}