// ignore_for_file: file_names

import 'dart:convert' as convert;
import 'dart:convert';
import 'dart:developer';

import 'package:bluegreen_app/src/utils/app_config.dart';
import 'package:http/http.dart' as http;

import '../models/ProductDTO.dart';

class ProductService {
  Future getAllProducts() async {
    try {
      var res = await http.get(
        AppConfig.Url_all_products(),
        headers: {
          'Content-Type': 'application/json; Charset=UTF-8',
          'Accept': '*/*'
        },
      );
      log('Product Service');
      log(res.statusCode.toString());
      // log(utf8.decode(res.body.codeUnits));
      ProductDto dto = ProductDto.fromJson(
          convert.jsonDecode(utf8.decode(res.body.codeUnits)));
      log(dto.products!.length.toString());
      return dto;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }
}
