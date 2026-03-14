// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/function/checkinternet.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

class Crud {
  Future<Either<StatusRequest, Map>> postData(String urlLink, Map data) async {
    try {
      if (!await checkInternet()) {
        return const Left(StatusRequest.offlineFailure);
      }

      final Map<String, String> body = data.map(
        (key, value) => MapEntry(key.toString(), value.toString()),
      );

      final response = await http
          .post(
            Uri.parse(urlLink),
            body: body,
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/x-www-form-urlencoded',
            },
          )
          .timeout(const Duration(seconds: 30));

      print('StatusCode: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final trimmed = response.body.trim();
        final cleanBody = trimmed.split('<br').first.trim();

        if (cleanBody.startsWith('{') || cleanBody.startsWith('[')) {
          try {
            final responseBody = jsonDecode(cleanBody);
            return Right(responseBody);
          } catch (e) {
            print('JSON Decoding Error: $e');
            return const Left(StatusRequest.serverException);
          }
        } else {
          print('Server returned non-JSON response');
          return const Left(StatusRequest.serverFailure);
        }
      } else {
        print('Server responded with status: ${response.statusCode}');
        return const Left(StatusRequest.serverFailure);
      }
    } on http.ClientException catch (e) {
      print('Network Error: $e');
      return const Left(StatusRequest.serverFailure);
    } on TimeoutException catch (e) {
      print('Timeout Error: $e');
      return const Left(StatusRequest.serverException);
    } catch (e) {
      print('Unexpected Error: $e');
      return const Left(StatusRequest.serverException);
    }
  }

  Future<Either<StatusRequest, Map>> addRequestWithImageOne(
    String url,
    Map data,
    File? image, [
    String? namerequest,
  ]) async {
    namerequest ??= "files";

    var uri = Uri.parse(url);
    var request = http.MultipartRequest("POST", uri);

    request.headers.addAll({'Accept': 'application/json'});

    if (image != null) {
      var length = await image.length();
      var stream = http.ByteStream(image.openRead());

      var multipartFile = http.MultipartFile(
        namerequest,
        stream,
        length,
        filename: basename(image.path),
      );

      request.files.add(multipartFile);
    }

    // إضافة البيانات
    data.forEach((key, value) {
      request.fields[key] = value.toString();
    });

    var myrequest = await request.send();
    var response = await http.Response.fromStream(myrequest);

    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response.body);
      Map responsebody = jsonDecode(response.body);
      return Right(responsebody);
    } else {
      return const Left(StatusRequest.serverFailure);
    }
  }
}
