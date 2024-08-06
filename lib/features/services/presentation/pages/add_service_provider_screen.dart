import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/features/services/presentation/widgets/service_provider_form.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddServiceProviderScreen extends StatefulWidget{
  final int? categoryID;

  const AddServiceProviderScreen({super.key, this.categoryID});



  @override
  State<StatefulWidget> createState() {
   return _AddServiceProviderScreen();
  }
  
}

class _AddServiceProviderScreen extends State<AddServiceProviderScreen>{
  final formState = GlobalKey<FormState>();
  var  param = ServiceProviderParam.newParam();


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width/15;
    final height = MediaQuery.of(context).size.height/3;
    final paddingWidth = MediaQuery.of(context).size.width/20;
    final paddingHeight = MediaQuery.of(context).size.height/20;
   return Scaffold(
     body: Stack(
       children: [
         Padding(padding:  EdgeInsets.symmetric(horizontal: paddingWidth,vertical: paddingHeight),
             child: Align(
               alignment: Alignment.center,
               child:SingleChildScrollView(
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: <Widget>[
                    ServiceProviderForm(
                        formKey: formState,
                        onChanged: (value) {
                          setState(() {
                            param = value;
                          });
                        },
                        serviceProviderParam: param),




                   ],
                 ),
               ),)),

       ],
     ),
   );
  }

}