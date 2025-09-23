import 'package:flutter/cupertino.dart';

import '../functions/get_deviceType.dart';
import '../models/device_info.dart';

class InfoWidget extends StatelessWidget {

  final Widget Function(BuildContext context,DeviceInfo deviceInfo) ?builder;

  const InfoWidget({key,  this.builder});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context,constrains)
        {
          var mediaQueryData=MediaQuery.of(context);
          var deviceinfo=DeviceInfo(
            orientation: mediaQueryData.orientation,
            deviceType: getDeviceType(mediaQueryData),
            screenWidth: mediaQueryData.size.width,
            screenHeight: mediaQueryData.size.height,
            localHeight:constrains.maxHeight,
            localWidth: constrains.maxHeight,
          );
          return builder!(context,deviceinfo);
        }
    );
  }
}
