import 'package:daily_calorie_ai/features/auth/data/firebase_auth_data_source.dart';
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:daily_calorie_ai/features/auth/domain/repositories/auth_repository_impl.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/login_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/logout_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/register_user.dart';
import 'package:daily_calorie_ai/features/auth/domain/usecases/update_user_profile.dart';
import 'package:daily_calorie_ai/features/auth/presentation/controllers/auth_controller.dart';
import 'package:get/get.dart';

//import '../../../profile/data/datasources/cloudinary_data_source.dart';
import '../../../food_analysis/data/datasources/gemini_data_source.dart';
import '../../../food_analysis/data/datasources/image_picker_data_source.dart';
import '../../../food_analysis/presentation/controllers/food_analysis_controller.dart';
import '../../../food_analysis/presentation/controllers/gemini_test_controller.dart';
import '../../../food_analysis/presentation/controllers/image_picker_controller.dart';
import '../../../food_diary/data/datasources/food_diary_data_source.dart';
import '../../../food_diary/domain/repositories/food_diary_repository.dart';
import '../../../food_diary/domain/repositories/food_diary_repository_impl.dart';
import '../../../food_diary/domain/usecases/add_food.dart';
import '../../../food_diary/domain/usecases/delete_food.dart';
import '../../../food_diary/domain/usecases/get_food_entries.dart';
import '../../../food_diary/domain/usecases/update_food.dart';
import '../../../food_diary/presentation/controllers/food_diary_controller.dart';
import '../../../profile/data/datasources/cloudinary_data_source.dart';
import '../../data/firestore_user_data_source.dart';
import '../../domain/usecases/create_user_profile.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../domain/usecases/remove_profile_photo.dart';
import '../../domain/usecases/reset_password.dart';
import '../../domain/usecases/save_calorie_goal.dart';
import '../../domain/usecases/update_profile_photo.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    //Data Source
    Get.lazyPut<FirebaseAuthDataSource>(() => FirebaseAuthDataSource());

    // Firestore
    Get.lazyPut<FirestoreUserDataSource>(() => FirestoreUserDataSource());

    // Cloudinary
    Get.lazyPut<CloudinaryDataSource>(() => CloudinaryDataSource());

    // Repository
    Get.lazyPut<AuthRepository>(
      () => AuthRepositoryImpl(
        Get.find<FirebaseAuthDataSource>(),
        Get.find<FirestoreUserDataSource>(),
      ),
    );

    // Food Diary Dependencies
    Get.lazyPut<FoodDiaryDataSource>(() => FoodDiaryDataSource());

    Get.lazyPut<FoodDiaryRepository>(
      () =>
          FoodDiaryRepositoryImpl(dataSource: Get.find<FoodDiaryDataSource>()),
    );

    Get.lazyPut<AddFood>(
      () => AddFood(repository: Get.find<FoodDiaryRepository>()),
    );

    Get.lazyPut<GetFoodEntries>(
      () => GetFoodEntries(repository: Get.find<FoodDiaryRepository>()),
    );

    Get.lazyPut<DeleteFood>(
          () => DeleteFood(
        repository: Get.find<FoodDiaryRepository>(),
      ),
    );

    Get.lazyPut<UpdateFood>(
          () => UpdateFood(
        repository: Get.find<FoodDiaryRepository>(),
      ),
    );

    Get.lazyPut<GeminiDataSource>(
          () => GeminiDataSource(),
      fenix: true,
    );

    Get.lazyPut<GeminiTestController>(
          () => GeminiTestController(
        Get.find<GeminiDataSource>(),
      ),
    );

    Get.lazyPut<ImagePickerDataSource>(
          () => ImagePickerDataSource(),
      fenix: true,
    );

    Get.lazyPut<FoodImagePickerController>(
          () => FoodImagePickerController(
        Get.find<ImagePickerDataSource>(),
      ),
      fenix: true,
    );

    Get.lazyPut<FoodAnalysisController>(
          () => FoodAnalysisController(
        Get.find<GeminiDataSource>(),
        Get.find<FoodImagePickerController>(),
      ),
      fenix: true,
    );






    Get.lazyPut<FoodDiaryController>(
      () => FoodDiaryController(
        addFoodUseCase: Get.find<AddFood>(),
        getFoodEntriesUseCase: Get.find<GetFoodEntries>(),
        authRepository: Get.find<AuthRepository>(),
        deleteFoodUseCase: Get.find<DeleteFood>(),
        updateFoodUseCase: Get.find<UpdateFood>(),
      ),
    );

    // Use Cases
    Get.lazyPut(() => RegisterUser(Get.find<AuthRepository>()));
    Get.lazyPut(() => LoginUser(Get.find<AuthRepository>()));
    Get.lazyPut(() => LogoutUser(Get.find<AuthRepository>()));
    Get.lazyPut(() => ResetPassword(Get.find<AuthRepository>()));
    Get.lazyPut(() => CreateUserProfile(Get.find<AuthRepository>()));
    Get.lazyPut(() => GetUserProfile(Get.find<AuthRepository>()));
    Get.lazyPut(() => UpdateUserProfile(Get.find<AuthRepository>()));
    Get.lazyPut<UpdateProfilePhoto>(
      () => UpdateProfilePhoto(Get.find<AuthRepository>()),
    );
    Get.lazyPut<RemoveProfilePhoto>(
      () => RemoveProfilePhoto(Get.find<AuthRepository>()),
    );
    Get.lazyPut<SaveCalorieGoal>(
          () => SaveCalorieGoal(Get.find<AuthRepository>()),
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
        updateProfilePhotoUseCase: Get.find<UpdateProfilePhoto>(),
        cloudinaryDataSource: Get.find<CloudinaryDataSource>(),
        removeProfilePhotoUseCase: Get.find<RemoveProfilePhoto>(),
        saveCalorieGoalUseCase: Get.find<SaveCalorieGoal>(),
      ),
    );
  }
}
