import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:se7ety/features/auth/data/models/user_type_enum.dart';
import 'package:se7ety/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  Future<void> login() async {
    emit(AuthLoadingState());
    try {
      var credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      var user = credential.user;
      UserTypeEnum userType = UserTypeEnum.fromValue(user?.photoURL ?? '');
      emit(AuthSuccessState(userType));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(AuthErrorState(message: 'هذا المستخدم غير موجود'));
      } else if (e.code == 'wrong-password') {
        emit(AuthErrorState(message: 'كلمة المرور غير صحيحة'));
      } else {
        emit(AuthErrorState(message: 'حدث خطأ ما'));
      }
    } catch (e) {
      emit(AuthErrorState(message: 'حدث خطأ ما'));
    }
  }

  Future<void> register({required UserTypeEnum userType}) async {
    emit(AuthLoadingState());
    try {
      var credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          );
      var user = credential.user;
      await user?.updateDisplayName(nameController.text);
      emit(AuthSuccessState(userType));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        emit(AuthErrorState(message: 'كلمة المرور ضعيفة'));
      } else if (e.code == 'email-already-in-use') {
        emit(AuthErrorState(message: 'البريد الألكتروني مستخدم مسبقا'));
      } else {
        emit(AuthErrorState(message: 'حدث خطأ ما'));
      }
    } catch (e) {
      // log(e.toString());
      emit(AuthErrorState(message: 'حدث خطأ ما'));
    }
  }
}
