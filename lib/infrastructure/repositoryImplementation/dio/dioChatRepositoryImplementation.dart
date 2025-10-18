import 'package:nexus_mobile1/auther/configuration/dioConfiguration.dart';
import 'package:nexus_mobile1/domain/entities/conversation.entity.dart';
import 'package:nexus_mobile1/domain/entities/message.entity.dart';
import 'package:nexus_mobile1/domain/repositoriesInterface/chatRepositoryInterface.dart';

class DIoChatRepositoryImplementation implements ChatRepositoryInterface{
  final instanceDio = DioConfig.instance;
  @override
  deleteConversation(data) {
    // TODO: implement deleteConversation
    throw UnimplementedError();
  }

  @override
  deleteMessage(data) {
    // TODO: implement deleteMessage
    throw UnimplementedError();
  }

  @override
 Future<List<COnversationEntity>> getAllConversation({required page, required int limit, String? searchTerm})async {
    final query ={
      'page':page,
      'limit':limit,
      'search-term':searchTerm

    };
    final dio = instanceDio.getDio();
    try{
      final response = await dio.get('chat/user/conversations',queryParameters:query);
      return response.map((r)=>COnversationEntity.fromJson(response.data)).toList();
    }catch(e){
      throw Exception('');
    }
  }

  @override
  Future<List<MessageEntity>> getAllMessageOfConversation({required idConversation,required page, required int limit, String? searchTerm}) async{
    final query ={
      'page':page,
      'limit':limit,
      'search-term':searchTerm

    };
    final dio = instanceDio.getDio();
    try{
      final response = await dio.get('chat/conversation/${idConversation}/messages',queryParameters:query);
      return response.map((r)=>MessageEntity.fromJson(response.data)).toList();
    }catch(e){
      throw Exception('');
    }
  }

  @override
  getMessageRessource({required idRessource,required page, required int limit, String? searchTerm}) async{
    final query ={
      'page':page,
      'limit':limit,
      'search-term':searchTerm

    };
    final dio = instanceDio.getDio();
    try{
      final response = await dio.get('chat/ressource/${idRessource}/messages',queryParameters:query);
      return response.map((r)=>MessageEntity.fromJson(response.data)).toList();
    }catch(e){
    throw Exception('');
    }
  }

  @override
  updateMessage(data) {
    // TODO: implement updateMessage
    throw UnimplementedError();
  }

}