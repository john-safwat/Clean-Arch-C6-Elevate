import 'dart:convert';

import 'package:injectable/injectable.dart';

@injectable
class Decoder{

  Map<String , dynamic> decode(String data){
    return jsonDecode(data);
  }

}