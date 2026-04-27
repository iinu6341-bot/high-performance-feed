import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FeedNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  FeedNotifier() : super([]) {
    fetchPosts();
  }

  final supabase = Supabase.instance.client;

  Future<void> fetchPosts() async {
    final data = await supabase
        .from('posts')
        .select()
        .order('created_at', ascending: false);
    print(data);

    state = List<Map<String, dynamic>>.from(data);
  }

  Future<void> likePost(String postId, int currentLikes) async {
    final updatedLikes = currentLikes + 1;

    await supabase
        .from('posts')
        .update({'likes': updatedLikes})
        .eq('id', postId);

    state = state.map((post) {
      if (post['id'] == postId) {
        return {...post, 'likes': updatedLikes};
      }
      return post;
    }).toList();
  }
}

final feedProvider =
    StateNotifierProvider<FeedNotifier, List<Map<String, dynamic>>>((ref) {
      return FeedNotifier();
    });
