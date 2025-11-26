import 'package:flutter/material.dart';
import 'package:plant_apk_test/constants.dart';
import 'package:plant_apk_test/screens/home/components/featurred_plants.dart';
import 'package:plant_apk_test/screens/home/components/header_with_searchbox.dart';
import 'package:plant_apk_test/screens/home/components/recomend_plant.dart';
import 'package:plant_apk_test/screens/home/components/title_with_more_btn.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    //It will provide us total height and width of our screen
    Size size = MediaQuery.of(context).size;
    //It enable scrolling on small device.
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          HeaderWithSearchBox(size: size),
          TitleWithMoreBtn(
            title: "Recommended",
            press: (){},
          ),
          SizedBox(height: 10,),
          //It will cover 40% of our total width
          RecomendesPlants(),
          TitleWithMoreBtn(title: "Featured Plants",press: (){},),
          SizedBox(height: 10,),
          FeaturedPlants(),
          SizedBox(height: kDefaultPadding,),

        ],
      ),
    );
  }
}
