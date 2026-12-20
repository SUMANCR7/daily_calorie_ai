import 'package:daily_calorie_ai/features/auth/data/firebase_auth_data_source.dart';
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository_impl.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/login_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/logout_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/register_user.dart';
import 'package:daily_calorie_ai/features/auth/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    //Data Source
    Get.lazyPut<FirebaseAuthDataSource>(() => FirebaseAuthDataSource());
    // Repository
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(Get.find<FirebaseAuthDataSource>()),
    );
    // Use Cases
    Get.lazyPut(() => RegisterUser(Get.find<AuthRepository>()));
    Get.lazyPut(() => LoginUser(Get.find<AuthRepository>()));
    Get.lazyPut(() => LogoutUser(Get.find<AuthRepository>()));
    // Container
    Get.lazyPut(
      () => AuthController(
        registerUser: Get.find<RegisterUser>(),
        loginUser: Get.find<LoginUser>(),
        logoutUser: Get.find<LogoutUser>(),
        repository: Get.find<AuthRepository>(),
      ),
    );
  }
}
