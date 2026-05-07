import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part '../bloc/auth_bloc.freezed.dart';


class LoginBloc extends Bloc<LoginEvent, LoginState> {
  // 1. Definisikan variabel datasource
  final AuthRemoteDatasource datasource;

  // 2. Terima datasource melalui constructor (Inilah yang memperbaiki error di main.dart)
  LoginBloc(this.datasource) : super(const _Initial()) {

    on<_Login>((event, emit) async {
      emit(const _Loading());

      final requestModel = AuthRequestModel(
        email: event.email,
        password: event.password,
      );

      // 3. Gunakan 'datasource' yang sudah di-inject, bukan membuat baru
      final response = await datasource.login(requestModel);

      response.fold(
        (error) => emit(_Error(error)),
        (data) {
          // Data user & token sudah otomatis tersimpan di SharedPreferences 
          // karena logika tersebut sudah ada di dalam AuthRemoteDatasource
          emit(_Loaded(data));
        },
      );
    });


  }
}