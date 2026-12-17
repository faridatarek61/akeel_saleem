import 'package:akel_saleem/core/hive_storage/hive_token.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../utils/routes/app_routes.dart';


class OnBoardingCustom extends StatelessWidget {
 final String? image;
 final String ?title1;
  final String ?title2;
 final String ?buttonText;
  final void Function()? onTap;
 final bool showSkip;

  const OnBoardingCustom( {super.key, this.onTap,this.image, this.title1, this.title2, this.buttonText, this.showSkip = false,});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [

          SizedBox(height: 80,),
          Image.asset(image!,width: 200,),
          SizedBox(height: 40,),
          Text(title1!,style: AppTextStyles.font16W700black1A(),),
          SizedBox(height: 10,),
          Text(title2!,textAlign: TextAlign.center
            ,),
          SizedBox(height: 80,),
          CustomButton(
            onPressed: (){}
            ,child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
            Expanded(
                child: Center(child: Text(buttonText!,style: AppTextStyles.font14W800whiteFF(fontSize:16),))),

                InkWell(
                onTap: onTap,
                  child: Image.asset(ImageAssets.button,width:70,),)
          ],),),
          SizedBox(height: 40,),
          if (showSkip)
            TextButton(
              onPressed: () {
                TokenStorage.setOnboardingSeen();
                print("go to onBoarding");
                Navigator.pushReplacementNamed(context, AppRoutes.LoginScreen);              },
              style: TextButton.styleFrom(
                foregroundColor: ColorManager.gray66,
                padding: EdgeInsets.zero,
              ),
              child: Text(context.tr("skip"), ),
            ),

        ],
      ),
    );
  }
}
