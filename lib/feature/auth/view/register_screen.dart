import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/helper/TextEditingController.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/utils/icons.dart';
import 'package:flutter_nti/core/widget/awes_dialog.dart';
import 'package:flutter_nti/core/widget/mybutton.dart';
import 'package:flutter_nti/core/widget/textFormField.dart';
import 'package:flutter_nti/feature/auth/cubit/RegisterCubit/register_cubit.dart';
import 'package:flutter_nti/feature/auth/cubit/RegisterCubit/register_state.dart';
import 'package:flutter_nti/feature/home/cubit/home_cubit.dart';
import 'package:flutter_svg/svg.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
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
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed("login");
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: AppColor.backcontainer,
                      borderRadius: BorderRadius.circular(45),
                    ),
                    child: Icon(
                      Icons.arrow_back_sharp,
                      color: AppColor.blackTextColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: AppColor.blackTextColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 150),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Column(
                  children: [
                    MyTextFormField(
                      controller: MyTextEditingController.username,
                      labelText: "Username",
                    ),
                    SizedBox(height: 20),
                    MyTextFormField(
                      controller: MyTextEditingController.registerEmail,
                      labelText: "Email Address",
                    ),
                    SizedBox(height: 20),
                    BlocBuilder<RegisterCubit, RegisterState>(
                      builder: (context, state) {
                        final cubit = RegisterCubit.get(context);
                        return MyTextFormField(
                          obscureText: cubit.isPasswordObscure,
                          controller: MyTextEditingController.registerPassword,
                          labelText: "Password",
                          suffixIcon: IconButton(
                            onPressed: () {
                              context.read<RegisterCubit>().changePassword();
                            },
                            icon: cubit.isPasswordObscure
                                ? SvgPicture.asset(Appicons.lock)
                                : SvgPicture.asset(Appicons.unlock),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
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
              SizedBox(height: 90),
              BlocConsumer<RegisterCubit, RegisterState>(
                listener: (context, state) async {
                  if (state is RegisterSuccessState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Success"),
                        backgroundColor: AppColor.greenColor,
                      ),
                    );

                    await context.read<HomeCubit>().uploadProductToCollection();
                    Navigator.of(context).pushReplacementNamed("mains");
                  }
                  if (state is RegisterErrorState) {
                    Message(context, "Error", state.errorMessage!);
                  }
                },
                builder: (context, state) {
                  return state is RegisterLoadingState
                      ? Center(child: CircularProgressIndicator())
                      : MyButton(
                          onPressed: () {
                            context.read<RegisterCubit>().register(
                              email: MyTextEditingController.registerEmail.text,
                              password:
                                  MyTextEditingController.registerPassword.text,
                              name: MyTextEditingController.username.text,
                            );
                          },
                          text: "Sign Up",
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
