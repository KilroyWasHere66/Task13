import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Рейтинг')), body: const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [StarRating(rating: 4.5), StarRating(rating: 3), StarRating(rating: 0.5)])))));
class StarRating extends StatelessWidget {
const StarRating({super.key, this.rating = 4.5});
final double rating;
@override
Widget build(BuildContext context) {
return Row(
mainAxisSize: MainAxisSize.min,
children: List<Widget>.generate(5, (index) {
final icon = rating >= index + 1 ? Icons.star : (rating >= index + 0.5 ? Icons.star_half : Icons.star_border);
return Icon(icon, color: Colors.amber, size: 32);
}),
);
}
}
