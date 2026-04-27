import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/feed_provider.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'widgets/feed_item.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://llmthwxwwetouncmjnsu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxsbXRod3h3d2V0b3VuY21qbnN1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzcxOTU1MjMsImV4cCI6MjA5Mjc3MTUyM30.ZFD4ZP72Sd1LWMiu4vs-PRL4HBfWQIu6Zj_PmuKaflE',
  );
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(feedProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("High Performance Feed")),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: items.length,
        itemBuilder: (context, index) {
          print(items[index]['username']);
          return FeedItem(post: items[index]);
        },
      ),
    );
  }
}
