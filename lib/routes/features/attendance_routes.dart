import 'package:go_router/go_router.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_routes.dart';
import 'package:morpheme_flutter_lite/core/global_variable.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/pages/verify_attendance_page.dart';
import 'package:morpheme_flutter_lite/routes/helper/helper_routes.dart';

List<RouteBase> attendanceRoutes = [
  GoRoute(
    parentNavigatorKey: rootNavigatorKey,
    name: ConstantRoutes.verifyAttendance,
    path: joinRoutes([ConstantRoutes.verifyAttendance]),
    builder: (context, state) => const VerifyAttendancePage(),
  ),
];
