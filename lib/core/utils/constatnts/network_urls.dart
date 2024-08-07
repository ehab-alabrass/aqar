class NetworkUrls {
  //static const String baseUrl = "https://aqarservices.000webhostapp.com/api/";
  static const String baseUrl = "http://192.168.208.87:80/api/";
  static const String getConfigApiKey = "property/get-config";

  //////////////////////////profile//////////////////////

  static const String loginApiKey = 'auth/login';
  static const String logOutApiKey = "auth/logout";
  static const String sendEmailForResetPasseordApiKey = 'auth/forget_password';
  static const String verfiCodeApiKey = "auth/verify_reset_password";
  static const String registerApiKey = "auth/register";

  ///////////////////properties////////////////////////
  static const String getPropertiesForRentApiKey =
      "property/get-all-properties?publication_id=2";
  static const String getPropertiesForSellApiKey =
      "property/get-all-properties?publication_id=1";
  static const String getPropertiesForFastSellApiKey =
      "property/get-all-properties?publication_id=4";
  static const String getSpecialSellRequestApiKey =
      "property/get-all-properties?publication_id=3";
  static const String addPropertyApiKey = "";
  static const String updatePropertyApiKey = "";
  static const String deletePropertyApiKey = "";
  static const String disablePropertyApiKey = "";

  /////address /////
  static const String getGovernoratesApiKey =
      "governorate/get_all_governorates";
  static const String getRegionsApiKey =
      "governorate/get_regions_of_governorate/";
  static const String getTownsApiKey = "region/get_towns_of_region/";

  ///////services////////
  static const String addServiceProviderApiKey =
      "serviceproviderrequest/send_add";
  static const String updateServiceProviderApiKey = "";
  static const String deleteServiceProviderApiKey = "";

  ////////projects//////////////////////////////////////
  static const String getProjectsApiKey = "";

/////////////requests//////////////////////////////////
}
