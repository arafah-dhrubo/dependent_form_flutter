import 'package:equatable/equatable.dart';

class DynamicFieldEntity extends Equatable {
  final String title;
  final String value;
  final bool? isFirst;
  final bool? isMinor;

  const DynamicFieldEntity({required this.title, required this.value, this.isFirst, this.isMinor, });

  Map<String, dynamic> toJson() => {
    "title": title,
    "value": value,
  };

  DynamicFieldEntity copyWith({String? title, String? value}) {
    return DynamicFieldEntity(
      title: title ?? this.title,
      value: value ?? this.value,
    );
  }

  @override
  List<Object?> get props => [
    title,
    value,
    isFirst,
    isMinor,
  ];
}
