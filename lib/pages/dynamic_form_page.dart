import 'package:demo/models/dynamic_field_entity.dart';
import 'package:demo/widgets/dynamic_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/dynamic_form_cubit.dart';

class DynamicFormPage extends StatefulWidget {
  const DynamicFormPage({super.key});

  @override
  State<DynamicFormPage> createState() => _DynamicFormPageState();
}

class _DynamicFormPageState extends State<DynamicFormPage> {
  final TextEditingController nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void addField() {
    context.read<DynamicFormCubit>().addField();
  }

  void removeField(int index) {
    context.read<DynamicFormCubit>().removeField(index);
  }

  void updateField(int index, String title, String value) {
    context.read<DynamicFormCubit>().updateField(index, title, value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dynamic Form")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: BlocBuilder<DynamicFormCubit, DynamicFormState>(
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Name
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Name",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) =>
                        context.read<DynamicFormCubit>().updateName(v),
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    "Dynamic Fields",
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  /// Dynamic Fields
                  Column(
                    children: List.generate(state.fields.length, (index) {
                      final DynamicFieldEntity data = state.fields[index];
                      return DynamicField(
                        index: index,
                        data: data,
                        updateField: updateField,
                        removeField: removeField,
                      );
                    }),
                  ),

                  ElevatedButton.icon(
                    onPressed: addField,
                    icon: const Icon(Icons.add),
                    label: const Text("Add Field"),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<DynamicFormCubit>().updateName(nameController.text);
                        context.read<DynamicFormCubit>().submit();
                      },
                      child: const Text("Submit"),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
