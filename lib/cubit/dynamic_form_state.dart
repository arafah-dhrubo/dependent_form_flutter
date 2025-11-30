part of 'dynamic_form_cubit.dart';

class DynamicFormState extends Equatable {
  final String name;
  final List<DynamicFieldEntity> fields;

  const DynamicFormState({required this.name, required this.fields});

  factory DynamicFormState.initial() => DynamicFormState(name: "", fields: []);

  DynamicFormState copyWith({String? name, List<DynamicFieldEntity>? fields}) {
    return DynamicFormState(
      name: name ?? this.name,
      fields: fields ?? this.fields,
    );
  }

  @override
  List<Object?> get props => [name, fields];
}
