import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/utils/app_logger.dart';

Future<tz.Location?> statsDeviceTimezone() async {
  try {
    final device = await FlutterTimezone.getLocalTimezone();
    return tz.getLocation(device.identifier);
  } on Exception {
    AppLogger.log('statsDeviceTimezone: device timezone unavailable');
    return null;
  }
}
