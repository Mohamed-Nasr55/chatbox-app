import 'package:chatbox/auth/view_model/auth_states.dart';
import 'package:chatbox/models/user_model.dart';
import 'package:chatbox/widgets/database_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthViewModel extends Cubit<AuthStates> {
  AuthViewModel() : super(AuthInitial());

  UserModel? currentUser;

  Future<void> login({required String email, required String password}) async {
    emit(LoginLoadingState());
    try {
      currentUser = await DataBaseUtils.login(email: email, password: password);

      emit(LoginSuccess());
    } catch (error) {
      emit(LoginError(error.toString()));
    }
    // .then((user) {
    //   updateUser(user);
    // })
    // .catchError((error) {
    //   if (error is FirebaseAuthException && error.message != null) {
    //     Fluttertoast.showToast(
    //       msg: error.message!,
    //       toastLength: Toast.LENGTH_SHORT,
    //     );
    //   } else {
    //     Fluttertoast.showToast(
    //       msg: 'Something went wrong',
    //       toastLength: Toast.LENGTH_SHORT,
    //     );
    //   }
    // });
  }
}
