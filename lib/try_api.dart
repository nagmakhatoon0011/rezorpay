import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiHelper{
 Future<String>orderId()async{


   var response =await http.post(Uri.parse(""));
   if(response.statusCode==200){
     var json = jsonDecode(response.body);
     var id = json["id"];
     return id;
   }
   return "";
 }
}