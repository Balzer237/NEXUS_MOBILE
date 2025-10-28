import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';
import 'package:nexus_mobile1/domain/entities/userEntity.dart';

class Customuserdetail extends StatelessWidget {
   Customuserdetail({super.key,
     required this.user,
     this.isList=true,
     required this.onClick
   });

UserEntity user;
bool isList;
VoidCallback onClick;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onClick,
      leading: CachedNetworkImage(
            imageUrl: "${UrlConfig.BaseUrlImage()}/${user.avatarUrl?.filename}",
          imageBuilder: (context,provider){
              return CircleAvatar(
                radius: 20,
                backgroundImage: provider,
              );
          },
        placeholder: (context,url){
              return CircleAvatar(
               radius: 20,
                backgroundColor: Colors.grey.shade300,
                child: CircularProgressIndicator(strokeWidth: 2,),
              );
        },
        errorWidget: (context,url,error){
              return CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey.shade300,
              );
        },
      ),
      title: Text(user.username,style: Theme.of(context).textTheme.bodyMedium,),
      subtitle: Column(
        children: [
          Padding(
              padding: EdgeInsets.only(left: 8),
              child: Text(user.email,style: TextStyle(color: Colors.grey.shade400),),
          ),
          Text(user.bio??'',style: TextStyle(color: Colors.grey.shade600,fontSize: 18),),

        ],
      )
    );
  }
}
