/// Named routes, centralized instead of one `static String id` per
/// screen class scattered across files.
class Routes {
  const Routes._();

  static const welcome = '/welcome';
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const profile = '/profile';
  static const history = '/history';
  static const legDefDetect = '/detect/leg-deformity';
  static const aclDetect = '/detect/acl';
  static const information = '/information';
  static const practice = '/practice';
}
