import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/utils/image.dart';
import 'package:flutter_nti/core/widget/awes_dialog.dart';
import 'package:flutter_nti/feature/auth/cubit/LoginCubit/loginCubit.dart';
import 'package:flutter_nti/feature/auth/cubit/LoginCubit/login_state.dart';
import 'package:flutter_nti/feature/home/cubit/home_cubit.dart';
import 'package:flutter_nti/feature/home/cubit/home_state.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: state is GetUserSuccess
                  ? Column(
                      children: [
                        const SizedBox(height: 20),

                        Center(
                          child: CircleAvatar(
                            radius: 60,
                            backgroundImage: AssetImage(Appimage.menna),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          "${state.user.name}",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "${state.user.email}",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),

                        const SizedBox(height: 30),

                        Divider(color: Colors.grey[300], thickness: 1),

                        const SizedBox(height: 30),
                        BlocConsumer<HomeCubit, HomeState>(
                          listener: (context, state) {
                            if (state is SignOutSuccess) {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                "login",
                                (route) => false,
                              );
                            } else if (state is SignOutError) {
                              Message(
                                context,
                                "Error",
                                "Field To SignOut Try Again!",
                              );
                            }
                          },
                          builder: (context, state) {
                            return SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  context.read<HomeCubit>().signOut();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.baseColor,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  "Log Out",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 20),
                        Text("This Account Created At"),
                        Text("${state.user.createdAt}"),
                      ],
                    )
                  : Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }
}
