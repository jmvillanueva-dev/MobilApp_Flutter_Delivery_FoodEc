import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  // Método auxiliar para convertir datos crudos a Entity
  Future<UserEntity> _buildUserEntity(String userId, String email) async {
    // 1. Buscamos los datos extra (puntos, nivel) en la DB
    final profileData = await remoteDataSource.getUserProfile(userId);

    return UserEntity(
      id: userId,
      email: email,
      name: profileData['nombre'] ?? 'Usuario',
      points: profileData['puntos'] ?? 0,
      levelName: profileData['nombre_nivel'] ?? 'Novato',
    );
  }

  @override
  Future<UserEntity> signIn(String email, String password) async {
    final user = await remoteDataSource.signIn(email, password);
    return _buildUserEntity(user.id, user.email!);
  }

  @override
  Future<UserEntity> signUp(String email, String password, String name) async {
    final user = await remoteDataSource.signUp(email, password, name);
    // Esperamos un poco para que el Trigger de base de datos se ejecute
    await Future.delayed(const Duration(seconds: 1));
    return _buildUserEntity(user.id, user.email!);
  }

  @override
  Future<void> signOut() async {
    await remoteDataSource.signOut();
  }

  @override
  Future<void> resetPassword(String email) async {
    await remoteDataSource.resetPassword(email);
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final user = remoteDataSource.getCurrentSupabaseUser();
    if (user == null) return null;
    return _buildUserEntity(user.id, user.email!);
  }
}
