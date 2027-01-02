
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> login({
    required String employeeId,
    required String password,
  }) async {
    emit(LoginLoading());

    try {
      final snapshot = await FirebaseFirestore.instance
    .collection('Employee')
    .where('id', isEqualTo: employeeId)
    .limit(1)
    .get(const GetOptions(source: Source.server));

      if (snapshot.docs.isEmpty) {
        emit(LoginFailure('رقم الموظف غير موجود'));
        return;
      }

      final employeeData = snapshot.docs.first.data();

      if (employeeData['password'] != password) {
        emit(LoginFailure('الباسورد غير صحيح'));
        return;
      }

      final preferences = await SharedPreferences.getInstance();

      await preferences.setString('employeeId', employeeId);
      User.employeeId = employeeId;

      emit(LoginSuccess());
    } catch (e) {
  if (e is FirebaseException && e.code == 'unavailable') {
    emit(LoginFailure('No internet connection!'));
  } else {
    emit(LoginFailure('Error occurred!'));
  }
}
  }
}
