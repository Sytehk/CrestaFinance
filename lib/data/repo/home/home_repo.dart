import 'dart:convert';
import 'package:cresta_finance/core/utils/method.dart';
import 'package:cresta_finance/core/utils/my_strings.dart';
import 'package:cresta_finance/core/utils/url.dart';
import 'package:cresta_finance/data/model/general_setting/general_settings_response_model.dart';
import 'package:cresta_finance/data/model/global/response_model/response_model.dart';
import 'package:cresta_finance/data/services/api_service.dart';

class HomeRepo {

  ApiClient apiClient;

  HomeRepo({required this.apiClient});

  String token = '', tokenType = '';

  Future<ResponseModel> getData() async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.dashBoardEndPoint}';
    ResponseModel response = await apiClient.request(url, Method.getMethod, null, passHeader: true);
    return response;
  }

  Future<dynamic> refreshGeneralSetting() async {

    String url = '${UrlContainer.baseUrl}${UrlContainer.generalSettingEndPoint}';
    ResponseModel response = await apiClient.request(url, Method.getMethod, null, passHeader: false);

    if (response.statusCode == 200) {
      GeneralSettingsResponseModel model = GeneralSettingsResponseModel.fromJson(jsonDecode(response.responseJson));
      if (model.status?.toLowerCase() == MyStrings.success.toLowerCase()) {
        apiClient.storeGeneralSetting(model);
      }
    }
  }

}
