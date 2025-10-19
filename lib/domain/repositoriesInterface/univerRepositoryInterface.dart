interface class UniverRepositoryInterface{
  Future<dynamic> createUniver({required String createdBy,
    required String description,
    required String name,
    String?  codeOfConduct,
    String? expertiseLevelREquired})async{}
  getAllUniver({required int page, required int limit ,String? searchTerm})async{}
  getAllUniverUserJoint({required String id,required int page, required int limit ,String? searchTerm})async{}
  jointUniver(data)async{}
  leaveUniver(data)async{}
  createProject(data)async{}
  createChapter(data)async*{}
  updateProject(data) async {}
  updateChapter(data)async{}
  deleteChapter(data)async{}
  deleteProject(data)async{}
  changeVisibilityProject(data)async{}
  setVisibilytiUniver({required String idUniver,
    required String participantId,
    required int visibility})async{}
  publierProject(data)async{}
  publierChapter(data)async{}
  abandonnerProject({required String t})async{}

  //collaborateurs
  inviterCollaborateur(data)async{}
  supprimerCollaborateur(data)async{}
  accepterCollaboration(data)async{}

  //activites
  liker(data)async{}
  commenter(data)async{}
  paratager(data)async{}
  updateComment(data)async{}

  //
  getMemberUniver(data)async{}

}