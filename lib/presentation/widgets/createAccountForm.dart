import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:nexus_mobile1/domain/repositoriesInterface/userRepositoryInterface.dart';
import 'package:nexus_mobile1/presentation/controllers/userController.dart';
import 'package:nexus_mobile1/presentation/widgets/loginForm.dart';

class Createaccountform extends StatefulWidget {
  const Createaccountform({super.key});

  @override
  State<Createaccountform> createState() => _CreateaccountformState();
}

class _CreateaccountformState extends State<Createaccountform> {
  final userController = UserController();
  final _createAccount = GlobalKey<FormBuilderState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:   Padding(
            padding: EdgeInsets.symmetric(vertical: 12,horizontal: 16),
            child:Column(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child:  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 100,
                        width: 100,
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

                      Center(child: Text('Creer un compte',style: Theme.of(context).textTheme.headlineMedium,),),
                      SizedBox(height: 12),
                      FormBuilder(
                          key: _createAccount,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          child: Column(
                            children: [
                              FormBuilderTextField(
                                name: 'name',
                                decoration: InputDecoration(label: Text('Nom d\'utilisateur')),
                                validator: (value){
                                  if(value==null ||value.isEmpty){
                                    print('nom ...');
                                  }
                                },

                              ),
                              SizedBox(height: 12,),
                              FormBuilderTextField(
                                name: 'email',
                                decoration: InputDecoration(label: Text('Email')),
                                validator: (value){
                                  if(value==null ||value.isEmpty){
                                    print('email ...');
                                  }
                                },

                              ),
                              SizedBox(height: 12,),
                              FormBuilderTextField(
                                name: 'password',
                                obscureText: true,
                                decoration: InputDecoration(label: Text('Password')),
                                validator: (value){
                                  if(value==null ||value.isEmpty || value.length<6){
                                    print('email ...');
                                  }
                                },
                              ),
                              SizedBox(height: 12,),
                              FormBuilderTextField(
                                obscureText: true,
                                enabled:userController.createAccountIsLoading.value==true?false:true,
                                name: 'confirmPassword',
                                decoration: InputDecoration(label: Text('Confirm password')),
                                validator: (value){
                                  if(value==null ||value.isEmpty || value.length<6){
                                    print('email ...');
                                  }
                                },
                              ),
                              SizedBox(height: 20,),
                              FormBuilderTextField(
                                  name: 'bio',
                                decoration: InputDecoration(label: Text('Vous pourrez toujours le remplir plus tard')),

                              ),
                              SizedBox(height: 12,),
                              Align(child: TextButton(
                                onPressed: ()=>Get.to(()=>Loginform()),
                                child: Row(children: [
                                  Text('J\'ai deja un compte '),
                                  Icon(Icons.arrow_forward),
                                ],)
                                ,),),
                              ElevatedButton(
                                  onPressed: ()async{
                                    if(_createAccount.currentState!.saveAndValidate()){
                                       final response = await userController.createAccount(
                                           email: _createAccount.currentState?.fields['email']?.value,
                                           password: _createAccount.currentState?.fields['password']?.value,
                                           username: _createAccount.currentState?.fields['name']?.value,
                                         bio:_createAccount.currentState?.fields['bio']?.value
                                       );
                                    }
                                  },
                                  child:userController.createAccountIsLoading.value==false? Text('Creer mon compte'):CircularProgressIndicator(color: Colors.white,strokeWidth: 2.0,))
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
