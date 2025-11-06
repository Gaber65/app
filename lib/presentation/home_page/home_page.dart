import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_title_iconbutton.dart';
import '../../widgets/app_bar/appbar_title_image.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../widgets/custom_icon_button.dart';
import 'widgets/groupslist_item_widget.dart';
import 'widgets/listrectangle_item_widget.dart';
import 'widgets/storiesbar_item_widget.dart'; // ignore_for_file: must_be_immutable

class HomePage extends StatelessWidget {
  const HomePage({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.maxFinite,
          decoration: AppDecoration.outlineBlack,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPostInputSection(context),
              SizedBox(height: 20.v),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 5.v),
                    child: Column(
                      children: [
                        _buildStoriesBar(context),
                        SizedBox(height: 19.v),
                        _buildPostCommentsSection(context),
                        SizedBox(height: 10.v),
                        _buildAdditionalPostsSection(context),
                        SizedBox(height: 52.v),
                        _buildGroupsHeader(context),
                        SizedBox(height: 18.v),
                        _buildGroupsList(context)
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildPhotoVideoButton(BuildContext context) {
    return CustomElevatedButton(
      width: 118.h,
      text: "Photo/video",
      leftIcon: Container(
        margin: EdgeInsets.only(right: 10.h),
        child: CustomImageView(
          imagePath: ImageConstant.imgCamera,
          height: 12.v,
          width: 13.h,
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildLiveVideoButton(BuildContext context) {
    return CustomElevatedButton(
      width: 118.h,
      text: "Live video",
      margin: EdgeInsets.only(left: 14.h),
      leftIcon: Container(
        margin: EdgeInsets.only(right: 10.h),
        child: CustomImageView(
          imagePath: ImageConstant.imgUser,
          height: 12.v,
          width: 17.h,
        ),
      ),
      buttonTextStyle: CustomTextStyles.labelLargeBluegray700,
    );
  }

  /// Section Widget
  Widget _buildPostInputSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 23.v),
      decoration: AppDecoration.fillWhiteA.copyWith(
        borderRadius: BorderRadiusStyle.customBorderBL24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomAppBar(
            centerTitle: true,
            title: Column(
              children: [
                Row(
                  children: [
                    AppbarTitleImage(
                      imagePath: ImageConstant.imgFacebook,
                    ),
                    AppbarTitleIconbutton(
                      imagePath: ImageConstant.imgPlay,
                      margin: EdgeInsets.only(left: 230.h),
                    ),
                    AppbarTitleIconbutton(
                      imagePath: ImageConstant.imgVector,
                      margin: EdgeInsets.only(left: 8.h),
                    ),
                    AppbarTitleIconbutton(
                      imagePath: ImageConstant.imgGroup6,
                      margin: EdgeInsets.only(left: 8.h),
                    )
                  ],
                ),
                SizedBox(height: 12.v),
                SizedBox(
                  width: 382.h,
                  child: Divider(),
                )
              ],
            ),
            styleType: Style.bgFill,
          ),
          SizedBox(height: 21.v),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 24.h),
              child: Text(
                "What's on your mind, Hashem?",
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ),
          SizedBox(height: 21.v),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPhotoVideoButton(context),
                _buildLiveVideoButton(context),
                Container(
                  width: 118.h,
                  margin: EdgeInsets.only(left: 14.h),
                  padding: EdgeInsets.symmetric(
                    horizontal: 23.h,
                    vertical: 9.v,
                  ),
                  decoration: AppDecoration.fillGray.copyWith(
                    borderRadius: BorderRadiusStyle.roundedBorder10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgEye,
                        height: 12.v,
                        width: 15.h,
                        margin: EdgeInsets.symmetric(vertical: 1.v),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgTime,
                        height: 15.v,
                        width: 47.h,
                        margin: EdgeInsets.only(left: 10.h),
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildStoriesBar(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: SizedBox(
        height: 94.v,
        child: ListView.separated(
          padding: EdgeInsets.only(left: 24.h),
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, index) {
            return SizedBox(
              width: 14.h,
            );
          },
          itemCount: 6,
          itemBuilder: (context, index) {
            return StoriesbarItemWidget();
          },
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildPostCommentsSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.h),
      padding: EdgeInsets.symmetric(
        horizontal: 14.h,
        vertical: 13.v,
      ),
      decoration: AppDecoration.fillWhiteA.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgEllipse62,
                height: 50.adaptSize,
                width: 50.adaptSize,
                radius: BorderRadius.circular(
                  25.h,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: 10.h,
                  top: 8.v,
                  bottom: 8.v,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Anna Mary",
                          style: CustomTextStyles.titleMediumSemiBold,
                        ),
                        Container(
                          height: 10.adaptSize,
                          width: 10.adaptSize,
                          margin: EdgeInsets.only(
                            left: 4.h,
                            top: 3.v,
                            bottom: 5.v,
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 2.h,
                            vertical: 3.v,
                          ),
                          decoration: AppDecoration.fillBlueA.copyWith(
                            borderRadius: BorderRadiusStyle.circleBorder5,
                          ),
                          child: CustomImageView(
                            imagePath: ImageConstant.imgFill663,
                            height: 3.v,
                            width: 4.h,
                            alignment: Alignment.centerRight,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 2.v),
                    _buildPostTimeInfo(
                      context,
                      durationText: "2 Hours ago",
                    )
                  ],
                ),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: 10.v),
                child: CustomIconButton(
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  padding: EdgeInsets.all(13.h),
                  decoration: IconButtonStyleHelper.fillGrayTL20,
                  child: CustomImageView(
                    imagePath: ImageConstant.imgSignal,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: 8.h,
                  bottom: 10.v,
                ),
                child: CustomIconButton(
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  padding: EdgeInsets.all(10.h),
                  decoration: IconButtonStyleHelper.fillGrayTL20,
                  child: CustomImageView(
                    imagePath: ImageConstant.imgGroup158,
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 14.v),
          SizedBox(
            width: 380.h,
            child: Text(
              "Hey pals, guess what? 🎉 I've just wrapped up crafting these mind-blowing 3D wallpapers, drenched in the coolest of the cool colors! 🌈💎",
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyLarge!.copyWith(
                height: 1.25,
              ),
            ),
          ),
          SizedBox(height: 16.v),
          SizedBox(
            height: 220.v,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              separatorBuilder: (context, index) {
                return SizedBox(
                  width: 10.h,
                );
              },
              itemCount: 3,
              itemBuilder: (context, index) {
                return ListrectangleItemWidget();
              },
            ),
          ),
          SizedBox(height: 17.v),
          Text(
            "3.4k Comments . 46 Shares",
            style: theme.textTheme.bodySmall,
          ),
          SizedBox(height: 8.v),
          Row(
            children: [
              CustomIconButton(
                height: 40.adaptSize,
                width: 40.adaptSize,
                padding: EdgeInsets.all(13.h),
                decoration: IconButtonStyleHelper.fillBlueA,
                child: CustomImageView(
                  imagePath: ImageConstant.imgOffer,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 16.h),
                child: CustomIconButton(
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  padding: EdgeInsets.all(13.h),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgUserBlueA40001,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 16.h),
                child: CustomIconButton(
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  padding: EdgeInsets.all(13.h),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgQuestion,
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(
                  top: 13.v,
                  bottom: 14.v,
                ),
                child: Text(
                  "Q&A with Mark & 361k others",
                  style: theme.textTheme.bodySmall,
                ),
              ),
              CustomImageView(
                imagePath: ImageConstant.imgFrame59,
                height: 17.v,
                width: 41.h,
                margin: EdgeInsets.only(
                  left: 10.h,
                  top: 11.v,
                  bottom: 11.v,
                ),
              )
            ],
          ),
          SizedBox(height: 16.v),
          Divider(),
          SizedBox(height: 14.v),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgEllipse4030x30,
                height: 30.adaptSize,
                width: 30.adaptSize,
                radius: BorderRadius.circular(
                  15.h,
                ),
                margin: EdgeInsets.only(bottom: 30.v),
              ),
              Padding(
                padding: EdgeInsets.only(left: 8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Mark Ramos",
                      style: theme.textTheme.titleSmall,
                    ),
                    SizedBox(height: 4.v),
                    Text(
                      "Greet work! Well done girl. 👏🏽",
                      style: CustomTextStyles.bodySmall12,
                    ),
                    SizedBox(height: 11.v),
                    Row(
                      children: [
                        Text(
                          "Like",
                          style: theme.textTheme.labelMedium,
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20.h),
                          child: Text(
                            "Reply",
                            style: theme.textTheme.labelMedium,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 30.h),
                          child: Text(
                            "2m",
                            style: CustomTextStyles.bodySmallBluegray500,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
              Spacer(),
              CustomImageView(
                imagePath: ImageConstant.imgGroup117,
                height: 12.v,
                width: 3.h,
                margin: EdgeInsets.only(bottom: 48.v),
              )
            ],
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildAdditionalPostsSection(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.h),
      padding: EdgeInsets.all(14.h),
      decoration: AppDecoration.fillWhiteA.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgEllipse6250x50,
                height: 50.adaptSize,
                width: 50.adaptSize,
                radius: BorderRadius.circular(
                  25.h,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: 10.h,
                  top: 7.v,
                  bottom: 7.v,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 197.h,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Millie Brown",
                            style: CustomTextStyles.titleMediumSemiBold,
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 5.v),
                            child: Text(
                              "with John and 2 others",
                              style: theme.textTheme.bodySmall,
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 4.v),
                    _buildPostTimeInfo(
                      context,
                      durationText: "2 Hours ago",
                    )
                  ],
                ),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: 10.v),
                child: CustomIconButton(
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  child: CustomImageView(
                    imagePath: ImageConstant.imgFloatingIcon,
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 14.v),
          GestureDetector(
            onTap: () {
              onTapTxtHeyguyscheck(context);
            },
            child: SizedBox(
              width: 382.h,
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text:
                          "👋🏼 Hey guys..\ncheck out this beautiful landing page for JW company I just finished for a client. ",
                      style: theme.textTheme.bodyLarge!.copyWith(
                        height: 1.25,
                      ),
                    ),
                    TextSpan(
                      text: "😄\nhttps://www.fiverr.com/s2/2106f374a8",
                      style: CustomTextStyles.bodyLargeBlueA40001.copyWith(
                        decoration: TextDecoration.underline,
                        height: 1.25,
                      ),
                    )
                  ],
                ),
                textAlign: TextAlign.left,
              ),
            ),
          ),
          SizedBox(height: 15.v),
          Text(
            "19 Comments ",
            style: theme.textTheme.bodySmall,
          ),
          SizedBox(height: 8.v),
          Row(
            children: [
              CustomIconButton(
                height: 40.adaptSize,
                width: 40.adaptSize,
                padding: EdgeInsets.all(13.h),
                decoration: IconButtonStyleHelper.fillGrayTL201,
                child: CustomImageView(
                  imagePath: ImageConstant.imgOfferBlueA40001,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 16.h),
                child: CustomIconButton(
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  padding: EdgeInsets.all(13.h),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgUserBlueA40001,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 16.h),
                child: CustomIconButton(
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  padding: EdgeInsets.all(13.h),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgQuestion,
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(
                  top: 14.v,
                  bottom: 13.v,
                ),
                child: Text(
                  "Will Byers & 216 others",
                  style: theme.textTheme.bodySmall,
                ),
              ),
              CustomImageView(
                imagePath: ImageConstant.imgFrame59Black900,
                height: 17.v,
                width: 29.h,
                margin: EdgeInsets.only(
                  left: 10.h,
                  top: 11.v,
                  bottom: 11.v,
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildGroupsHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Groups",
            style: theme.textTheme.titleLarge,
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 5.v),
            child: Text(
              "See all",
              style: CustomTextStyles.titleSmallBlueA40001,
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildGroupsList(BuildContext context) {
    return SizedBox(
      height: 221.v,
      child: ListView.separated(
        padding: EdgeInsets.only(left: 10.h),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) {
          return SizedBox(
            width: 10.h,
          );
        },
        itemCount: 2,
        itemBuilder: (context, index) {
          return GroupslistItemWidget();
        },
      ),
    );
  }

  /// Common widget
  Widget _buildPostTimeInfo(
    BuildContext context, {
    required String durationText,
  }) {
    return Row(
      children: [
        CustomImageView(
          imagePath: ImageConstant.imgTelevision,
          height: 10.adaptSize,
          width: 10.adaptSize,
          margin: EdgeInsets.only(bottom: 1.v),
        ),
        Padding(
          padding: EdgeInsets.only(left: 4.h),
          child: Text(
            durationText,
            style: theme.textTheme.bodySmall!.copyWith(
              color: appTheme.blueGray300,
            ),
          ),
        )
      ],
    );
  }

  onTapTxtHeyguyscheck(BuildContext context) {}
}
