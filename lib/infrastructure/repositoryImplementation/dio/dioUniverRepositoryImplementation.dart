import 'package:dio/dio.dart';
import 'package:nexus_mobile1/domain/entities/univer.entity.dart';
import 'package:nexus_mobile1/domain/repositoriesInterface/univerRepositoryInterface.dart';

import '../../../auther/configuration/dioConfiguration.dart';

class DioUniverRepositoryImplementation implements UniverRepositoryInterface{

final instanceDio = DioConfig.instance;

  @override
  abandonnerProject({required String t}) {
    // TODO: implement abandonnerProject
    throw UnimplementedError();
  }

  @override
  accepterCollaboration(data) {
    // TODO: implement accepterCollaboration
    throw UnimplementedError();
  }

  @override
  changeVisibilityProject(data) {
    // TODO: implement changeVisibilityProject
    throw UnimplementedError();
  }

  @override
  commenter(data) {
    // TODO: implement commenter
    throw UnimplementedError();
  }

  @override
  createChapter(data) {
    // TODO: implement createChapter
    throw UnimplementedError();
  }

  @override
  createProject(data) {
    // TODO: implement createProject
    throw UnimplementedError();
  }

  @override
  Future<UniverEntity> createUniver({required String createdBy,
    required String description,
    required String name,
    String?  codeOfConduct,
     String? expertiseLevelREquired}) async{
    final body={
      'createdBy':createdBy,
      'description':description,
     'name': name,
      'codeOfConduct':codeOfConduct,
      'expertiseLevelREquired':expertiseLevelREquired
    };
    final dio = instanceDio.getDio();
    try{
      final response = await dio.post('univers',body:body);
      return UniverEntity.fromJson(response.data);
    }on DioException{
      throw Exception('');
    }
  }

  @override
  deleteChapter(data) {
    // TODO: implement deleteChapter
    throw UnimplementedError();
  }

  @override
  deleteProject(data) {
    // TODO: implement deleteProject
    throw UnimplementedError();
  }

  @override
  Future<List<UniverEntity>> getAllUniver({required int page, required int limit ,String? searchTerm}) async{
    final body={
      'page': page,
      'limit':limit,
      'searchTerm':searchTerm,
    };
    final dio = instanceDio.getDio();
    try{
      final response = await dio.get('univers', queryParameters:body);
      return response.data.map((r)=>UniverEntity.fromJson(r)).toList();
    }on DioException{
      throw Exception('');
    }
  }

  @override
  Future<List<UniverEntity>> getAllUniverUserJoint({required String id,required int page, required int limit ,String? searchTerm})async {
     final body={
     'page': page,
      'limit':limit,
      'searchField':searchTerm,
     };
    final dio = instanceDio.getDio();
    try{
    final response = await dio.get('univers/user/${id}/alljointUniver', queryParameters:body);
    return response.data.map((r)=>UniverEntity.fromJson(r)).toList();
    }on DioException{
    throw Exception('');
    }
  }

  @override
  getMemberUniver(data) {
    // TODO: implement getMemberUniver
    throw UnimplementedError();
  }

  @override
  inviterCollaborateur(data) {
    // TODO: implement inviterCollaborateur
    throw UnimplementedError();
  }

  @override
  jointUniver(data) {
    // TODO: implement jointUniver
    throw UnimplementedError();
  }

  @override
  leaveUniver(data) {
    // TODO: implement leaveUniver
    throw UnimplementedError();
  }

  @override
  liker(data) {
    // TODO: implement liker
    throw UnimplementedError();
  }
setVisibilytiUniver({required String idUniver,
  required String participantId,
  required int visibility})async{
    final body={
      'idUniver':idUniver,
      'participantId':participantId,
      'visibility':visibility
    };
  final dio = instanceDio.getDio();
  try{
    final response = await dio.patch('univers/visibility', body:body);
    return UniverEntity.fromJson(response.data);
  }on DioException{

  }
}
  @override
  paratager(data) {
    // TODO: implement paratager
    throw UnimplementedError();
  }

  @override
  publierChapter(data) {
    // TODO: implement publierChapter
    throw UnimplementedError();
  }

  @override
  publierProject(data) {
    // TODO: implement publierProject
    throw UnimplementedError();
  }

  @override
  supprimerCollaborateur(data) {
    // TODO: implement supprimerCollaborateur
    throw UnimplementedError();
  }

  @override
  updateChapter(data) {
    // TODO: implement updateChapter
    throw UnimplementedError();
  }

  @override
  updateComment(data) {
    // TODO: implement updateComment
    throw UnimplementedError();
  }

  @override
  updateProject(data) {
    // TODO: implement updateProject
    throw UnimplementedError();
  }

}