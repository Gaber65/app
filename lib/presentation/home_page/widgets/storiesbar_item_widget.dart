import 'package:flutter/material.dart';
import '../../../core/app_export.dart'; // ignore: must_be_immutable

class StoriesbarItemWidget extends StatelessWidget {
  const StoriesbarItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76.h,
      child: Align(
        alignment: Alignment.centerRight,
        child: Column(
          children: [
            Container(
              height: 76.adaptSize,
              width: 76.adaptSize,
              padding: EdgeInsets.all(19.h),
              decoration: AppDecoration.fillBlueA.copyWith(
                borderRadius: BorderRadiusStyle.circleBorder38,
              ),
              child: CustomImageView(
                imagePath: ImageConstant.imgClose,
                height: 38.adaptSize,
                width: 38.adaptSize,
                alignment: Alignment.center,
              ),
            ),
            SizedBox(height: 6.v),
            Text(
              "Your Story",
              style: theme.textTheme.bodySmall,
            )
          ],
        ),
      ),
    );
  }
}
