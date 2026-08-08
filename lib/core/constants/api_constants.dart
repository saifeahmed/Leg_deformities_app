/// Detection API endpoints.
///
/// NOTE: these were hardcoded as literal IPs in the original
/// `acl_detect.dart` / `leg_def_detect.dart` (`192.168.1.20`), which is
/// almost certainly your dev machine's LAN IP and will need to change
/// per environment. Update these two values (or better, load them from
/// a build-time --dart-define / .env) rather than editing screen code.
class ApiConstants {
  const ApiConstants._();

  static final Uri legDeformityEndpoint =
      Uri.parse('http://192.168.1.20:5001/predict');

  static final Uri aclEndpoint = Uri.parse('http://192.168.1.20:5000/predict');
}
