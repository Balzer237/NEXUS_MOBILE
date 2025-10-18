import 'package:dio/dio.dart';
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';

class DioConfig{
   static late final Dio _dio;
  static late final  DioConfig _instance = DioConfig._internal();

  factory DioConfig ()=>_instance;
  static DioConfig get instance => _instance;
  static Dio get dio=> _dio;
  getDio(){
    return _dio;
  }

  DioConfig._internal(){
    _dio = Dio(BaseOptions(
      baseUrl: UrlConfig.BaseUrl(),
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds:30),
      headers: {
        'Content-Type':'application/json',
      }

    ));
    _addInterceptor();
  }
  void _addInterceptor(){
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (request,handle){
        print('la requet ${request.uri} a demmarer , avec la methode ${request.method}');
        return handle.next(request);
      },
      onResponse: (response,handle){
        print('sa data ${response.statusCode} ');
      },
      onError: (DioError e,handle){
        print('erreur ${e.type}- ${e.message}');
      }

    ));

  }

}