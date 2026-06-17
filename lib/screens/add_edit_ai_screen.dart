import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/ai_tool.dart';
import '../providers/ai_tool_provider.dart';

class AddEditAIScreen extends StatefulWidget {
  final AITool? aiTool;
  final int? index;

  const AddEditAIScreen({super.key, this.aiTool, this.index});

  @override
  _AddEditAIScreenState createState() => _AddEditAIScreenState();
}

class _AddEditAIScreenState extends State<AddEditAIScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _url;

  @override
  void initState() {
    super.initState();
    _name = widget.aiTool?.name ?? '';
    _url = widget.aiTool?.url ?? '';
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final aiTool = AITool(name: _name, url: _url);
      if (widget.index != null) {
        Provider.of<AIToolProvider>(context, listen: false).updateAITool(widget.index!, aiTool);
      } else {
        Provider.of<AIToolProvider>(context, listen: false).addAITool(aiTool);
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.aiTool == null ? 'Add AI Tool' : 'Edit AI Tool',
          style: GoogleFonts.oswald(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
                onSaved: (value) {
                  _name = value!;
                },
              ),
              TextFormField(
                initialValue: _url,
                decoration: const InputDecoration(labelText: 'URL'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a URL';
                  }
                  return null;
                },
                onSaved: (value) {
                  _url = value!;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveForm,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
