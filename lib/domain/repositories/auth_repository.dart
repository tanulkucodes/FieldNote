import 'package:fieldnote/core/utils/result.dart';
import 'package:fieldnote/domain/entities/user_profile.dart';

abstract class AuthRepository {
  Future<Result<UserProfile>> signInWithEmail(String email, String password);
  
  Future<Result<UserProfile>> signUpWithEmail(String email, String password);
  
  Future<Result<void>> signOut();
  
  Future<Result<UserProfile?>> getCurrentUser();
  
  Stream<UserProfile?> watchAuthState();
}
