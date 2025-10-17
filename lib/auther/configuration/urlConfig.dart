
String baseUrlProd = 'http:localhost:3000';
String baseUrlDev='http:localhost:3000';

class UrlConfig{
  static BaseUrl(){
    return baseUrlDev;
  }
  static BaseUrlImage(){
    return '${BaseUrl()}/docs/file';
  }
}