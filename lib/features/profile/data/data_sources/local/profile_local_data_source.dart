import 'package:aqar/core/errors/exceptions.dart';
import 'package:aqar/features/profile/data/models/user_model.dart';
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class ProfileLocalDataSource {
  Future<Unit> cachedProfileData(UserModel user);

  Future<Unit> clearCacheProfileData();

  Future<UserModel> getCachedProfileData();
}

class ProfileLocalDataSourceWithSharedPreferences
    implements ProfileLocalDataSource {
  @override
  Future<Unit> cachedProfileData(UserModel user) async {
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      sharedPreferences.setInt('userId', user.user.id);
      sharedPreferences.setString('token', user.user.token!);
      sharedPreferences.setString('email', user.user.email);
      return Future.value(unit);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<Unit> clearCacheProfileData() async {
    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      sharedPreferences.remove('token');
      return Future.value(unit);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<UserModel> getCachedProfileData() {
    // TODO: implement getCachedProfileData
    throw UnimplementedError();
  }
}
