class NetworkUrls {
  // static const String baseUrl = "https://aqarservices.000webhostapp.com/api/";
  static const String baseUrl = "http://aqar.services.lino5271.odns.fr/api/";

  //static const String baseUrl = "http://192.168.208.87:80/api/";
  static const String getConfigApiKey = "property/get-config";

  /////////////////search////////////////
  static const String searchApiKey = "property/search";

  //////////////////////////profile//////////////////////

  static const String loginApiKey = 'auth/login';
  static const String logOutApiKey = "auth/logout";
  static const String sendEmailForResetPasswordApiKey = 'auth/forget_password';
  static const String reSetPassword = "auth/verify_reset_password";
  static const String registerApiKey = "auth/register";
  static const String updateProfileApiKey = "auth/update_user_information";
  static const String reSendVerifyCodeApiKey = "auth/resend_verify";
  static const String getUserInformationApiKey = "auth/get-user";
  static const String verifyEmailApiKey = "auth/verify";

  ///////////////////properties////////////////////////
  static const String getPropertiesForRentApiKey =
      "property/get-all-properties?publication_id=2";
  static const String getPropertiesForSellApiKey =
      "property/get-all-properties?publication_id=1";
  static const String getPropertiesForFastSellApiKey =
      "property/get-all-properties?publication_id=4";
  static const String getSpecialSellRequestApiKey =
      "property/get-all-properties?publication_id=3";
  static const String addPropertyApiKey = "property/add-request";
  static const String updatePropertyApiKey = "property/update-request";
  static const String deletePropertyApiKey = "property/delete-my-property";
  static const String disablePropertyApiKey = "property/change-property-status";
  static const String propertySendBuyRequest = "property/property-request";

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
  static const String getProjectsApiKey = "residential-complex/get";

  static const String getProjectApiKey = "project/get/2";
  static const String getFloorsApiKey =
      "residential-complex/tower/floor/get-floors";
  static const String getPropertyForFloorApiKey = "project/get-property";
  static const String getTowerForProject = "project/get/";

/////////////requests//////////////////////////////////

////////////cladding///////////////

  static const String claddingAddRequestApiKey = "pledge/request/add-request";
  static const String claddingUpdateRequestApiKey =
      "pledge/request/update-request";
  static const String claddingDeleteRequestApiKey =
      "pledge/request/destroy-requestt";
  static const String claddingAddPhotosApiKey = "pledge/request/add-photos";
  static const String claddingDeletePhotosApiKey =
      "pledge/request/delete-photo";
  static const String claddingGetRequestApiKey =
      "pledge/request/get-request?status_id=2";
  static const String claddingGetConfigApiKey = "pledge/request/get-config";
}
