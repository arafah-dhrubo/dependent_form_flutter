import 'package:demo/models/dynamic_field_entity.dart';
import 'package:flutter/material.dart';

class DynamicField extends StatefulWidget {
  final int index;
  final DynamicFieldEntity data;
  final Function(int, String, String) updateField;
  final Function(int) removeField;

  const DynamicField({
    super.key,
    required this.index,
    required this.data,
    required this.updateField,
    required this.removeField,
  });

  @override
  State<DynamicField> createState() => _DynamicFieldState();
}

class _DynamicFieldState extends State<DynamicField> {
  late TextEditingController _title;
  late TextEditingController _value;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.data.title);
    _value = TextEditingController(text: widget.data.value);
  }

  @override
  void didUpdateWidget(covariant DynamicField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data.title != widget.data.title) _title.text = widget.data.title;
    if (oldWidget.data.value != widget.data.value) _value.text = widget.data.value;
  }

  @override
  void dispose() {
    _title.dispose();
    _value.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _title,
              decoration: const InputDecoration(labelText: "Title", border: OutlineInputBorder()),
              onChanged: (_) => widget.updateField(widget.index, _title.text, _value.text),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _value,
              decoration: const InputDecoration(labelText: "Value", border: OutlineInputBorder()),
              onChanged: (_) => widget.updateField(widget.index, _title.text, _value.text),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => widget.removeField(widget.index),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
