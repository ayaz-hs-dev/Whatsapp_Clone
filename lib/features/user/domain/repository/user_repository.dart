import 'package:wapp/features/user/domain/entities/contact_entity.dart';
import 'package:wapp/features/user/domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<String> getCurrentUID();

  Future<bool> isSignIn();

  Future<void> verifyPhoneNumber(String phoneNumber);
  Future<void> signInWithPhoneNumber(String smsPinCode);

  Future<void> signOut();
  Future<void> createUser(UserEntity user);
  Future<void> updateUser(UserEntity user);
  Stream<List<UserEntity>> getAllUsers();
  Stream<List<UserEntity>> getSingleUser(String uid);

  Future<List<ContactEntity>> getDeviceNumber();
}
