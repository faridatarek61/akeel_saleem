import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PartOneAuth extends StatelessWidget {
  String text;
  String textDis;
  PartOneAuth({super.key,required this.text, required this.textDis});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
      SizedBox(height:50,),
      Image.asset(ImageAssets.logo,width:MediaQuery.widthOf(context)*0.65,),
        SizedBox(height: 20,),
      Text(text,style: AppTextStyles.font16W700black1A(),),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal:20,vertical: 10),
        child: Text(textDis ,textAlign: TextAlign.center),
      ),


    ],);
  }
}

