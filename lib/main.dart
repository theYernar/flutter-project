import 'dart:async';

import 'package:sartoria/src/core/utils/refined_logger.dart';
import 'package:sartoria/src/feature/app/logic/app_runner.dart';

void main() {
  runZonedGuarded(() => const AppRunner().initializeAndRun(), logger.logZoneError);
}
