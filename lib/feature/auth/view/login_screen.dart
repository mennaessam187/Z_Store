import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/helper/TextEditingController.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/utils/icons.dart';
import 'package:flutter_nti/core/widget/awes_dialog.dart';
import 'package:flutter_nti/core/widget/circle_container.dart';
import 'package:flutter_nti/core/widget/mybutton.dart';
import 'package:flutter_nti/core/widget/textFormField.dart';
import 'package:flutter_nti/feature/auth/cubit/LoginCubit/loginCubit.dart';
import 'package:flutter_nti/feature/auth/cubit/LoginCubit/login_state.dart';
import 'package:flutter_nti/feature/home/view/home_screen.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<LoginScreen> {
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 45),

              MyContainer(
                onTap: () {
                  Navigator.of(context).pushNamed("register");
                },
                children: Icon(
                  Icons.arrow_back_sharp,
                  color: AppColor.blackTextColor,
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        "Welcome",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: AppColor.blackTextColor,
                        ),
                      ),
                      Text(
                        "Please enter your data to continue",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: AppColor.greuTextColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 150),

              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Column(
                  children: [
                    MyTextFormField(
                      controller: MyTextEditingController.loginEmail,
                      labelText: "Email Address",
                    ),
                    SizedBox(height: 20),
                    BlocBuilder<LoginCubit, LoginState>(
                      builder: (context, state) {
                        bool isObs = true;
                        if (state is UpdatePassword) {
                          isObs = state.initialValue;
                        }
                        return MyTextFormField(
                          obscureText: isObs,
                          controller: MyTextEditingController.loginPassword,
                          labelText: "Password",
                          suffixIcon: IconButton(
                            onPressed: () {
                              context.read<LoginCubit>().changePassword(isObs);
                            },
                            icon: isObs
                                ? SvgPicture.asset(Appicons.lock)
                                : SvgPicture.asset(Appicons.unlock),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              BlocConsumer<LoginCubit, LoginState>(
                listener: (context, state) {
                  if (state is ForgetPasswordSucessState) {
                    Message(
                      context,
                      "Hint",
                      "Password reset email sent to ${MyTextEditingController.loginEmail.text}",
                    );
                  } else if (state is ForgetPassworderorrState) {
                    Message(context, "Error", "Error: ${state.errorMessage}");
                  }
                },
                builder: (context, state) {
                  return InkWell(
                    onTap: () {
                      context.read<LoginCubit>().forgetPasswordd();
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 30,
                        bottom: 30,
                        right: 20,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Forgot password?",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              color: AppColor.redColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Remember me",
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColor.blackTextColor,
                      ),
                    ),
                    Switch(
                      value: rememberMe,
                      activeColor: AppColor.greenColor,
                      onChanged: (val) {
                        setState(() {
                          rememberMe = val;
                        });
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15, bottom: 25),
                child: Column(
                  children: [
                    Text(
                      "By connecting your account confirm that you agree ",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColor.greuTextColor,
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "with our ",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: AppColor.greuTextColor,
                          ),
                        ),
                        Text(
                          "Term and Condition ",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: AppColor.blackTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              BlocConsumer<LoginCubit, LoginState>(
                listener: (context, state) {
                  if (state is LoginSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Success"),
                        backgroundColor: AppColor.greenColor,
                      ),
                    );
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  }
                  if (state is LoginErrorState) {
                    Message(context, "Error", state.errorMessage!);
                  }
                },
                builder: (context, state) {
                  return state is LoginLoadingState
                      ? Center(child: CircularProgressIndicator())
                      : MyButton(
                          onPressed: () {
                            context.read<LoginCubit>().login(
                              email: MyTextEditingController.loginEmail.text,
                              password:
                                  MyTextEditingController.loginPassword.text,
                            );
                          },
                          text: "Login",
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
