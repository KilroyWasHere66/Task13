import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const ProfileSliver()));
class ProfileSliver extends StatelessWidget {
const ProfileSliver({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
body: CustomScrollView(
slivers: [
SliverAppBar(
pinned: true,
expandedHeight: 240,
flexibleSpace: FlexibleSpaceBar(
title: const Text('Анна Смирнова'),
background: Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF6750A4), Color(0xFF1E88E5)])), alignment: Alignment.center, child: const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48))),
),
),
SliverList(delegate: SliverChildBuilderDelegate((context, index) => ListTile(leading: const Icon(Icons.history), title: Text('Событие ${index + 1}')), childCount: 30)),
],
),
);
}
}
