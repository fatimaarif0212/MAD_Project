import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// Small dialog with ONE validated text field. Returns the text, or null if
/// cancelled. Used for "Add Course" and "New journal entry".
Future<String?> promptText(
  BuildContext context, {
  required String title,
  required String label,
  required String confirmLabel,
  String emptyMessage = 'Please enter a name',
  Iterable<String> existing = const [],
}) =>
    showDialog<String>(
      context: context,
      builder: (_) => _PromptDialog(
        title: title,
        label: label,
        confirmLabel: confirmLabel,
        emptyMessage: emptyMessage,
        existing: existing.toList(),
      ),
    );

class _PromptDialog extends StatefulWidget {
  const _PromptDialog({
    required this.title,
    required this.label,
    required this.confirmLabel,
    required this.emptyMessage,
    required this.existing,
  });

  final String title;
  final String label;
  final String confirmLabel;
  final String emptyMessage;
  final List<String> existing;

  @override
  State<_PromptDialog> createState() => _PromptDialogState();
}

class _PromptDialogState extends State<_PromptDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _validate(String? v) {
    final text = (v ?? '').trim();
    if (text.isEmpty) return widget.emptyMessage;
    if (widget.existing.any((e) => e.toLowerCase() == text.toLowerCase())) {
      return 'This already exists';
    }
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context, _controller.text.trim());
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(widget.title),
        content: Form(
          key: _formKey,
          child: TextFormField(
            controller: _controller,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: appField(context, label: widget.label),
            validator: _validate,
            onFieldSubmitted: (_) => _submit(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(onPressed: _submit, child: Text(widget.confirmLabel)),
        ],
      );
}
