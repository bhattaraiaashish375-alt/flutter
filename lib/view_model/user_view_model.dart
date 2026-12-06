import 'package:ai39a/model/user_model.dart';
import 'package:ai39a/repository/user_repo.dart';
import 'package:ai39a/repository/user_repo_impl.dart';
import 'package:flutter/foundation.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo _userRepo;

  UserViewModel({UserRepo? userRepo}) : _userRepo = userRepo ?? UserRepoImpl();

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  void setErrorMessage(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  UserModel? _users;
  UserModel? get users => _users;

  List<UserModel>? _allUser;
  List<UserModel>? get allUser => _allUser;

  Future<void> getUserById(String id) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final data = await _userRepo.getUserById(id);
      _users = data;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      _users = null;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllUser() async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final data = await _userRepo.getAllUser();
      _allUser = data;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      _allUser = null;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.login(email, password);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(
    String email,
    String password,
    String name,
    String address,
    String contact,
  ) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      String uid = await _userRepo.register(email, password);
      UserModel user = UserModel(
        id: uid,
        email: email,
        name: name,
        address: address,
        contact: contact,
      );
      await _userRepo.addUser(uid, user);
      _users = user;
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<void> editProfile(String id, UserModel model) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.editProfile(id, model);
      if (_users?.id == id) {
        _users = model;
      }
    } on Exception catch (e) {
      setErrorMessage(e.toString());
    } finally {
      setLoading(false);
    }
  }

  Future<void> deleteUser(String id) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.deleteUser(id);
      _allUser?.removeWhere((user) => user.id == id);
      if (_users?.id == id) {
        _users = null;
      }
    } on Exception catch (e) {
      setErrorMessage(e.toString());
    } finally {
      setLoading(false);
    }
  }

  Future<void> forgetPassword(String email) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.forgetPassword(email);
    } on Exception catch (e) {
      setErrorMessage(e.toString());
    } finally {
      setLoading(false);
    }
  }

  Future<void> logout() async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.logout();
      _users = null;
      _allUser = null;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
    } finally {
      setLoading(false);
    }
  }
}
