import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:news/api/api_constants.dart';
import 'package:news/model/news_response.dart';
import 'package:news/model/source_response.dart';

class DioManager {
  static final Dio dio = Dio();

  static var categoryId;


 static Future<SourceResponse> getSources({required String categoryId})async {
   try {
     var response = await dio.get(
         'http://newsapi.org/v2/top-headlines/sources',queryParameters:{
           'apikey':ApiConstants.apikey,
       'category': categoryId,
     } );
     var json = response.data;
     return SourceResponse.fromJson(json);
   } catch (e) {
     rethrow;
   }
 }
  static Future<NewsResponse> getNewsBySourceId({required String sourceId})async{
  try{ var response = await dio.get('https://newsapi.org/v2/everything',queryParameters: {
    'apikey':ApiConstants.apikey,
    'sources': sourceId,
  });
   var json = response.data;
   return NewsResponse.fromJson(json);
  }catch(e){
    rethrow;
  }
 }
}