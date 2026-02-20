abstract class MorphemeEndpoints {
  static Uri _createUriBaseUrl(String path) =>
      Uri.parse('${const String.fromEnvironment('BASE_URL')}$path');

  static Uri login = _createUriBaseUrl('/api/v1/auth/login');
  static Uri register = _createUriBaseUrl('/api/v1/auth/register');
  static Uri profile = _createUriBaseUrl('/api/v1/auth/me');
  static Uri updateProfile = _createUriBaseUrl('/api/v1/auth/me');
  static Uri listCompany = _createUriBaseUrl('/api/v1/companies');
  static Uri detailCompany(String id) =>
      _createUriBaseUrl('/api/v1/companies/:id'.replaceAll(':id', id));
  static Uri attendanceCheckIn = _createUriBaseUrl(
    '/api/v1/attendance/check-in',
  );
  static Uri attendanceCheckOut = _createUriBaseUrl(
    '/api/v1/attendance/check-out',
  );
  static Uri attendanceToday = _createUriBaseUrl('/api/v1/attendance/today');
  static Uri attendanceHistory = _createUriBaseUrl(
    '/api/v1/attendance/history',
  );
  static Uri uploadFile = _createUriBaseUrl('/api/v1/utils/upload');
}
