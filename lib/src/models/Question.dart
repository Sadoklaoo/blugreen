// ignore_for_file: file_names

class Question {
  Question({
    required this.responses,
  });

  List<Response>? responses;

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        responses: List<Response>.from(
            json["responses"].map((x) => Response.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "responses": List<dynamic>.from(responses!.map((x) => x.toJson())),
      };
}

class Response {
  Response({
    required this.type,
    required this.message,
    required this.options,
  });

  String message;
  String type;
  List<Choice> options;

  factory Response.fromJson(Map<String, dynamic> json) => Response(
        message: json["message"],
        type: json["type"],
        options:
            List<Choice>.from(json["choices"].map((x) => Choice.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "type": type,
        "options": List<dynamic>.from(options.map((x) => x.toJson())),
      };
}

class Choice {
  Choice({
    required this.label,
    required this.value,
  });

  String label;
  String value;

  factory Choice.fromJson(Map<String, dynamic> json) => Choice(
        label: json["label"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "label": label,
        "value": value,
      };
}
