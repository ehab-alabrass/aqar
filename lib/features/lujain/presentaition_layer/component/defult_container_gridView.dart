import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

//don't forgot to rename this component to اسم معبر

class DefultContainerGridViewList extends StatelessWidget {
  // don't forgot new widget for service container
  final String? image;
  final VoidCallback? onPressed_onimage;
  final String? text;
  final Icon? icon;
  final VoidCallback? onPressed_onIcon;

  DefultContainerGridViewList({
    this.onPressed_onimage,
    this.text,
    this.icon,
    this.onPressed_onIcon,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return InfoWidget(
      builder: (context, deviceinfo) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Card(
            color: AppColors.myGray,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                InkWell(
                  onTap: onPressed_onimage,
                  child: Image.network(
                    image!,
                    loadingBuilder: (BuildContext context, Widget child,
                        ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child; // The image is fully loaded, display it
                      } else {
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      }
                    },
                    errorBuilder: (BuildContext context, Object error,
                        StackTrace? stackTrace) {
                      return Image.asset(
                          "assets/images/failimageLoad.PNG"); // Display the fallback image in case of error
                    },
                    fit: BoxFit.fill,
                    width: deviceinfo.localWidth,
                    height: deviceinfo.localHeight! / 1.4.h,
                  ),
                ),
                Row(
                  textDirection: TextDirection.rtl,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Text(
                        text!,
                        style: TextStyle(
                            color: AppColors.myBlue,
                            fontWeight: FontWeight.bold,
                            fontSize: deviceinfo.localWidth! / 8),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5, right: 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: InkWell(
                            onTap: onPressed_onIcon,
                            child: icon,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
