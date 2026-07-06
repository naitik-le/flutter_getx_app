import 'package:flutter_getx_app/core/network/api_endpoints.dart';
import 'package:flutter_getx_app/core/network/dio_client.dart';
import 'package:flutter_getx_app/features/profile/data/models/user_model.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController with StateMixin<UserModel> {
  final DioClient _dioClient;

  ProfileController(this._dioClient);

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    change(null, status: RxStatus.loading());
    final result = await _dioClient.get(ApiEndpoints.profile);
    result.when(
      onSuccess: (data) {
        if (data is Map<String, dynamic>) {
          final user = UserModel.fromJson(data);
          change(user, status: RxStatus.success());
        } else {
          change(null, status: RxStatus.error('Unexpected response format'));
        }
      },
      onFailure: (failure) {
        change(null, status: RxStatus.error(failure.message));
      },
    );
  }
}
