import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Лайк')), body: const Center(child: LikeButton()))));
class LikeButton extends StatefulWidget {
const LikeButton({super.key});
@override
State<LikeButton> createState() => _LikeButtonState();
}
class _LikeButtonState extends State<LikeButton> with SingleTickerProviderStateMixin {
late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
bool _liked = false;
@override
void dispose() {
_controller.dispose();
super.dispose();
}
Future<void> _toggle() async {
setState(() => _liked = !_liked);
await _controller.forward();
await _controller.reverse();
}
@override
Widget build(BuildContext context) {
return ScaleTransition(scale: Tween<double>(begin: 1, end: 1.5).animate(_controller), child: IconButton(iconSize: 48, onPressed: _toggle, icon: Icon(Icons.favorite, color: _liked ? Colors.red : Colors.grey)));
}
}
