import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../core/constants/routes.dart';
import '../../../core/utils/snackbar.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/cutom_textfield_pass.dart';
import '../cubit/register_cubit.dart';
import '../cubit/register_state.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});
  static const id = Routes.register;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterCubit(
        authRepository: context.read<AuthRepository>(),
        userRepository: context.read<UserRepository>(),
      ),
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  String? email;
  String? name;
  String? password;
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state.status == RegisterStatus.success) {
          Navigator.pushReplacementNamed(context, Routes.login);
        } else if (state.status == RegisterStatus.failure) {
          showmessage(context, state.errorMessage ?? 'There was an error.');
        }
      },
      child: BlocBuilder<RegisterCubit, RegisterState>(
        builder: (context, state) {
          return ModalProgressHUD(
            inAsyncCall: state.isLoading,
            child: Scaffold(
              backgroundColor: const Color(0xfffff6e4),
              body: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/registerbackgr.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Form(
                    key: formkey,
                    child: ListView(
                      children: [
                        const Spacer(flex: 3),
                        Image.asset('assets/register.png', height: 350),
                        const Spacer(flex: 3),
                        const SizedBox(height: 1),
                        const Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 35),
                              child: Text(
                                'SIGNUP',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 23,
                                ),
                              ),
                            ),
                          ],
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
                          child: CustomTextfieldpass(
                            onchange: (data) => name = data,
                            hint: 'Name',
                          ),
                        ),
                        const SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: CuostmBouttn(
                            text: 'Register',
                            ontab: () {
                              if (formkey.currentState!.validate()) {
                                context.read<RegisterCubit>().register(
                                      email: email!,
                                      password: password!,
                                      name: name ?? '',
                                    );
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('already have an account?',
                                style: TextStyle(color: Colors.black)),
                            GestureDetector(
                              onTap: () => Navigator.pushReplacementNamed(
                                  context, Routes.login),
                              child: const Text(
                                ' login',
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
