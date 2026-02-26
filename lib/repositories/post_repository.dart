import '../models/post.dart';
import '../services/api_client.dart';

/// Repository responsable des opérations CRUD sur les posts.
///
/// Les données sont directement fournies par l'API distante
/// (https://jsonplaceholder.typicode.com) via [ApiClient].
class PostRepository {
  /// récupère l'ensemble des posts depuis le serveur
  Future<List<Post>> getAll() async {
    final resp = await ApiClient.instance.get('/posts');
    return (resp.data as List)
        .map((e) => Post.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// récupère un post par son id
  Future<Post?> getById(int id) async {
    final resp = await ApiClient.instance.get('/posts/$id');
    return Post.fromJson(resp.data as Map<String, dynamic>);
  }

  /// crée un nouveau post sur le serveur
  Future<Post> create(Post post) async {
    final resp =
        await ApiClient.instance.post('/posts', data: post.toJson());
    return Post.fromJson(resp.data as Map<String, dynamic>);
  }

  /// met à jour un post existant
  Future<Post> update(int id, Post post) async {
    final resp =
        await ApiClient.instance.put('/posts/$id', data: post.toJson());
    return Post.fromJson(resp.data as Map<String, dynamic>);
  }

  /// supprime un post
  Future<void> delete(int id) async {
    await ApiClient.instance.delete('/posts/$id');
  }
}
