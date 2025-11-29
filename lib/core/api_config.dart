class APIConfig {
  static late String baseUrl;
  static late String siteUrl;
  static late String logoName;
  static late String loginLogoName;
  static void dev() {
    baseUrl = "https://gateway-dev.ordrio.com";
    siteUrl = "ordrio://delivery.com/";
    logoName = "assets/prod/logo_name.svg";
    loginLogoName = "assets/prod/login_logo_name.svg";
  }
//proper one
  static void sandbox() {
        baseUrl ="https://gateway-stage.ordrio.com";
    siteUrl = "ordrio://delivery.com/";
    logoName = "assets/prod/logo_name.svg";
    loginLogoName = "assets/prod/login_logo_name.svg";
  }


  static void stage() {
    // baseUrl = "https://api-gateway-3567-aa78e450-ipk0oy9c.onporter.run";
    baseUrl =
        "https://gateway-stage.ordrio.com";
    siteUrl = "ordrio://delivery.com/";
    logoName = "assets/prod/logo_name.svg";
    loginLogoName = "assets/prod/login_logo_name.svg";
  }

  static void prod() {
    baseUrl = "https://api-prod.ordrio.in";
    siteUrl = "ordrio://delivery.com/";
    logoName = "assets/prod/logo_name.svg";
    loginLogoName = "assets/prod/login_logo_name.svg";
  }

  static void ziippy() {
    baseUrl = "https://api-prod.ordrio.in";
    siteUrl = "ordrio://delivery.com/";
    logoName = "assets/ziippy/logo_name.svg";
    loginLogoName = "assets/ziippy/login_logo_name.svg";
  }

  static void utsavkart() {
    baseUrl = "https://api-prod.ordrio.in";
    siteUrl = "ordrio://delivery.com/";
    logoName = "assets/utsavkart/logo_name.svg";
    loginLogoName = "assets/utsavkart/login_logo_name.svg";
  }
}
