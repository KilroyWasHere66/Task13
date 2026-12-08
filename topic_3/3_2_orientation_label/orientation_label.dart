import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Ориентация')), body: const OrientationLabel())));
class OrientationLabel extends StatelessWidget {
const OrientationLabel({super.key});
@override
Widget build(BuildContext context) {
final landscape = MediaQuery.orientationOf(context) == Orientation.landscape;
return Center(child: Text(landscape ? 'Альбомная' : 'Портретная', style: const TextStyle(fontSize: 32)));
}
}
