import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/repositoryImplementation/dio/dioUserRepositoryImplementation.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';
import 'package:nexus_mobile1/presentation/controllers/userController.dart';
import 'package:nexus_mobile1/presentation/pages/homePage.dart';
import 'package:nexus_mobile1/presentation/widgets/createAccountForm.dart';
class Loginform extends StatefulWidget {
  const Loginform({super.key});
@override
  State<Loginform> createState() => _LoginformState();
}

class _LoginformState extends State<Loginform> {
  final UserController controller = UserController();
  final  _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:  Padding(
            padding: EdgeInsets.symmetric(vertical: 12,horizontal: 16),
            child:Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child:  Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.lightBlueAccent,

                        ),
                        borderRadius: BorderRadius.circular(16),
                        // image: DecorationImage(
                        //     image: AssetImage('assetName'),
                        //
                        // )
                      ),
                    ),
                    SizedBox(height: 20,),

                    Center(child: Text('Connectez vous',style: Theme.of(context).textTheme.headlineMedium,),),
                    SizedBox(height: 12,),
                    FormBuilder(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          children: [
                            FormBuilderTextField(
                              name: 'email',
                              decoration: InputDecoration(label: Text('Email')),
                              validator: (value){
                                if(value==null ||value.isEmpty){
                                  print('email ...');
                                }
                              },

                            ),
                            SizedBox(height: 20,),
                            FormBuilderTextField(
                              obscureText: true,
                              enabled:controller.loginIsLoading.value==true?false:true,
                              name: 'password',
                              decoration: InputDecoration(label: Text('Password')),
                              validator: (value){
                                if(value==null ||value.isEmpty || value.length<6){
                                  print('email ...');
                                }
                              },
                            ),
                            SizedBox(height: 20,),

                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton(
                              onPressed: ()=>Get.to(()=>Createaccountform()),
                              child: Row(children: [
                                Text('Je n\'ai pas de compte '),
                                Icon(Icons.arrow_forward),
                              ],)
                              ,),),
                            ElevatedButton(
                              
                                onPressed: ()async{
                                  if(_formKey.currentState!.saveAndValidate()){
                                     await controller.login(email: _formKey.currentState?.fields['email']?.value, password: _formKey.currentState?.fields['password']?.value);
                                  }
                                },
                                child:controller.loginIsLoading.value==true? CircularProgressIndicator(color: Colors.white,strokeWidth: 2.0,):Text('Envoyer'))
                          ],
                        )
                    ),
                  ],
                ),),
                Text('By Nexus all rigth reserved',style: Theme.of(context).textTheme.bodySmall,)
              ],
            )
           
        ),


    );

  }
}
