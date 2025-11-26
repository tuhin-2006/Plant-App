import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:plant_apk_test/constants.dart';
import 'package:plant_apk_test/screens/details/components/icon_card.dart';
import 'package:plant_apk_test/screens/details/components/image_and_icons.dart';
import 'package:plant_apk_test/screens/details/components/title_and_price.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ImageAndIcons(size: size),
          TitleAndPrice(
            title: "Angelica",
            country: "Russia",
            price: 440,
          ),
          SizedBox(
            height: kDefaultPadding,
          ),
          Row(
            children: <Widget>[
              SizedBox(
                height: 84,
                width: size.width/2,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor:kPrimaryColor ,
                    //foregroundColor: ,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20),
                      )
                    )
                  ),
                    onPressed: (){},
                    child: Text("Buy Now",style: TextStyle(color: Colors.white,fontSize: 16,),)
                ),
              ),
              Expanded(child: TextButton(onPressed: (){}, child: Text("Description")))
            ],
          ),
          SizedBox(height: kDefaultPadding*2,)
        ],
      ),
    );
  }
}
