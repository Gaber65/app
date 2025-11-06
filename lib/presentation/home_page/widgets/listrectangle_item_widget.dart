import 'package:flutter/material.dart';
import '../../../core/app_export.dart'; // ignore: must_be_immutable

class ListrectangleItemWidget extends StatelessWidget {
  const ListrectangleItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.h,
      child: CustomImageView(
        imagePath: ImageConstant.imgRectangle188,
        height: 220.v,
        width: 120.h,
        radius: BorderRadius.circular(
          14.h,
        ),
      ),
    );
  }
}
