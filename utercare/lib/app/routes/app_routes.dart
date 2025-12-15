part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const LOGIN = _Paths.LOGIN;
  static const REGISTER = _Paths.REGISTER;
  static const FORGOT_PASSWORD = _Paths.FORGOT_PASSWORD;
  static const OTP_VERIFICATION = _Paths.OTP_VERIFICATION;
  static const RESET_PASSWORD = _Paths.RESET_PASSWORD;
  static const HOME = _Paths.HOME;
  static const PROFILE = _Paths.PROFILE;
  static const ARTICLES = _Paths.ARTICLES;
  static const ARTICLEDETAILS = _Paths.ARTICLEDETAILS;
  static const UTERSCAN = _Paths.UTERSCAN;
  static const DETEKSICAMERA = _Paths.DETEKSICAMERA;
  static const EDITPROFILE = _Paths.EDITPROFILE;
  static const OTP = _Paths.OTP;
  static const HISTORY = _Paths.HISTORY;
  static const LATIHAN = _Paths.LATIHAN;
  static const LATIHANDETAILS = _Paths.LATIHANDETAILS;
  static const LATIHANREKOMENDASI = _Paths.LATIHANREKOMENDASI;
  static const USER_ACTIVITY = _Paths.USER_ACTIVITY;
  static const DETEKSI = _Paths.DETEKSI;
}

abstract class _Paths {
  _Paths._();
  static const LATIHANREKOMENDASI = '/latihan-rekomendasi';
  static const SPLASH = '/splash';
  static const DETEKSI = '/deteksi';
  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const OTP = '/otp';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const OTP_VERIFICATION = '/otp-verification';
  static const RESET_PASSWORD = '/reset-password';
  static const HOME = '/home';
  static const PROFILE = '/profile';
  static const ARTICLES = '/articles';
  static const ARTICLEDETAILS = '/articledetails';
  static const UTERSCAN = '/uterscan';
  static const DETEKSICAMERA = '/deteksicamera';
  static const EDITPROFILE = '/editprofile';
  static const HISTORY = '/history';
  static const LATIHAN = '/latihan';
  static const LATIHANDETAILS = '/latihandetails';
  static const USER_ACTIVITY = '/user-activity';
}
