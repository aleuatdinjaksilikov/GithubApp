import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:github_mobile/core/core.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Center(child: SvgPicture.asset(AppConsts.appLogo)),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingMedium),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedGeneralBtn(
                      bgColor: AppColors.black,
                      onPressed: () {
                        context.go(Routes.home.path);
                      },
                      child: Text(
                        AppConsts.signUpToGitHubEN,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: AppDimensions.fontSize16,
                        ),
                      ),
                    ),
                  ),
                  Text(AppConsts.useYourAccToSignInEN),
                  SizedBox(height: AppDimensions.paddingLarge),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedGeneralBtn(
                      onPressed: (){},
                      child: Text(AppConsts.signInWGitEnterpriseEN,style: TextStyle(fontSize: AppDimensions.fontSize16,color: AppColors.black),),
                    ),
                  ),
                  SizedBox(height: AppDimensions.padding10,),
                  Text(AppConsts.loginLongText1EN,textAlign: TextAlign.center,),
                  SizedBox(height: AppDimensions.padding10,),
                  Text(AppConsts.loginText2EN)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
