import 'package:flutter/material.dart';
import '../repositories/post_repository.dart';
import '../models/post.dart';
import 'detail_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final repo = PostRepository();
  List<Post> posts = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() => loading = true);
    posts = await repo.getAll();
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Posts")),
      body: RefreshIndicator(
        onRefresh: load,
        child: ListView.builder(
          itemCount: posts.length,
          itemBuilder: (_, i) {
            final p = posts[i];
            return ListTile(
              title: Text(p.title),
              onTap: () async {
                // attendre un éventuel retour "true" pour rafraîchir
                final changed = await Navigator.push<bool?>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(id: p.id!),
                  ),
                );
                if (changed == true) {
                  await load();
                }
              },
            );
          },
        ),
      ),
    );
  }
}