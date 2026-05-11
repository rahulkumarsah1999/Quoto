class TaskModel{
  String id;
  String uid;
  String title;
  bool isCompleted;
  String date;
  String status;

  TaskModel({
    required this.id,
    required this.uid,
    required this.title,
    required this.isCompleted,
    required this.date,
    required this.status,
});
  Map<String, dynamic>toMap()=>{
    'uid': uid,
    'title': title,
    'isCompleted': isCompleted,
    'date': date,
    'status': status,
  };
  factory TaskModel.fromSnapshot(Map<String, dynamic>map, String documentId){
    return TaskModel(
      id: documentId,
      uid: map['uid'] ?? '',
      title: map['title']?? '',
      isCompleted: map['isCompleted']?? false,
      date: map['date']??'',
      status: map['status']??'Pending',
    );
  }
}