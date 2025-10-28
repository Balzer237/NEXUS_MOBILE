import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:nexus_mobile1/auther/configuration/urlConfig.dart';
import 'package:nexus_mobile1/infrastructure/objectBox/schema/univerSchema.dart';
class Univercard extends StatelessWidget {
   Univercard({super.key,required this.univer});
UniverSchema univer;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Expanded(
              child: Container(
                padding: EdgeInsets.only(left: 4,right: 4,bottom: 12),
                decoration: BoxDecoration(
                  image:
                  DecorationImage(
                      image:CachedNetworkImageProvider('${UrlConfig.BaseUrlImage()}/${univer.baner.target?.filename}'),
                    fit: BoxFit.cover,
                  )
                ),
              ),
          ),
          ListTile(
            leading: CircleAvatar(child:univer.logo!=null?
            Image(image: CachedNetworkImageProvider('${UrlConfig.BaseUrlImage()}/${univer.logo}'))
                :Text('data')),
            title: Text(univer.name,style: Theme.of(context).textTheme.displayMedium,),


          ),

          Row(
            children: [
              Text('Member(s): ${univer.numberOfMember}',style:Theme.of(context).textTheme.bodyMedium,),
              Text('Projet(s): ${univer.numberOfProject}',style:Theme.of(context).textTheme.bodyMedium)
            ],
          ),
          Container(
            color: Colors.orange,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10))
            ),
            child: Align(
              child: Text(univer.description,style: TextStyle(color: Colors.deepOrangeAccent),),
            ),
          ),
        ],

      ),
    );
  }
}
