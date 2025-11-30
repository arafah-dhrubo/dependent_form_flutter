import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/dynamic_field_entity.dart';

part 'dynamic_form_state.dart';

class DynamicFormCubit extends Cubit<DynamicFormState> {
  DynamicFormCubit() : super(DynamicFormState.initial());

  void updateName(String name) {
    emit(state.copyWith(name: name));
  }

  void updateField(int index, String title, String value) {
    final updated = List<DynamicFieldEntity>.from(state.fields);
    updated[index] = updated[index].copyWith(title: title, value: value);
    emit(state.copyWith(fields: updated));
  }

  void addField() {
    final updated = List<DynamicFieldEntity>.from(state.fields)
      ..add(DynamicFieldEntity(title: "", value: ""));
    emit(state.copyWith(fields: updated));
  }

  void removeField(int index) {
    final updated = List<DynamicFieldEntity>.from(state.fields)
      ..removeAt(index);
    emit(state.copyWith(fields: updated));
  }

  void submit() {
    final data = {
      "name": state.name,
      "dynamic_fields": state.fields.map((e) => e.toJson()).toList(),
    };
    print("Submitting form: $data");
  }
}
