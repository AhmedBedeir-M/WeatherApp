import 'package:dio/dio.dart';

//يجمع كود الاتصال بالـ API في مكان واحد
class ApiRepository {
  //الرابط بتاع الـ API اللي هتبعتله الطلب
  String? url;
  // البيانات اللي هتبعتها مع الطلب فى حالتنا (city = cairo
  Map<String,dynamic>? payload;


  //constructor
  // بيخليك تبعت القيم وقت إنشاء الكلاس
  ApiRepository({
    this.url,
    this.payload,
  });
  //مكتبة Dio هى المسؤوله عن ارسال طلبات HTTP
  final Dio _dio= Dio();
  //دي دالة بتعمل GET Request للـ API
  void get({
    Function()?beforeSend,
    Function(dynamic data)?onSuccess,
    Function(dynamic error)?onError,
}){
    //هنا بيبعت GET request
    _dio.get(url!,queryParameters: this.payload).then((response){
      if (onSuccess != null){
        onSuccess(response.data);
      }
    }).catchError((error){
      if(onError !=null){
        onError(error);
      }
    });
  }
}