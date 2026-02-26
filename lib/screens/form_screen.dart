import 'package:flutter/material.dart';
import '../models/post.dart';
import '../repositories/post_repository.dart';

class FormScreen extends StatefulWidget {
  final Post? post;
  const FormScreen({super.key, this.post});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final repo = PostRepository();
  final formKey = GlobalKey<FormState>();
  late TextEditingController title;
  late TextEditingController body;

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.post?.title);
    body = TextEditingController(text: widget.post?.body);
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;

    final p = Post(title: title.text, body: body.text);

    if (widget.post == null) {
      await repo.create(p);
    } else {
      await repo.update(widget.post!.id!, p);
    }

    // renvoyer true pour signaler une modification/création
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Formulaire")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: title,
                validator: (v) => v!.isEmpty ? "Requis" : null,
                decoration: const InputDecoration(labelText: "Titre"),
              ),
              TextFormField(
                controller: body,
                validator: (v) => v!.isEmpty ? "Requis" : null,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: submit,
                child: const Text("Enregistrer"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}