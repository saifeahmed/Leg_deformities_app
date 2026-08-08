import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../core/constants/routes.dart';
import '../../../core/utils/snackbar.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/cutom_textfield_pass.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const id = Routes.login;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(authRepository: context.read<AuthRepository>()),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  String? email;
  String? password;
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state.status == LoginStatus.success) {
          Navigator.pushNamedAndRemoveUntil(
              context, Routes.home, (route) => false);
        } else if (state.status == LoginStatus.failure) {
          showmessage(context, state.errorMessage ?? 'There was an error.');
        }
      },
      child: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          return ModalProgressHUD(
            inAsyncCall: state.isLoading,
            child: Scaffold(
              backgroundColor: Colors.white,
              body: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/assetsbackground.png.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Form(
                    key: formkey,
                    child: ListView(
                      children: [
                        const Spacer(flex: 1),
                        Image.asset('assets/login_photo.png', height: 350),
                        const Spacer(flex: 3),
                        const SizedBox(height: 1),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 35),
                          child: Row(
                            children: [
                              Text(
                                'LOGIN',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 23,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: CustomTextfield(
                            onchange: (data) => email = data,
                            hint: 'Email',
                          ),
                        ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: CustomTextfieldpass(
                            onchange: (data) => password = data,
                            hint: 'Password',
                          ),
                        ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: CuostmBouttn(
                            text: 'Login',
                            ontab: () {
                              if (formkey.currentState!.validate()) {
                                context.read<LoginCubit>().login(
                                      email: email!,
                                      password: password!,
                                    );
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("don't have an account?",
                                style: TextStyle(color: Colors.black)),
                            GestureDetector(
                              onTap: () => Navigator.pushReplacementNamed(
                                  context, Routes.register),
                              child: const Text(
                                ' Register',
                                style: TextStyle(
                                    color: Color.fromARGB(255, 111, 182, 240)),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(flex: 3),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
