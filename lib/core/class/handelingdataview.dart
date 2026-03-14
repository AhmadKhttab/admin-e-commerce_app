// ignore_for_file: avoid_print

import 'package:admin_e_commerce_app/core/class/statusrequest.dart';
import 'package:admin_e_commerce_app/core/constant/imageasset.dart';
import 'package:flutter/widgets.dart';
import 'package:lottie/lottie.dart';

class HandelingDataView extends StatelessWidget {
  const HandelingDataView({
    super.key,
    required this.statusRequest,
    required this.widget,
  });
  final StatusRequest statusRequest;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    print('statusRequest: $statusRequest');
    return statusRequest == StatusRequest.loading
        ? Center(child: Lottie.asset(imageAsset.loading))
        : statusRequest == StatusRequest.offlineFailure
        ? Center(child: Lottie.asset(imageAsset.offline))
        : statusRequest == StatusRequest.serverFailure
        ? Center(child: Lottie.asset(imageAsset.notfound))
        : statusRequest == StatusRequest.failure
        ? Center(child: Lottie.asset(imageAsset.empty))
        : widget;
  }
}

class HandelingDatRequest extends StatelessWidget {
  const HandelingDatRequest({
    super.key,
    required this.statusRequest,
    required this.widget,
  });
  final StatusRequest statusRequest;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Center(child: Lottie.asset(imageAsset.loading))
        : statusRequest == StatusRequest.offlineFailure
        ? Center(child: Lottie.asset(imageAsset.offline))
        : statusRequest == StatusRequest.serverFailure
        ? Center(child: Lottie.asset(imageAsset.notfound))
        : widget;
  }
}
