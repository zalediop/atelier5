import 'package:flutter/material.dart';

import '../models/post.dart';
import '../repositories/post_repository.dart';
import 'form_screen.dart';

/// écran qui affiche un post et autorise la modification / suppression.
///
/// On utilise un [FutureBuilder] pour simplifier la gestion de l'état
/// (chargement / erreurs) plutôt qu'un [StatefulWidget] manuel.
class DetailScreen extends StatefulWidget {
  final int id;
  const DetailScreen({super.key, required this.id});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final repo = PostRepository();
  late Future<Post?> futurePost;

  @override
  void initState() {
    super.initState();
    futurePost = repo.getById(widget.id);
  }

  Future<void> _reload() async {
    setState(() {
      futurePost = repo.getById(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Détail du post')),
      body: FutureBuilder<Post?>(
        future: futurePost,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Erreur : ${snapshot.error}'),
            );
          }
          final post = snapshot.data;
          if (post == null) {
            return const Center(child: Text('Post introuvable'));
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(post.title,
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Text(post.body),
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.edit),
                        label: const Text('Modifier'),
                        onPressed: () async {
                          final changed = await Navigator.push<bool?>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FormScreen(post: post),
                            ),
                          );
                          if (changed == true) {
                            _reload();
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.delete),
                        label: const Text('Supprimer'),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red),
                        onPressed: () async {
                          await repo.delete(post.id!);
                          if (context.mounted) Navigator.pop(context, true);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}