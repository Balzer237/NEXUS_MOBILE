interface class ChatRepositoryInterface{
  getAllConversation(data)async {
    throw UnimplementedError();
  }
  deleteConversation(data)async {
    throw UnimplementedError();
  }
  getAllMessageOfConversation(data)async {
    throw UnimplementedError();
  }
  getMessageRessource(data)async*{}
  createNessage(data)async {
    throw UnimplementedError();
  }
  updateMessage(data) async{
    throw UnimplementedError();
  }
  deleteMessage(data)async*{}


}