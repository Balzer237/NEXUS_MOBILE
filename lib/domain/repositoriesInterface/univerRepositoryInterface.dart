interface class UniverRepositoryInterface{
  Future<dynamic> createUniver(data)async{}
  getAllUniver(data)async{}
  getAllUniverUserJoint(data)async{}
  jointUniver(data)async{}
  leaveUniver(data)async{}
  createProject(data)async{}
  createChapter(data)async*{}
  updateProject(data) async {}
  updateChapter(data)async{}
  deleteChapter(data)async{}
  deleteProject(data)async{}
  changeVisibilityProject(data)async{}
  setVisibilytiUniver(data)async{}
  publierProject(data)async{}
  publierChapter(data)async{}
  abandonnerProject(data)async{}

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