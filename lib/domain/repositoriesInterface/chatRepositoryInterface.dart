interface class ChatRepositoryInterface{
  getAllConversation({required page, required int limit, String? searchTerm})async {}
  deleteConversation(data)async {
    throw UnimplementedError();
  }
  getAllMessageOfConversation({required idConversation,required page, required int limit, String? searchTerm})async {
    throw UnimplementedError();
  }
  getMessageRessource({required idRessource,required page, required int limit, String? searchTerm})async*{}

  updateMessage(data) async{
    throw UnimplementedError();
  }
  deleteMessage(data)async*{}


}