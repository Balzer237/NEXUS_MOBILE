import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';
import 'package:nexus_mobile1/infrastructure/sharePreference/appSharedPref.dart';

class Profilcard extends StatelessWidget {
   const Profilcard({super.key,required this.user});
final UserEntity user;

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  image: DecorationImage(
                      image: NetworkImage('${UrlConfig.BaseUrlImage()}/${user.avatarUrl?.filename}'),
                      fit: BoxFit.cover
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: IconButton(onPressed: (){}, icon: Icon(Icons.camera)),
              )
            ],
          )
        ),
        SizedBox(height: 12,),
        Text(user.username, style: Theme.of(context).textTheme.bodyLarge,),
        Text(user.email, style: Theme.of(context).textTheme.bodyMedium,),
      ],
    );
  }
}
