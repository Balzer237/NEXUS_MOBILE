
String baseUrlProd = 'http://localhost:3000';
String baseUrlDev='http://10.0.2.2:3000';

class UrlConfig{
  static BaseUrl(){
    return baseUrlDev;
  }
  static BaseUrlImage(){
    return '${BaseUrl()}/docs/file';
  }
}