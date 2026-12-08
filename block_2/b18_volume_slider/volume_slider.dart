import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Громкость')), body: const VolumeSlider())));
class VolumeSlider extends StatefulWidget {
const VolumeSlider({super.key});
@override
State<VolumeSlider> createState() => _VolumeSliderState();
}
class _VolumeSliderState extends State<VolumeSlider> {
double _value = 0.5;
IconData get _icon {
if (_value == 0) return Icons.volume_off;
if (_value < 0.5) return Icons.volume_down;
return Icons.volume_up;
}
@override
Widget build(BuildContext context) {
return Padding(padding: const EdgeInsets.all(16), child: Row(children: [Icon(_icon, size: 32), Expanded(child: Slider(value: _value, onChanged: (value) => setState(() => _value = value))), Text('${(_value * 100).round()}%')]));
}
}
