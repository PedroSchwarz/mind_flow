import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:mindflow/app/storage/secure_storage.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:rxdart/rxdart.dart';
import 'package:uuid/uuid.dart';

/// Owns the local user: persisted as JSON in [SecureStorage] and exposed as a
/// [ValueStream] so new listeners get the current user right away.
class UserRepository {
  UserRepository({required SecureStorage storage, Uuid uuid = const Uuid()})
    : _storage = storage,
      _uuid = uuid;

  final SecureStorage _storage;
  final Uuid _uuid;
  final BehaviorSubject<User?> _user = BehaviorSubject.seeded(null);

  ValueStream<User?> get user => _user.stream;

  User? get currentUser => _user.value;

  /// Reads the stored user. Returns `null` when none was saved, or when the
  /// stored value can't be decoded (it's deleted so onboarding starts over).
  Future<User?> load() async {
    final String? raw = await _storage.read(.user);
    User? user;
    if (raw != null) {
      try {
        user = User.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      } on Object catch (e, st) {
        log(
          'Stored user is unreadable, deleting',
          error: e,
          stackTrace: st,
          name: 'UserRepository',
        );
        await _storage.delete(.user);
      }
    }
    _set(user);
    return user;
  }

  /// Creates the user with a new UUID and stores it.
  Future<User> create({
    required String username,
    required Set<UserInterest> interests,
  }) async {
    final user = User(
      id: _uuid.v4(),
      username: username.trim(),
      interests: interests,
    );
    await _storage.write(.user, jsonEncode(user.toJson()));
    _set(user);
    return user;
  }

  /// Changes the current user's username and/or interests, keeping its id.
  /// Fields left `null` keep their value.
  Future<User> update({String? username, Set<UserInterest>? interests}) async {
    final User? current = currentUser;
    if (current == null) {
      throw StateError('There is no user to update.');
    }
    final User user = current.copyWith(
      username: username?.trim() ?? current.username,
      interests: interests ?? current.interests,
    );
    await _storage.write(.user, jsonEncode(user.toJson()));
    _set(user);
    return user;
  }

  Future<void> clear() async {
    await _storage.delete(.user);
    _set(null);
  }

  Future<void> dispose() => _user.close();

  void _set(User? user) {
    if (_user.isClosed) return;
    _user.add(user);
  }
}
