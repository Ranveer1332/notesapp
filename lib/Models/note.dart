class Note {
  int id;
  String title;
  String content;
  DateTime createdDate;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'createdDate': createdDate.toIso8601String(),
    };
  }

  factory Note.fromJson(Map<String,dynamic> json){
    return Note(
      id: json['id'],
      title: json['title'],
      createdDate: DateTime.parse(json['createdDate']),
      content: json['content'],
    );
  }
}

