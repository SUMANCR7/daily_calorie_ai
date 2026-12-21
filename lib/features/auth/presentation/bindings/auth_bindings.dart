import 'package:daily_calorie_ai/features/auth/data/firebase_auth_data_source.dart';
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository_impl.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/login_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/logout_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/register_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/update_user_profile.dart';
import 'package:daily_calorie_ai/features/auth/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';
import '../../data/firestore_user_data_source.dart';
import '../../domain/usecases/create_user_profile.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../domain/usecases/reset_password.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    //Data Source
    Get.lazyPut<FirebaseAuthDataSource>(() => FirebaseAuthDataSource());

    Get.lazyPut<FirestoreUserDataSource>(
          () => FirestoreUserDataSource(),
    );

    // Repository
    Get.lazyPut<AuthRepository>(
          () => AuthRepositoryImpl(
        Get.find<FirebaseAuthDataSource>(),
        Get.find<FirestoreUserDataSource>(),
      ),
    );
    // Use Cases
    Get.lazyPut(() => RegisterUser(Get.find<AuthRepository>()));
    Get.lazyPut(() => LoginUser(Get.find<AuthRepository>()));
    Get.lazyPut(() => LogoutUser(Get.find<AuthRepository>()));
    Get.lazyPut(() => ResetPassword(Get.find<AuthRepository>()));
    Get.lazyPut(() => CreateUserProfile(Get.find<AuthRepository>()));
    Get.lazyPut(() => GetUserProfile(Get.find<AuthRepository>()));
    Get.lazyPut(() => UpdateUserProfile(Get.find<AuthRepository>()),
    );
    // Container
    Get.lazyPut(
      () => AuthController(
        registerUser: Get.find<RegisterUser>(),
        loginUser: Get.find<LoginUser>(),
        logoutUser: Get.find<LogoutUser>(),
        repository: Get.find<AuthRepository>(),
        resetPasswordUseCase: Get.find<ResetPassword>(),
        createUserProfile: Get.find<CreateUserProfile>(),
        getUserProfileUseCase: Get.find<GetUserProfile>(),
        updateUserProfileUseCase: Get.find<UpdateUserProfile>(),
      ),
    );
  }
}
