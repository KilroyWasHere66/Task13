import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('didUpdateWidget')), body: const ColorParentPage())));
class AnimatedColorButton extends StatefulWidget {
const AnimatedColorButton({super.key, required this.color});
final Color color;
@override
State<AnimatedColorButton> createState() => _AnimatedColorButtonState();
}
class _AnimatedColorButtonState extends State<AnimatedColorButton> with SingleTickerProviderStateMixin {
late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
late Animation<Color?> _animation;
@override
void initState() {
super.initState();
_animation = ColorTween(begin: widget.color, end: widget.color).animate(_controller);
}
@override
void didUpdateWidget(covariant AnimatedColorButton oldWidget) {
super.didUpdateWidget(oldWidget);
if (oldWidget.color != widget.color) {
_animation = ColorTween(begin: _animation.value ?? oldWidget.color, end: widget.color).animate(_controller);
_controller.forward(from: 0);
}
}
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return AnimatedBuilder(animation: _controller, builder: (context, child) => FilledButton(style: FilledButton.styleFrom(backgroundColor: _animation.value ?? widget.color), onPressed: () {}, child: const Text('Кнопка')));
}
}
class ColorParentPage extends StatefulWidget {
const ColorParentPage({super.key});
@override
State<ColorParentPage> createState() => _ColorParentPageState();
}
class _ColorParentPageState extends State<ColorParentPage> {
Color _color = Colors.blue;
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [AnimatedColorButton(color: _color), const SizedBox(height: 16), Wrap(spacing: 8, children: [Colors.blue, Colors.red, Colors.green, Colors.orange].map((color) => ActionChip(label: const Text('   '), backgroundColor: color, onPressed: () => setState(() => _color = color))).toList())]));
}
}
