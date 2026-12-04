import 'package:flutter/material.dart';

import '../models/phrase.dart';
import '../services/app_controller.dart';

class AddPhraseScreen extends StatefulWidget {
  const AddPhraseScreen({super.key, required this.controller});
  final AppController controller;

  @override
  State<AddPhraseScreen> createState() => _AddPhraseScreenState();
}

class _AddPhraseScreenState extends State<AddPhraseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _textController = TextEditingController();
  PhraseCategory _category = PhraseCategory.custom;
  bool _saving = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Add phrase', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _textController,
                  maxLength: 240,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Phrase *',
                    hintText: 'A clear phrase you want to reuse',
                  ),
                  validator: (value) => (value?.trim().isEmpty ?? true)
                      ? 'Enter a phrase.'
                      : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<PhraseCategory>(
                  initialValue: _category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: [
                    for (final category in PhraseCategory.values)
                      DropdownMenuItem(
                        value: category,
                        child: Text(category.label),
                      ),
                  ],
                  onChanged: (value) => setState(
                    () => _category = value ?? PhraseCategory.custom,
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(_saving ? 'Saving locally…' : 'Save phrase'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final ok = await widget.controller.addPhrase(
      _textController.text,
      _category,
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) {
      _textController.clear();
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Saved locally.')));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not save locally.')));
    }
  }
}
