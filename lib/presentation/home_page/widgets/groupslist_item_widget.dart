import 'package:flutter/material.dart';
import '../../../core/app_export.dart';
import '../../../theme/custom_button_style.dart';
import '../../../widgets/custom_elevated_button.dart';
import '../../../widgets/custom_icon_button.dart'; // ignore: must_be_immutable

class GroupslistItemWidget extends StatelessWidget {
  const GroupslistItemWidget({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.h,
        vertical: 9.v,
      ),
      decoration: AppDecoration.fillWhiteA.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder24,
      ),
      width: 340.h,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 150.v,
            width: 320.h,
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgRectangle192,
                  height: 150.v,
                  width: 320.h,
                  radius: BorderRadius.circular(
                    16.h,
                  ),
                  alignment: Alignment.center,
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: 10.v,
                    right: 9.h,
                  ),
                  child: CustomIconButton(
                    height: 19.adaptSize,
                    width: 19.adaptSize,
                    alignment: Alignment.topRight,
                    child: CustomImageView(
                      imagePath: ImageConstant.imgCloseGray40019x19,
                    ),
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 13.v),
          Padding(
            padding: EdgeInsets.only(left: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgLock,
                  height: 20.adaptSize,
                  width: 20.adaptSize,
                  margin: EdgeInsets.only(
                    top: 9.v,
                    bottom: 8.v,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 10.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Colorful World",
                        style: theme.textTheme.titleMedium,
                      ),
                      SizedBox(height: 6.v),
                      Text(
                        "274kmembers  .  10 posts a day",
                        style: theme.textTheme.bodySmall,
                      )
                    ],
                  ),
                ),
                _buildJoinGroupButton(context)
              ],
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildJoinGroupButton(BuildContext context) {
    return CustomElevatedButton(
      height: 30.v,
      width: 100.h,
      text: "Join group",
      margin: EdgeInsets.only(
        left: 38.h,
        top: 7.v,
      ),
      buttonStyle: CustomButtonStyles.fillBlueA,
      buttonTextStyle: theme.textTheme.labelLarge!,
    );
  }
}
