import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const WaveAppBarPage()));
class WaveBorder extends ShapeBorder {
const WaveBorder();
@override
EdgeInsetsGeometry get dimensions => EdgeInsets.zero;
@override
Path getInnerPath(Rect rect, {TextDirection? textDirection}) => getOuterPath(rect, textDirection: textDirection);
@override
Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
return Path()
..moveTo(rect.left, rect.top)
..lineTo(rect.right, rect.top)
..lineTo(rect.right, rect.bottom - 16)
..quadraticBezierTo(rect.width * 0.75, rect.bottom, rect.width * 0.5, rect.bottom - 16)
..quadraticBezierTo(rect.width * 0.25, rect.bottom - 32, rect.left, rect.bottom - 16)
..close();
}
@override
void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}
@override
ShapeBorder scale(double t) => this;
}
class WaveAppBarPage extends StatelessWidget {
const WaveAppBarPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Волна'), toolbarHeight: 96, shape: const WaveBorder(), backgroundColor: Theme.of(context).colorScheme.primary, foregroundColor: Theme.of(context).colorScheme.onPrimary),
body: const Center(child: Text('Нижняя граница AppBar задана через shape')),
);
}
}
