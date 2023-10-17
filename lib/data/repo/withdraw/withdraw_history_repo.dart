import 'package:cresta_finance/core/utils/method.dart';
import 'package:cresta_finance/core/utils/url.dart';
import 'package:cresta_finance/data/model/global/response_model/response_model.dart';
import 'package:cresta_finance/data/services/api_service.dart';

class WithdrawHistoryRepo{

  ApiClient apiClient;
  WithdrawHistoryRepo({required this.apiClient});

  Future<ResponseModel> getWithdrawHistoryData(int page, {String searchText = ""}) async{
    String url = "${UrlContainer.baseUrl}${UrlContainer.withdrawHistoryUrl}?page=$page&search=$searchText";
    ResponseModel responseModel = await apiClient.request(url, Method.getMethod, null, passHeader: true);
    return responseModel;
  }
}