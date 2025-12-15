import 'package:get/get.dart';
import 'package:utercare/app/modules/deteksi/bindings/deteksi_binding.dart';
import 'package:utercare/app/modules/deteksi/views/deteksi_view.dart';
import 'package:utercare/app/modules/latihan/controllers/latihan_controller.dart';
import 'package:utercare/app/modules/latihanrekomendasi/views/latihan_rekomendasi_view.dart';
import 'package:utercare/app/modules/user_activity/bindings/user_activity_binding.dart';
import 'package:utercare/app/modules/user_activity/views/user_activity_view.dart';

import '../modules/articledetails/bindings/articledetails_binding.dart';
import '../modules/articledetails/views/articledetail_view.dart';
import '../modules/articles/bindings/articles_binding.dart';
import '../modules/articles/views/articles_view.dart';
import '../modules/deteksicamera/bindings/deteksicamera_binding.dart';
import '../modules/deteksicamera/views/deteksicamera_view.dart';
import '../modules/editprofile/bindings/editprofile_binding.dart';
import '../modules/editprofile/views/editprofile_view.dart';
import '../modules/forgot_password/bindings/forgot_password_binding.dart';
import '../modules/forgot_password/views/forgot_password_view.dart';
import '../modules/history/bindings/history_binding.dart';
import '../modules/history/views/history_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/latihan/bindings/latihan_binding.dart';
import '../modules/latihan/views/latihan_view.dart';
import '../modules/latihandetails/bindings/latihandetails_binding.dart';
import '../modules/latihandetails/views/latihandetails_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/otp/bindings/otp_binding.dart';
import '../modules/otp/views/otp_view.dart';
import '../modules/otp_verification/bindings/otp_verification_binding.dart';
import '../modules/otp_verification/views/otp_verification_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/register/bindings/register_binding.dart';
import '../modules/register/views/register_view.dart';
import '../modules/reset_password/bindings/reset_password_binding.dart';
import '../modules/reset_password/views/reset_password_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/uterscan/bindings/uterscan_binding.dart';
import '../modules/uterscan/views/uterscan_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: Routes.OTP,
      page: () => OtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: Routes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: Routes.OTP_VERIFICATION,
      page: () => const OtpVerificationView(),
      binding: OtpVerificationBinding(),
    ),
    GetPage(
      name: Routes.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.ARTICLES,
      page: () => ArticlesView(),
      binding: ArticlesBinding(),
    ),
    GetPage(
      name: _Paths.ARTICLEDETAILS,
      page: () => const ArticleDetailsView(),
      binding: ArticledetailsBinding(),
    ),
    GetPage(
      name: _Paths.UTERSCAN,
      page: () => UterscanView(),
      binding: UterscanBinding(),
    ),
    GetPage(
      name: _Paths.DETEKSICAMERA,
      page: () => DeteksiCameraView(),
      binding: DeteksicameraBinding(),
    ),
    GetPage(
      name: _Paths.EDITPROFILE,
      page: () => EditProfileView(),
      binding: EditprofileBinding(),
    ),
    GetPage(
      name: _Paths.OTP_VERIFICATION,
      page: () => const OtpVerificationView(),
      binding: OtpVerificationBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.HISTORY,
      page: () => const HistoryView(),
      binding: HistoryBinding(),
    ),
    GetPage(
      name: _Paths.LATIHAN,
      page: () => LatihanView(),
      binding: LatihanBinding(),
    ),
    GetPage(
      name: _Paths.LATIHANDETAILS,
      page: () => const LatihanDetailsView(),
      binding: LatihandetailsBinding(),
    ),
    GetPage(
      name: Routes.USER_ACTIVITY,
      page: () => const ActivityHistoryView(),
      binding: UserActivityBinding(),
    ),
    GetPage(
      name: Routes.LATIHANREKOMENDASI,
      page: () => LatihanRekomendasiView(),
      binding: BindingsBuilder(() {
        Get.put(LatihanController());
      }),
    ),
    GetPage(
      name: Routes.DETEKSI,
      page: () => const DeteksiView(),
      binding: DeteksiBinding(),
    ),
  ];
}
