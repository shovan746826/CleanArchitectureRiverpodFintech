import '../../domain/entities/demo_entity.dart';

class DemoModel extends DemoEntity {
  const DemoModel({
    required super.id,
    required super.title,
  });

  factory DemoModel.fromJson(Map<String, dynamic> json) {
    return DemoModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
    };
  }
}
