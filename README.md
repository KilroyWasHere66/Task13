# Практическая работа №13. Введение в систему виджетов Flutter

Каждое задание решено отдельной программой: код лежит в своём файле, а файл помещён в папку этого задания. Ниже для каждого задания приведены его номер, название, путь к файлу и полный код.

## Как пользоваться

- Папки `topic_N/` содержат задания тем 1–5 (номера 1.1–5.5), папки `block_N/` содержат 50 смешанных заданий (по 10 в блоке). Имя папки задания состоит из его номера и краткого названия.
- В каждой папке один файл: это полное приложение Flutter с функцией `main()`. Чтобы запустить программу, скопируйте её в `lib/main.dart` проекта или выполните `flutter run -t <путь к файлу>`; сторонние пакеты не требуются.
- Программы, показывающие баг (задания 4.1 и блока 4 №39), сопровождены пояснением на экране.
- Код без комментариев и без пустых строк.

## Содержание

- Тема 1. StatelessWidget: неизменяемая конфигурация интерфейса
  - Задание 1.1. Карточка курса со скидкой
  - Задание 1.2. Индикатор сетевого статуса
  - Задание 1.3. Кнопка с иконкой и текстом
  - Задание 1.4. Рефакторинг вспомогательного метода в StatelessWidget
  - Задание 1.5. Тестирование константности: const блокирует повторный build()
- Тема 2. StatefulWidget и исчерпывающий жизненный цикл State
  - Задание 2.1. Таймер на базе StatefulWidget
  - Задание 2.2. Эксперимент с утечкой памяти: таймер без cancel()
  - Задание 2.3. Отслеживание изменений в didUpdateWidget: плавная смена цвета
  - Задание 2.4. Поле ввода с TextEditingController
  - Задание 2.5. Безопасный вызов setState после задержки
- Тема 3. BuildContext: навигация по дереву и поиск предков
  - Задание 3.1. Динамический цвет от темы
  - Задание 3.2. Определение ориентации через MediaQuery
  - Задание 3.3. Показ SnackBar через ScaffoldMessenger
  - Задание 3.4. Открытие Drawer через подконтекст Builder
  - Задание 3.5. Поиск ближайшего состояния формы: Form.maybeOf
- Тема 4. Ключи (Keys): сохранение состояния в динамических структурах
  - Задание 4.1. Эксперимент со сдвигом состояния: список без Key
  - Задание 4.2. Исправление бага через ValueKey
  - Задание 4.3. Управление формой через GlobalKey
  - Задание 4.4. Сброс состояния через UniqueKey
  - Задание 4.5. Вычисление абсолютных координат кнопки
- Тема 5. Базовый анатомический каркас: MaterialApp и Scaffold
  - Задание 5.1. Прозрачный AppBar с тёмными иконками статус-бара
  - Задание 5.2. Центрированная плавающая кнопка centerDocked
  - Задание 5.3. Боковое меню Drawer с UserAccountsDrawerHeader
  - Задание 5.4. Нижний лист действий: showModalBottomSheet
  - Задание 5.5. Безопасная зона SafeArea
- Блок 1 (задания 1–10). StatelessWidget, декомпозиция и чистый UI
  - Блок 1. Задание 1. Визитка специалиста
  - Блок 1. Задание 2. Плитка характеристик товара
  - Блок 1. Задание 3. Рейтинг звёздами
  - Блок 1. Задание 4. Бейдж статуса заказа
  - Блок 1. Задание 5. Индикатор прогресса с процентами внутри полосы
  - Блок 1. Задание 6. Цитата с декоративной линией
  - Блок 1. Задание 7. Карточка баланса банковской карты
  - Блок 1. Задание 8. Элемент списка настроек с виджетом действия справа
  - Блок 1. Задание 9. Тег категории со счётчиком товаров
  - Блок 1. Задание 10. Экран пустой выдачи (Empty State)
- Блок 2 (задания 11–20). StatefulWidget и тонкости жизненного цикла
  - Блок 2. Задание 11. Интерактивная кнопка-лайк
  - Блок 2. Задание 12. Секундомер тренировки
  - Блок 2. Задание 13. Аккордеон (сворачиваемый блок)
  - Блок 2. Задание 14. Поле ввода с маской телефона
  - Блок 2. Задание 15. Детектор сворачивания приложения (WidgetsBindingObserver)
  - Блок 2. Задание 16. Счётчик символов в реальном времени
  - Блок 2. Задание 17. Динамический переключатель вкладок (Custom Tab)
  - Блок 2. Задание 18. Интерактивный ползунок громкости
  - Блок 2. Задание 19. Переключатель видимости пароля
  - Блок 2. Задание 20. Автоматический переход фокуса между полями SMS-кода
- Блок 3 (задания 21–30). BuildContext, темы и Inherited-навигация
  - Блок 3. Задание 21. Адаптивный размер шрифта под ширину экрана
  - Блок 3. Задание 22. Кастомный диалог подтверждения
  - Блок 3. Задание 23. SnackBar с кнопкой отмены действия (Undo)
  - Блок 3. Задание 24. Проверка активности тёмной темы платформы
  - Блок 3. Задание 25. Глубокий поиск формы: вложенный виджет вызывает reset()
  - Блок 3. Задание 26. Определение верхнего отступа (Notch)
  - Блок 3. Задание 27. Программное закрытие клавиатуры по тапу на пустую область
  - Блок 3. Задание 28. Чтение аргументов маршрута
  - Блок 3. Задание 29. Диалог выбора цвета с возвратом результата
  - Блок 3. Задание 30. Изоляция локальной темы (Theme nesting)
- Блок 4 (задания 31–40). Управление состоянием и ключи (Keys)
  - Блок 4. Задание 31. Интерактивный список To-Do с перестановкой
  - Блок 4. Задание 32. Удаление свайпом (Dismissible)
  - Блок 4. Задание 33. Сброс формы из пяти полей через GlobalKey<FormState>
  - Блок 4. Задание 34. Сохранение позиции скролла при переключении вкладок
  - Блок 4. Задание 35. Анимация замены иконки через AnimatedSwitcher
  - Блок 4. Задание 36. Ключи для сущностей каталога: ObjectKey и ValueKey по свойствам
  - Блок 4. Задание 37. Сброс состояния калькулятора в модальном окне через UniqueKey
  - Блок 4. Задание 38. Определение реальной высоты карточки через GlobalKey
  - Блок 4. Задание 39. Ошибка дублирующихся GlobalKey и её исправление
  - Блок 4. Задание 40. Перенос видеоплеера между полноэкранным и плавающим режимами
- Блок 5 (задания 41–50). Сложные каркасы Scaffold и композиция виджетов
  - Блок 5. Задание 41. Экран профиля с растягивающейся шапкой (SliverAppBar)
  - Блок 5. Задание 42. Плавающая панель плеера над BottomNavigationBar
  - Блок 5. Задание 43. Две плавающие кнопки в ряд
  - Блок 5. Задание 44. Экран настроек со сгруппированными секциями
  - Блок 5. Задание 45. Шапка с волнообразной нижней границей
  - Блок 5. Задание 46. Оформление заказа с закреплённым подвалом
  - Блок 5. Задание 47. Полноэкранный загрузочный оверлей
  - Блок 5. Задание 48. Боковое меню с анимированным аватаром профиля
  - Блок 5. Задание 49. Вкладка со своим независимым навигатором
  - Блок 5. Задание 50. Итоговый комплексный экран мобильного банка (Production Screen)

## Тема 1. StatelessWidget: неизменяемая конфигурация интерфейса

### Задание 1.1. Карточка курса со скидкой

Файл `topic_1/1_1_course_card/course_card.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Карточка курса')), body: const Padding(padding: EdgeInsets.all(16), child: CourseCard(title: 'Flutter с нуля', teacher: 'Иван Петров', oldPrice: 5000, newPrice: 3500)))));
class CourseCard extends StatelessWidget {
const CourseCard({super.key, required this.title, required this.teacher, required this.oldPrice, required this.newPrice});
final String title;
final String teacher;
final double oldPrice;
final double newPrice;
@override
Widget build(BuildContext context) {
final discount = ((1 - newPrice / oldPrice) * 100).round();
return Card(
child: ListTile(
title: Text(title),
subtitle: Text('$teacher  •  скидка $discount%'),
trailing: Column(
mainAxisAlignment: MainAxisAlignment.center,
crossAxisAlignment: CrossAxisAlignment.end,
children: [
Text('${oldPrice.toStringAsFixed(0)} ₽', style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey)),
Text('${newPrice.toStringAsFixed(0)} ₽', style: const TextStyle(fontWeight: FontWeight.bold)),
],
),
),
);
}
}
```

### Задание 1.2. Индикатор сетевого статуса

Файл `topic_1/1_2_network_status/network_status.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Сетевой статус')), body: const NetworkDemo())));
class NetworkStatusBadge extends StatelessWidget {
const NetworkStatusBadge({super.key, required this.online});
final bool online;
@override
Widget build(BuildContext context) {
return Row(mainAxisSize: MainAxisSize.min, children: [Icon(online ? Icons.wifi : Icons.wifi_off, color: online ? Colors.green : Colors.red), const SizedBox(width: 8), Text(online ? 'Онлайн' : 'Офлайн')]);
}
}
class NetworkDemo extends StatefulWidget {
const NetworkDemo({super.key});
@override
State<NetworkDemo> createState() => _NetworkDemoState();
}
class _NetworkDemoState extends State<NetworkDemo> {
bool _online = true;
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [NetworkStatusBadge(online: _online), Switch(value: _online, onChanged: (value) => setState(() => _online = value))]));
}
}
```

### Задание 1.3. Кнопка с иконкой и текстом

Файл `topic_1/1_3_icon_text_button/icon_text_button.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Кнопка')), body: Center(child: IconTextButton(icon: Icons.send, text: 'Отправить', onPressed: () => debugPrint('нажато'))))));
class IconTextButton extends StatelessWidget {
const IconTextButton({super.key, required this.icon, required this.text, required this.onPressed});
final IconData icon;
final String text;
final VoidCallback onPressed;
@override
Widget build(BuildContext context) => FilledButton.icon(onPressed: onPressed, icon: Icon(icon), label: Text(text));
}
```

### Задание 1.4. Рефакторинг вспомогательного метода в StatelessWidget

Файл `topic_1/1_4_build_method_refactor/build_method_refactor.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Рефакторинг')), body: const RefactorDemo())));
class RefactorDemo extends StatelessWidget {
const RefactorDemo({super.key});
Widget _buildItem(String title) => ListTile(leading: const Icon(Icons.star), title: Text(title));
@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
const Text('Было: метод _buildItem()'),
_buildItem('Пункт 1'),
const Divider(),
const Text('Стало: отдельный StatelessWidget ItemTile'),
const ItemTile(title: 'Пункт 1'),
const Divider(),
const Text('Выигрыш: у виджета есть собственный Element и граница пересборки, а конструктор с const позволяет Flutter не вызывать build() повторно, если конфигурация не изменилась. Метод всегда выполняется заново целиком при каждом build() родителя.'),
],
);
}
}
class ItemTile extends StatelessWidget {
const ItemTile({super.key, required this.title});
final String title;
@override
Widget build(BuildContext context) => ListTile(leading: const Icon(Icons.star), title: Text(title));
}
```

### Задание 1.5. Тестирование константности: const блокирует повторный build()

Файл `topic_1/1_5_const_rebuild_test/const_rebuild_test.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('const и build()')), body: const ConstDemo())));
class BuildCounter extends StatelessWidget {
const BuildCounter({super.key, required this.label});
static final Map<String, int> counts = <String, int>{};
final String label;
@override
Widget build(BuildContext context) {
counts[label] = (counts[label] ?? 0) + 1;
return Text('$label: build() вызван ${counts[label]} раз');
}
}
class ConstDemo extends StatefulWidget {
const ConstDemo({super.key});
@override
State<ConstDemo> createState() => _ConstDemoState();
}
class _ConstDemoState extends State<ConstDemo> {
int _tick = 0;
@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
const BuildCounter(label: 'с const'),
BuildCounter(label: 'без const'),
Text('setState родителя вызван: $_tick раз'),
FilledButton(onPressed: () => setState(() => _tick++), child: const Text('Перерисовать родителя')),
const SizedBox(height: 16),
const Text('Проверка в IDE: включите Flutter Inspector, Track Widget Rebuilds. Виджет без const подсвечивается как пересобранный при каждом нажатии, виджет с const остаётся нетронутым.'),
],
);
}
}
```


## Тема 2. StatefulWidget и исчерпывающий жизненный цикл State

### Задание 2.1. Таймер на базе StatefulWidget

Файл `topic_2/2_1_stopwatch_timer/stopwatch_timer.dart`:

```dart
import 'dart:async';
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Секундомер')), body: const Center(child: StopwatchWidget()))));
class StopwatchWidget extends StatefulWidget {
const StopwatchWidget({super.key});
@override
State<StopwatchWidget> createState() => _StopwatchWidgetState();
}
class _StopwatchWidgetState extends State<StopwatchWidget> {
Timer? _timer;
int _ticks = 0;
void _start() {
if (_timer != null) return;
_timer = Timer.periodic(const Duration(milliseconds: 100), (_) => setState(() => _ticks++));
}
void _pause() {
_timer?.cancel();
_timer = null;
}
void _reset() {
_pause();
setState(() => _ticks = 0);
}
@override
void dispose() {
_timer?.cancel();
super.dispose();
}
@override
Widget build(BuildContext context) {
final minutes = (_ticks ~/ 600).toString().padLeft(2, '0');
final seconds = ((_ticks ~/ 10) % 60).toString().padLeft(2, '0');
return Column(
mainAxisSize: MainAxisSize.min,
children: [
Text('$minutes:$seconds.${_ticks % 10}', style: const TextStyle(fontSize: 48, fontFeatures: [FontFeature.tabularFigures()])),
const SizedBox(height: 12),
Row(mainAxisSize: MainAxisSize.min, children: [FilledButton(onPressed: _start, child: const Text('Старт')), const SizedBox(width: 8), OutlinedButton(onPressed: _pause, child: const Text('Пауза')), const SizedBox(width: 8), TextButton(onPressed: _reset, child: const Text('Сброс'))]),
],
);
}
}
```

### Задание 2.2. Эксперимент с утечкой памяти: таймер без cancel()

Файл `topic_2/2_2_timer_leak/timer_leak.dart`:

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Утечка таймера')), body: const LeakPage())));
class LeakStats {
static int active = 0;
}
class LeakyTimerWidget extends StatefulWidget {
const LeakyTimerWidget({super.key, required this.fixed});
final bool fixed;
@override
State<LeakyTimerWidget> createState() => _LeakyTimerWidgetState();
}
class _LeakyTimerWidgetState extends State<LeakyTimerWidget> {
Timer? _timer;
int _ticks = 0;
@override
void initState() {
super.initState();
LeakStats.active++;
_timer = Timer.periodic(const Duration(seconds: 1), (_) {
_ticks++;
if (mounted) setState(() {});
});
}
@override
void dispose() {
if (widget.fixed) {
_timer?.cancel();
LeakStats.active--;
}
super.dispose();
}
@override
Widget build(BuildContext context) => Text('Тиков: $_ticks');
}
class LeakPage extends StatefulWidget {
const LeakPage({super.key});
@override
State<LeakPage> createState() => _LeakPageState();
}
class _LeakPageState extends State<LeakPage> {
bool _open = false;
bool _fixed = false;
@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(16),
children: [
SwitchListTile(title: const Text('Отменять таймер в dispose()'), value: _fixed, onChanged: (value) => setState(() => _fixed = value)),
FilledButton(onPressed: () => setState(() => _open = !_open), child: Text(_open ? 'Закрыть экран' : 'Открыть экран')),
Text('Активных таймеров: ${LeakStats.active}. Откройте и закройте экран 10 раз при выключенном переключателе: счётчик вырастет до 10.'),
const Text('В DevTools (Memory) число живых экземпляров состояния растёт при каждом открытии, потому что таймер удерживает State.'),
if (_open) LeakyTimerWidget(fixed: _fixed),
],
);
}
}
```

### Задание 2.3. Отслеживание изменений в didUpdateWidget: плавная смена цвета

Файл `topic_2/2_3_did_update_widget/did_update_widget.dart`:

```dart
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
```

### Задание 2.4. Поле ввода с TextEditingController

Файл `topic_2/2_4_text_controller_form/text_controller_form.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Форма отзыва')), body: const FeedbackForm())));
class FeedbackForm extends StatefulWidget {
const FeedbackForm({super.key});
@override
State<FeedbackForm> createState() => _FeedbackFormState();
}
class _FeedbackFormState extends State<FeedbackForm> {
late final TextEditingController _controller;
String _sent = '';
@override
void initState() {
super.initState();
_controller = TextEditingController();
}
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
TextField(controller: _controller, decoration: const InputDecoration(labelText: 'Ваш отзыв', border: OutlineInputBorder())),
const SizedBox(height: 12),
FilledButton(onPressed: () => setState(() => _sent = _controller.text), child: const Text('Отправить')),
Text('Отправлено: $_sent'),
],
),
);
}
}
```

### Задание 2.5. Безопасный вызов setState после задержки

Файл `topic_2/2_5_safe_set_state/safe_set_state.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Безопасный setState')), body: const Center(child: DelayedMessage()))));
class DelayedMessage extends StatefulWidget {
const DelayedMessage({super.key});
@override
State<DelayedMessage> createState() => _DelayedMessageState();
}
class _DelayedMessageState extends State<DelayedMessage> {
String _text = 'Ожидание';
Future<void> _load() async {
await Future<void>.delayed(const Duration(seconds: 2));
if (mounted) setState(() => _text = 'Данные получены');
}
@override
Widget build(BuildContext context) {
return Row(mainAxisSize: MainAxisSize.min, children: [FilledButton(onPressed: _load, child: const Text('Загрузить')), const SizedBox(width: 12), Text(_text)]);
}
}
```


## Тема 3. BuildContext: навигация по дереву и поиск предков

### Задание 3.1. Динамический цвет от темы

Файл `topic_3/3_1_theme_color_box/theme_color_box.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Цвет темы')), body: const ThemeColorBox())));
class ThemeColorBox extends StatelessWidget {
const ThemeColorBox({super.key});
@override
Widget build(BuildContext context) {
final scheme = Theme.of(context).colorScheme;
return Center(child: Container(width: 200, height: 100, color: scheme.primary, alignment: Alignment.center, child: Text('primary', style: TextStyle(color: scheme.onPrimary))));
}
}
```

### Задание 3.2. Определение ориентации через MediaQuery

Файл `topic_3/3_2_orientation_label/orientation_label.dart`:

```dart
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
```

### Задание 3.3. Показ SnackBar через ScaffoldMessenger

Файл `topic_3/3_3_snackbar_time/snackbar_time.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('SnackBar')), body: const SnackTimeButton())));
class SnackTimeButton extends StatelessWidget {
const SnackTimeButton({super.key});
@override
Widget build(BuildContext context) {
return Center(child: FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Нажато в ${TimeOfDay.now().format(context)}'))), child: const Text('Показать SnackBar')));
}
}
```

### Задание 3.4. Открытие Drawer через подконтекст Builder

Файл `topic_3/3_4_drawer_builder/drawer_builder.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const DrawerBuilderPage()));
class DrawerBuilderPage extends StatelessWidget {
const DrawerBuilderPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
drawer: const Drawer(child: Center(child: Text('Боковое меню'))),
body: Builder(builder: (inner) => Center(child: FilledButton(onPressed: () => Scaffold.of(inner).openDrawer(), child: const Text('Открыть Drawer')))),
);
}
}
```

### Задание 3.5. Поиск ближайшего состояния формы: Form.maybeOf

Файл `topic_3/3_5_form_maybe_of/form_maybe_of.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Form.maybeOf')), body: const FormMaybeOfPage())));
class ValidateButton extends StatelessWidget {
const ValidateButton({super.key});
@override
Widget build(BuildContext context) {
return FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(Form.maybeOf(context)?.validate() == true ? 'Форма корректна' : 'Есть ошибки'))), child: const Text('Проверить через Form.maybeOf'));
}
}
class FormMaybeOfPage extends StatelessWidget {
const FormMaybeOfPage({super.key});
String? _required(String? value) => value == null || value.trim().isEmpty ? 'Поле обязательно' : null;
@override
Widget build(BuildContext context) {
return Form(child: ListView(padding: const EdgeInsets.all(16), children: [TextFormField(decoration: const InputDecoration(labelText: 'Имя'), validator: _required), TextFormField(decoration: const InputDecoration(labelText: 'Город'), validator: _required), const SizedBox(height: 12), const ValidateButton()]));
}
}
```


## Тема 4. Ключи (Keys): сохранение состояния в динамических структурах

### Задание 4.1. Эксперимент со сдвигом состояния: список без Key

Файл `topic_4/4_1_state_shift_bug/state_shift_bug.dart`:

```dart
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Баг без Key')), body: const ShiftBugPage())));
class ColorTile extends StatefulWidget {
const ColorTile({super.key, required this.label});
final String label;
@override
State<ColorTile> createState() => _ColorTileState();
}
class _ColorTileState extends State<ColorTile> {
final Color _color = Colors.primaries[Random().nextInt(Colors.primaries.length)];
@override
Widget build(BuildContext context) {
return Container(width: 90, height: 90, margin: const EdgeInsets.all(4), color: _color, alignment: Alignment.center, child: Text(widget.label, style: const TextStyle(color: Colors.white, fontSize: 28)));
}
}
class ShiftBugPage extends StatefulWidget {
const ShiftBugPage({super.key});
@override
State<ShiftBugPage> createState() => _ShiftBugPageState();
}
class _ShiftBugPageState extends State<ShiftBugPage> {
List<String> _labels = ['A', 'B'];
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
Row(children: [for (final label in _labels) ColorTile(label: label)]),
FilledButton(onPressed: () => setState(() => _labels = _labels.reversed.toList()), child: const Text('Поменять местами')),
const Text('Буквы меняются местами, а цвета остаются на старых позициях: без Key Flutter сопоставляет элементы по типу и порядку, поэтому State не перемещается.'),
],
),
);
}
}
```

### Задание 4.2. Исправление бага через ValueKey

Файл `topic_4/4_2_value_key_fix/value_key_fix.dart`:

```dart
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('ValueKey')), body: const ValueKeyPage())));
class ColorTile extends StatefulWidget {
const ColorTile({super.key, required this.label});
final String label;
@override
State<ColorTile> createState() => _ColorTileState();
}
class _ColorTileState extends State<ColorTile> {
final Color _color = Colors.primaries[Random().nextInt(Colors.primaries.length)];
@override
Widget build(BuildContext context) {
return Container(width: 90, height: 90, margin: const EdgeInsets.all(4), color: _color, alignment: Alignment.center, child: Text(widget.label, style: const TextStyle(color: Colors.white, fontSize: 28)));
}
}
class ValueKeyPage extends StatefulWidget {
const ValueKeyPage({super.key});
@override
State<ValueKeyPage> createState() => _ValueKeyPageState();
}
class _ValueKeyPageState extends State<ValueKeyPage> {
List<String> _labels = ['A', 'B'];
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
Row(children: [for (final label in _labels) ColorTile(key: ValueKey(label), label: label)]),
FilledButton(onPressed: () => setState(() => _labels = _labels.reversed.toList()), child: const Text('Поменять местами')),
const Text('С ValueKey цвета перемещаются вместе с плитками.'),
],
),
);
}
}
```

### Задание 4.3. Управление формой через GlobalKey

Файл `topic_4/4_3_global_key_form/global_key_form.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('GlobalKey формы')), body: const EmailFormPage())));
class EmailFormPage extends StatefulWidget {
const EmailFormPage({super.key});
@override
State<EmailFormPage> createState() => _EmailFormPageState();
}
class _EmailFormPageState extends State<EmailFormPage> {
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
@override
Widget build(BuildContext context) {
return Form(
key: _formKey,
child: ListView(
padding: const EdgeInsets.all(16),
children: [
TextFormField(decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()), validator: (value) => value == null || !value.contains('@') ? 'Некорректный email' : null),
const SizedBox(height: 12),
FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_formKey.currentState!.validate() ? 'Форма корректна' : 'Есть ошибки'))), child: const Text('Проверить')),
],
),
);
}
}
```

### Задание 4.4. Сброс состояния через UniqueKey

Файл `topic_4/4_4_unique_key_reset/unique_key_reset.dart`:

```dart
import 'dart:async';
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('UniqueKey')), body: const UniqueKeyPage())));
class StopwatchWidget extends StatefulWidget {
const StopwatchWidget({super.key});
@override
State<StopwatchWidget> createState() => _StopwatchWidgetState();
}
class _StopwatchWidgetState extends State<StopwatchWidget> {
Timer? _timer;
int _ticks = 0;
void _start() {
if (_timer != null) return;
_timer = Timer.periodic(const Duration(milliseconds: 100), (_) => setState(() => _ticks++));
}
void _pause() {
_timer?.cancel();
_timer = null;
}
void _reset() {
_pause();
setState(() => _ticks = 0);
}
@override
void dispose() {
_timer?.cancel();
super.dispose();
}
@override
Widget build(BuildContext context) {
final minutes = (_ticks ~/ 600).toString().padLeft(2, '0');
final seconds = ((_ticks ~/ 10) % 60).toString().padLeft(2, '0');
return Column(
mainAxisSize: MainAxisSize.min,
children: [
Text('$minutes:$seconds.${_ticks % 10}', style: const TextStyle(fontSize: 48, fontFeatures: [FontFeature.tabularFigures()])),
const SizedBox(height: 12),
Row(mainAxisSize: MainAxisSize.min, children: [FilledButton(onPressed: _start, child: const Text('Старт')), const SizedBox(width: 8), OutlinedButton(onPressed: _pause, child: const Text('Пауза')), const SizedBox(width: 8), TextButton(onPressed: _reset, child: const Text('Сброс'))]),
],
);
}
}
class UniqueKeyPage extends StatefulWidget {
const UniqueKeyPage({super.key});
@override
State<UniqueKeyPage> createState() => _UniqueKeyPageState();
}
class _UniqueKeyPageState extends State<UniqueKeyPage> {
Key _key = UniqueKey();
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [StopwatchWidget(key: _key), const SizedBox(height: 16), OutlinedButton(onPressed: () => setState(() => _key = UniqueKey()), child: const Text('Перезапустить с нуля (новый UniqueKey)'))]));
}
}
```

### Задание 4.5. Вычисление абсолютных координат кнопки

Файл `topic_4/4_5_button_coordinates/button_coordinates.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Координаты')), body: const CoordinatesPage())));
class CoordinatesPage extends StatefulWidget {
const CoordinatesPage({super.key});
@override
State<CoordinatesPage> createState() => _CoordinatesPageState();
}
class _CoordinatesPageState extends State<CoordinatesPage> {
final GlobalKey _buttonKey = GlobalKey();
String _text = 'Нажмите кнопку';
void _measure() {
final box = _buttonKey.currentContext?.findRenderObject() as RenderBox?;
if (box == null) return;
final offset = box.localToGlobal(Offset.zero);
final ratio = MediaQuery.devicePixelRatioOf(context);
setState(() => _text = 'Логические: X=${offset.dx.round()}, Y=${offset.dy.round()}, размер ${box.size.width.round()}x${box.size.height.round()}\nФизические пиксели: X=${(offset.dx * ratio).round()}, Y=${(offset.dy * ratio).round()}');
}
@override
Widget build(BuildContext context) {
return Padding(padding: const EdgeInsets.all(16), child: Column(children: [const SizedBox(height: 80), ElevatedButton(key: _buttonKey, onPressed: _measure, child: const Text('Вычислить координаты')), const SizedBox(height: 16), Text(_text)]));
}
}
```


## Тема 5. Базовый анатомический каркас: MaterialApp и Scaffold

### Задание 5.1. Прозрачный AppBar с тёмными иконками статус-бара

Файл `topic_5/5_1_transparent_app_bar/transparent_app_bar.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const TransparentAppBarPage()));
class TransparentAppBarPage extends StatelessWidget {
const TransparentAppBarPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
extendBodyBehindAppBar: true,
appBar: AppBar(title: const Text('Прозрачный AppBar'), backgroundColor: Colors.transparent, elevation: 0, systemOverlayStyle: SystemUiOverlayStyle.dark),
body: Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.lightBlue, Colors.white])), child: const Center(child: Text('Содержимое под AppBar'))),
);
}
}
```

### Задание 5.2. Центрированная плавающая кнопка centerDocked

Файл `topic_5/5_2_center_docked_fab/center_docked_fab.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const CenterDockedPage()));
class CenterDockedPage extends StatelessWidget {
const CenterDockedPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
body: const Center(child: Text('Кнопка стоит в вырезе по центру')),
floatingActionButton: FloatingActionButton(onPressed: () {}, child: const Icon(Icons.add)),
floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
bottomNavigationBar: BottomAppBar(shape: const CircularNotchedRectangle(), notchMargin: 6, child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [IconButton(icon: const Icon(Icons.home), onPressed: () {}), IconButton(icon: const Icon(Icons.person), onPressed: () {})])),
);
}
}
```

### Задание 5.3. Боковое меню Drawer с UserAccountsDrawerHeader

Файл `topic_5/5_3_drawer_menu/drawer_menu.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const DrawerPage()));
class DrawerPage extends StatelessWidget {
const DrawerPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Drawer')),
drawer: Drawer(child: ListView(children: const [UserAccountsDrawerHeader(accountName: Text('Иван Иванов'), accountEmail: Text('ivan@example.com')), ListTile(leading: Icon(Icons.home), title: Text('Главная')), ListTile(leading: Icon(Icons.book), title: Text('Мои курсы')), ListTile(leading: Icon(Icons.settings), title: Text('Настройки'))])),
body: const Center(child: Text('Потяните от левого края или нажмите на иконку меню')),
);
}
}
```

### Задание 5.4. Нижний лист действий: showModalBottomSheet

Файл `topic_5/5_4_modal_bottom_sheet/modal_bottom_sheet.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('BottomSheet')), body: const BottomSheetPage())));
class BottomSheetPage extends StatelessWidget {
const BottomSheetPage({super.key});
@override
Widget build(BuildContext context) {
return Center(child: FilledButton(onPressed: () => showModalBottomSheet<void>(context: context, builder: (_) => const SizedBox(height: 220, child: Center(child: Text('Нижний лист действий')))), child: const Text('Открыть BottomSheet')));
}
}
```

### Задание 5.5. Безопасная зона SafeArea

Файл `topic_5/5_5_safe_area/safe_area.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const SafeAreaPage()));
class SafeAreaPage extends StatelessWidget {
const SafeAreaPage({super.key});
@override
Widget build(BuildContext context) {
final padding = MediaQuery.paddingOf(context);
return Scaffold(
body: SafeArea(
child: Container(
color: Colors.amber.shade100,
width: double.infinity,
padding: const EdgeInsets.all(16),
child: Text('SafeArea отодвигает содержимое от системных областей: выреза камеры, статус-бара и индикатора жестов, чтобы текст и кнопки не оказались под ними.\nОтступы устройства: верх ${padding.top}, низ ${padding.bottom}, лево ${padding.left}, право ${padding.right}'),
),
),
);
}
}
```


## Блок 1 (задания 1–10). StatelessWidget, декомпозиция и чистый UI

### Блок 1. Задание 1. Визитка специалиста

Файл `block_1/b01_specialist_card/specialist_card.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Визитка')), body: const Padding(padding: EdgeInsets.all(16), child: SpecialistCard(name: 'Анна Смирнова', position: 'Flutter-разработчик')))));
class SpecialistCard extends StatelessWidget {
const SpecialistCard({super.key, required this.name, required this.position, this.onContact});
final String name;
final String position;
final VoidCallback? onContact;
@override
Widget build(BuildContext context) {
final initials = name.split(' ').map((part) => part[0]).take(2).join();
return Card(
child: Padding(
padding: const EdgeInsets.all(16),
child: Row(
children: [
CircleAvatar(radius: 32, child: Text(initials, style: const TextStyle(fontSize: 22))),
const SizedBox(width: 16),
Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Chip(label: Text(position))])),
FilledButton.icon(onPressed: onContact ?? () {}, icon: const Icon(Icons.chat), label: const Text('Связаться')),
],
),
),
);
}
}
```

### Блок 1. Задание 2. Плитка характеристик товара

Файл `block_1/b02_spec_tile/spec_tile.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Характеристики')), body: ListView(children: const [SpecTile(icon: Icons.memory, title: 'Процессор', value: '8 ядер'), SpecTile(icon: Icons.battery_full, title: 'Аккумулятор', value: '5000 мА·ч'), SpecTile(icon: Icons.scale, title: 'Вес', value: '190 г')]))));
class SpecTile extends StatelessWidget {
const SpecTile({super.key, required this.icon, required this.title, required this.value});
final IconData icon;
final String title;
final String value;
@override
Widget build(BuildContext context) {
return ListTile(leading: Icon(icon), title: Text(title), trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)));
}
}
```

### Блок 1. Задание 3. Рейтинг звёздами

Файл `block_1/b03_star_rating/star_rating.dart`:

```dart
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
```

### Блок 1. Задание 4. Бейдж статуса заказа

Файл `block_1/b04_order_status_badge/order_status_badge.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Статусы')), body: const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [OrderStatusBadge(status: OrderStatus.delivered), SizedBox(height: 8), OrderStatusBadge(status: OrderStatus.processing), SizedBox(height: 8), OrderStatusBadge(status: OrderStatus.cancelled)])))));
enum OrderStatus { delivered, processing, cancelled }
class OrderStatusBadge extends StatelessWidget {
const OrderStatusBadge({super.key, required this.status});
final OrderStatus status;
@override
Widget build(BuildContext context) {
final color = switch (status) {
OrderStatus.delivered => Colors.green,
OrderStatus.processing => Colors.amber,
OrderStatus.cancelled => Colors.red,
};
final label = switch (status) {
OrderStatus.delivered => 'Доставлен',
OrderStatus.processing => 'В обработке',
OrderStatus.cancelled => 'Отменён',
};
return Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12), border: Border.all(color: color)), child: Text(label, style: TextStyle(color: color.shade800, fontWeight: FontWeight.bold)));
}
}
```

### Блок 1. Задание 5. Индикатор прогресса с процентами внутри полосы

Файл `block_1/b05_percent_progress_bar/percent_progress_bar.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Прогресс')), body: const Padding(padding: EdgeInsets.all(16), child: Column(children: [PercentBar(value: 0.35), SizedBox(height: 12), PercentBar(value: 0.8)])))));
class PercentBar extends StatelessWidget {
const PercentBar({super.key, required this.value});
final double value;
@override
Widget build(BuildContext context) {
return ClipRRect(
borderRadius: BorderRadius.circular(12),
child: SizedBox(
height: 28,
child: Stack(
fit: StackFit.expand,
children: [
LinearProgressIndicator(value: value, minHeight: 28),
Center(child: Text('${(value * 100).round()}%', style: const TextStyle(fontWeight: FontWeight.bold))),
],
),
),
);
}
}
```

### Блок 1. Задание 6. Цитата с декоративной линией

Файл `block_1/b06_quote_block/quote_block.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Цитата')), body: const Padding(padding: EdgeInsets.all(16), child: QuoteBlock(text: 'Простота — высшая степень совершенства.', color: Colors.teal)))));
class QuoteBlock extends StatelessWidget {
const QuoteBlock({super.key, required this.text, required this.color});
final String text;
final Color color;
@override
Widget build(BuildContext context) {
return IntrinsicHeight(
child: Row(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
Container(width: 4, color: color),
const SizedBox(width: 12),
Expanded(child: Text(text, style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 18))),
],
),
);
}
}
```

### Блок 1. Задание 7. Карточка баланса банковской карты

Файл `block_1/b07_bank_card/bank_card.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Карта')), body: const Padding(padding: EdgeInsets.all(16), child: BankCard(number: '4276123456781234', balance: 128450.75)))));
class BankCard extends StatelessWidget {
const BankCard({super.key, required this.number, required this.balance});
final String number;
final double balance;
String get masked => '**** **** **** ${number.substring(number.length - 4)}';
@override
Widget build(BuildContext context) {
return Container(
height: 190,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF6750A4), Color(0xFF1E88E5)])),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
const Text('Баланс', style: TextStyle(color: Colors.white70)),
Text('${balance.toStringAsFixed(2)} ₽', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
Text(masked, style: const TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 2)),
],
),
);
}
}
```

### Блок 1. Задание 8. Элемент списка настроек с виджетом действия справа

Файл `block_1/b08_setting_tile/setting_tile.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Настройки')), body: const SettingsDemo())));
class SettingTile extends StatelessWidget {
const SettingTile({super.key, required this.icon, required this.title, required this.action});
final IconData icon;
final String title;
final Widget action;
@override
Widget build(BuildContext context) => ListTile(leading: Icon(icon), title: Text(title), trailing: action);
}
class SettingsDemo extends StatefulWidget {
const SettingsDemo({super.key});
@override
State<SettingsDemo> createState() => _SettingsDemoState();
}
class _SettingsDemoState extends State<SettingsDemo> {
bool _push = true;
@override
Widget build(BuildContext context) {
return ListView(
children: [
SettingTile(icon: Icons.notifications, title: 'Уведомления', action: Switch(value: _push, onChanged: (value) => setState(() => _push = value))),
const SettingTile(icon: Icons.language, title: 'Язык', action: Text('Русский')),
const SettingTile(icon: Icons.lock, title: 'Безопасность', action: Icon(Icons.chevron_right)),
],
);
}
}
```

### Блок 1. Задание 9. Тег категории со счётчиком товаров

Файл `block_1/b09_category_tag/category_tag.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Категории')), body: const CategoriesDemo())));
class CategoryTag extends StatelessWidget {
const CategoryTag({super.key, required this.name, required this.count, required this.onTap});
final String name;
final int count;
final VoidCallback onTap;
@override
Widget build(BuildContext context) {
return InkWell(
borderRadius: BorderRadius.circular(24),
onTap: onTap,
child: Container(
padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey)),
child: Row(mainAxisSize: MainAxisSize.min, children: [Text(name), const SizedBox(width: 8), CircleAvatar(radius: 12, backgroundColor: Colors.grey.shade400, child: Text('$count', style: const TextStyle(fontSize: 12, color: Colors.white)))]),
),
);
}
}
class CategoriesDemo extends StatefulWidget {
const CategoriesDemo({super.key});
@override
State<CategoriesDemo> createState() => _CategoriesDemoState();
}
class _CategoriesDemoState extends State<CategoriesDemo> {
String _selected = 'не выбрана';
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
Wrap(spacing: 8, children: [for (final entry in {'Телефоны': 24, 'Ноутбуки': 12, 'Наушники': 31}.entries) CategoryTag(name: entry.key, count: entry.value, onTap: () => setState(() => _selected = entry.key))]),
const SizedBox(height: 16),
Text('Выбрана: $_selected'),
],
),
);
}
}
```

### Блок 1. Задание 10. Экран пустой выдачи (Empty State)

Файл `block_1/b10_empty_state/empty_state.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Поиск')), body: EmptyState(onReset: () => debugPrint('фильтр сброшен')))));
class EmptyState extends StatelessWidget {
const EmptyState({super.key, required this.onReset});
final VoidCallback onReset;
@override
Widget build(BuildContext context) {
return Center(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.grey.shade200), child: const Icon(Icons.search_off, size: 64, color: Colors.grey)),
const SizedBox(height: 16),
const Text('Ничего не найдено', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
const SizedBox(height: 16),
FilledButton(onPressed: onReset, child: const Text('Сбросить фильтр')),
],
),
);
}
}
```


## Блок 2 (задания 11–20). StatefulWidget и тонкости жизненного цикла

### Блок 2. Задание 11. Интерактивная кнопка-лайк

Файл `block_2/b11_like_button/like_button.dart`:

```dart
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
```

### Блок 2. Задание 12. Секундомер тренировки

Файл `block_2/b12_workout_stopwatch/workout_stopwatch.dart`:

```dart
import 'dart:async';
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Тренировка')), body: const Center(child: StopwatchWidget()))));
class StopwatchWidget extends StatefulWidget {
const StopwatchWidget({super.key});
@override
State<StopwatchWidget> createState() => _StopwatchWidgetState();
}
class _StopwatchWidgetState extends State<StopwatchWidget> {
Timer? _timer;
int _ticks = 0;
void _start() {
if (_timer != null) return;
_timer = Timer.periodic(const Duration(milliseconds: 100), (_) => setState(() => _ticks++));
}
void _pause() {
_timer?.cancel();
_timer = null;
}
void _reset() {
_pause();
setState(() => _ticks = 0);
}
@override
void dispose() {
_timer?.cancel();
super.dispose();
}
@override
Widget build(BuildContext context) {
final minutes = (_ticks ~/ 600).toString().padLeft(2, '0');
final seconds = ((_ticks ~/ 10) % 60).toString().padLeft(2, '0');
return Column(
mainAxisSize: MainAxisSize.min,
children: [
Text('$minutes:$seconds.${_ticks % 10}', style: const TextStyle(fontSize: 48, fontFeatures: [FontFeature.tabularFigures()])),
const SizedBox(height: 12),
Row(mainAxisSize: MainAxisSize.min, children: [FilledButton(onPressed: _start, child: const Text('Старт')), const SizedBox(width: 8), OutlinedButton(onPressed: _pause, child: const Text('Пауза')), const SizedBox(width: 8), TextButton(onPressed: _reset, child: const Text('Сброс'))]),
],
);
}
}
```

### Блок 2. Задание 13. Аккордеон (сворачиваемый блок)

Файл `block_2/b13_accordion/accordion.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Аккордеон')), body: const Padding(padding: EdgeInsets.all(16), child: Accordion(title: 'Условия доставки', text: 'Доставка по городу занимает до двух дней. Самовывоз доступен бесплатно из любого пункта выдачи.')))));
class Accordion extends StatefulWidget {
const Accordion({super.key, required this.title, required this.text});
final String title;
final String text;
@override
State<Accordion> createState() => _AccordionState();
}
class _AccordionState extends State<Accordion> {
bool _open = false;
@override
Widget build(BuildContext context) {
return Card(
child: Column(
children: [
ListTile(title: Text(widget.title), trailing: AnimatedRotation(turns: _open ? 0.5 : 0, duration: const Duration(milliseconds: 250), child: const Icon(Icons.expand_more)), onTap: () => setState(() => _open = !_open)),
AnimatedSize(duration: const Duration(milliseconds: 250), curve: Curves.easeInOut, child: _open ? Padding(padding: const EdgeInsets.all(16), child: Text(widget.text)) : const SizedBox(width: double.infinity)),
],
),
);
}
}
```

### Блок 2. Задание 14. Поле ввода с маской телефона

Файл `block_2/b14_phone_mask/phone_mask.dart`:

```dart
import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Телефон')), body: const PhoneField())));
String formatPhone(String input) {
var digits = input.replaceAll(RegExp(r'\D'), '');
if (digits.startsWith('7') || digits.startsWith('8')) digits = digits.substring(1);
if (digits.length > 10) digits = digits.substring(0, 10);
final buffer = StringBuffer('+7');
if (digits.isNotEmpty) buffer.write(' (${digits.substring(0, min(3, digits.length))}');
if (digits.length >= 3) buffer.write(')');
if (digits.length > 3) buffer.write(' ${digits.substring(3, min(6, digits.length))}');
if (digits.length > 6) buffer.write('-${digits.substring(6, min(8, digits.length))}');
if (digits.length > 8) buffer.write('-${digits.substring(8)}');
return buffer.toString();
}
class PhoneField extends StatefulWidget {
const PhoneField({super.key});
@override
State<PhoneField> createState() => _PhoneFieldState();
}
class _PhoneFieldState extends State<PhoneField> {
final TextEditingController _controller = TextEditingController();
void _onChanged() {
final formatted = formatPhone(_controller.text);
if (formatted != _controller.text) {
_controller.value = TextEditingValue(text: formatted, selection: TextSelection.collapsed(offset: formatted.length));
}
}
@override
void initState() {
super.initState();
_controller.addListener(_onChanged);
}
@override
void dispose() {
_controller.removeListener(_onChanged);
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Padding(padding: const EdgeInsets.all(16), child: TextField(controller: _controller, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Телефон', hintText: '+7 (999) 123-45-67', border: OutlineInputBorder())));
}
}
```

### Блок 2. Задание 15. Детектор сворачивания приложения (WidgetsBindingObserver)

Файл `block_2/b15_lifecycle_observer/lifecycle_observer.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Жизненный цикл приложения')), body: const LifecycleDemo())));
class LifecycleDemo extends StatefulWidget {
const LifecycleDemo({super.key});
@override
State<LifecycleDemo> createState() => _LifecycleDemoState();
}
class _LifecycleDemoState extends State<LifecycleDemo> with WidgetsBindingObserver {
final List<String> _events = <String>[];
@override
void initState() {
super.initState();
WidgetsBinding.instance.addObserver(this);
}
@override
void didChangeAppLifecycleState(AppLifecycleState state) {
setState(() => _events.insert(0, '${TimeOfDay.now().format(context)}: ${state.name}'));
}
@override
void dispose() {
WidgetsBinding.instance.removeObserver(this);
super.dispose();
}
@override
Widget build(BuildContext context) {
return ListView(children: [const ListTile(title: Text('Сверните и разверните приложение')), ..._events.map((event) => ListTile(dense: true, title: Text(event)))]);
}
}
```

### Блок 2. Задание 16. Счётчик символов в реальном времени

Файл `block_2/b16_char_counter/char_counter.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Отзыв')), body: const Padding(padding: EdgeInsets.all(16), child: CharCounterField(limit: 200)))));
class CharCounterField extends StatefulWidget {
const CharCounterField({super.key, required this.limit});
final int limit;
@override
State<CharCounterField> createState() => _CharCounterFieldState();
}
class _CharCounterFieldState extends State<CharCounterField> {
final TextEditingController _controller = TextEditingController();
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
final left = widget.limit - _controller.text.length;
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
TextField(controller: _controller, maxLength: widget.limit, maxLines: 4, onChanged: (_) => setState(() {}), decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Отзыв', counterText: '')),
Text('Осталось $left из ${widget.limit}', style: TextStyle(color: left < 20 ? Colors.red : Colors.grey)),
],
);
}
}
```

### Блок 2. Задание 17. Динамический переключатель вкладок (Custom Tab)

Файл `block_2/b17_custom_tabs/custom_tabs.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Свои вкладки')), body: const CustomTabs())));
class CustomTabs extends StatefulWidget {
const CustomTabs({super.key});
@override
State<CustomTabs> createState() => _CustomTabsState();
}
class _CustomTabsState extends State<CustomTabs> {
static const List<String> _titles = <String>['Описание', 'Отзывы', 'Доставка'];
int _index = 0;
@override
Widget build(BuildContext context) {
final color = Theme.of(context).colorScheme.primary;
return Column(
children: [
Row(
children: [
for (var i = 0; i < _titles.length; i++)
Expanded(
child: InkWell(
onTap: () => setState(() => _index = i),
child: AnimatedContainer(
duration: const Duration(milliseconds: 200),
padding: const EdgeInsets.symmetric(vertical: 14),
decoration: BoxDecoration(border: Border(bottom: BorderSide(color: _index == i ? color : Colors.transparent, width: 3))),
child: Text(_titles[i], textAlign: TextAlign.center, style: TextStyle(fontWeight: _index == i ? FontWeight.bold : FontWeight.normal, color: _index == i ? color : Colors.grey)),
),
),
),
],
),
Expanded(child: IndexedStack(index: _index, children: const [Center(child: Text('Текст описания')), Center(child: Text('Список отзывов')), Center(child: Text('Условия доставки'))])),
],
);
}
}
```

### Блок 2. Задание 18. Интерактивный ползунок громкости

Файл `block_2/b18_volume_slider/volume_slider.dart`:

```dart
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
```

### Блок 2. Задание 19. Переключатель видимости пароля

Файл `block_2/b19_password_visibility/password_visibility.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Пароль')), body: const Padding(padding: EdgeInsets.all(16), child: PasswordField()))));
class PasswordField extends StatefulWidget {
const PasswordField({super.key});
@override
State<PasswordField> createState() => _PasswordFieldState();
}
class _PasswordFieldState extends State<PasswordField> {
bool _hidden = true;
@override
Widget build(BuildContext context) {
return TextField(
obscureText: _hidden,
decoration: InputDecoration(labelText: 'Пароль', border: const OutlineInputBorder(), suffixIcon: IconButton(icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => _hidden = !_hidden))),
);
}
}
```

### Блок 2. Задание 20. Автоматический переход фокуса между полями SMS-кода

Файл `block_2/b20_otp_fields/otp_fields.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('SMS-код')), body: const Center(child: OtpFields()))));
class OtpFields extends StatefulWidget {
const OtpFields({super.key});
@override
State<OtpFields> createState() => _OtpFieldsState();
}
class _OtpFieldsState extends State<OtpFields> {
final List<TextEditingController> _controllers = List<TextEditingController>.generate(4, (_) => TextEditingController());
final List<FocusNode> _nodes = List<FocusNode>.generate(4, (_) => FocusNode());
@override
void dispose() {
for (final controller in _controllers) {
controller.dispose();
}
for (final node in _nodes) {
node.dispose();
}
super.dispose();
}
void _onChanged(int index, String value) {
if (value.isNotEmpty && index < 3) _nodes[index + 1].requestFocus();
if (value.isEmpty && index > 0) _nodes[index - 1].requestFocus();
}
@override
Widget build(BuildContext context) {
return Row(
mainAxisSize: MainAxisSize.min,
children: [
for (var i = 0; i < 4; i++)
Container(
width: 56,
margin: const EdgeInsets.all(6),
child: TextField(controller: _controllers[i], focusNode: _nodes[i], textAlign: TextAlign.center, keyboardType: TextInputType.number, maxLength: 1, style: const TextStyle(fontSize: 24), decoration: const InputDecoration(counterText: '', border: OutlineInputBorder()), onChanged: (value) => _onChanged(i, value)),
),
],
);
}
}
```


## Блок 3 (задания 21–30). BuildContext, темы и Inherited-навигация

### Блок 3. Задание 21. Адаптивный размер шрифта под ширину экрана

Файл `block_3/b21_responsive_font/responsive_font.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Адаптивный шрифт')), body: const ResponsiveTitle())));
class ResponsiveTitle extends StatelessWidget {
const ResponsiveTitle({super.key});
@override
Widget build(BuildContext context) {
final width = MediaQuery.sizeOf(context).width;
return Center(child: Text('Заголовок ${(width * 0.05).toStringAsFixed(1)}', style: TextStyle(fontSize: width * 0.05, fontWeight: FontWeight.bold)));
}
}
```

### Блок 3. Задание 22. Кастомный диалог подтверждения

Файл `block_3/b22_confirm_dialog/confirm_dialog.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Диалог')), body: const ConfirmDemo())));
Future<bool?> showConfirmDialog(BuildContext context) {
return showDialog<bool>(
context: context,
builder: (context) => AlertDialog(
title: const Text('Подтверждение'),
content: const Text('Удалить запись без возможности восстановления?'),
actions: [
TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Отмена')),
FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Удалить')),
],
),
);
}
class ConfirmDemo extends StatefulWidget {
const ConfirmDemo({super.key});
@override
State<ConfirmDemo> createState() => _ConfirmDemoState();
}
class _ConfirmDemoState extends State<ConfirmDemo> {
String _result = 'Ответа ещё нет';
Future<void> _ask() async {
final answer = await showConfirmDialog(context);
if (!mounted) return;
setState(() => _result = 'Ответ: ${answer ?? 'диалог закрыт без выбора'}');
}
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [FilledButton(onPressed: _ask, child: const Text('Удалить')), const SizedBox(height: 12), Text(_result)]));
}
}
```

### Блок 3. Задание 23. SnackBar с кнопкой отмены действия (Undo)

Файл `block_3/b23_snackbar_undo/snackbar_undo.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Undo')), body: const UndoDemo())));
class UndoDemo extends StatefulWidget {
const UndoDemo({super.key});
@override
State<UndoDemo> createState() => _UndoDemoState();
}
class _UndoDemoState extends State<UndoDemo> {
final List<String> _items = <String>['Письмо 1', 'Письмо 2', 'Письмо 3'];
void _delete(int index) {
final removed = _items[index];
setState(() => _items.removeAt(index));
ScaffoldMessenger.of(context).hideCurrentSnackBar();
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Удалено: $removed'), action: SnackBarAction(label: 'Отменить действие', onPressed: () => setState(() => _items.insert(index, removed)))));
}
@override
Widget build(BuildContext context) {
return ListView.builder(itemCount: _items.length, itemBuilder: (context, index) => ListTile(title: Text(_items[index]), trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => _delete(index))));
}
}
```

### Блок 3. Задание 24. Проверка активности тёмной темы платформы

Файл `block_3/b24_dark_theme_label/dark_theme_label.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Тёмная тема')), body: const DarkThemeLabel())));
class DarkThemeLabel extends StatelessWidget {
const DarkThemeLabel({super.key});
@override
Widget build(BuildContext context) {
final dark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
return Center(child: Text(dark ? 'Активна темная тема' : 'Активна светлая тема', style: const TextStyle(fontSize: 24)));
}
}
```

### Блок 3. Задание 25. Глубокий поиск формы: вложенный виджет вызывает reset()

Файл `block_3/b25_form_reset_nested/form_reset_nested.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('reset() формы')), body: const FormResetPage())));
class ResetButton extends StatelessWidget {
const ResetButton({super.key});
@override
Widget build(BuildContext context) => OutlinedButton(onPressed: () => Form.maybeOf(context)?.reset(), child: const Text('Сбросить форму'));
}
class FormResetPage extends StatelessWidget {
const FormResetPage({super.key});
@override
Widget build(BuildContext context) {
return Form(child: ListView(padding: const EdgeInsets.all(16), children: [TextFormField(decoration: const InputDecoration(labelText: 'Имя')), TextFormField(decoration: const InputDecoration(labelText: 'Город')), const SizedBox(height: 12), const ResetButton()]));
}
}
```

### Блок 3. Задание 26. Определение верхнего отступа (Notch)

Файл `block_3/b26_notch_info/notch_info.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Вырез экрана')), body: const NotchInfo())));
class NotchInfo extends StatelessWidget {
const NotchInfo({super.key});
@override
Widget build(BuildContext context) {
final top = MediaQuery.paddingOf(context).top;
return Center(child: Text('Верхний отступ статус-бара: $top'));
}
}
```

### Блок 3. Задание 27. Программное закрытие клавиатуры по тапу на пустую область

Файл `block_3/b27_unfocus_on_tap/unfocus_on_tap.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Закрытие клавиатуры')), body: const UnfocusPage())));
class UnfocusPage extends StatelessWidget {
const UnfocusPage({super.key});
@override
Widget build(BuildContext context) {
return GestureDetector(
behavior: HitTestBehavior.opaque,
onTap: () => FocusScope.of(context).unfocus(),
child: const Padding(padding: EdgeInsets.all(16), child: Column(children: [TextField(decoration: InputDecoration(labelText: 'Нажмите вне поля, чтобы убрать клавиатуру', border: OutlineInputBorder()))])),
);
}
}
```

### Блок 3. Задание 28. Чтение аргументов маршрута

Файл `block_3/b28_route_arguments/route_arguments.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Аргументы маршрута')), body: const RouteStart())));
class RouteStart extends StatelessWidget {
const RouteStart({super.key});
@override
Widget build(BuildContext context) {
return Center(child: FilledButton(onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(settings: const RouteSettings(name: '/details', arguments: {'id': 42, 'title': 'Наушники'}), builder: (_) => const DetailsScreen())), child: const Text('Открыть товар')));
}
}
class DetailsScreen extends StatelessWidget {
const DetailsScreen({super.key});
@override
Widget build(BuildContext context) {
final args = ModalRoute.of(context)!.settings.arguments! as Map<String, dynamic>;
return Scaffold(appBar: AppBar(title: Text('${args['title']}')), body: Center(child: Text('Идентификатор: ${args['id']}', style: const TextStyle(fontSize: 24))));
}
}
```

### Блок 3. Задание 29. Диалог выбора цвета с возвратом результата

Файл `block_3/b29_color_picker_dialog/color_picker_dialog.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Выбор цвета')), body: const ColorPickerDemo())));
Future<Color?> pickColor(BuildContext context) {
return showDialog<Color>(
context: context,
builder: (context) => SimpleDialog(
title: const Text('Выберите цвет'),
children: [
Wrap(
spacing: 12,
runSpacing: 12,
children: [for (final color in [Colors.red, Colors.green, Colors.blue, Colors.orange, Colors.purple]) GestureDetector(onTap: () => Navigator.of(context).pop(color), child: CircleAvatar(backgroundColor: color, radius: 24))],
),
],
),
);
}
class ColorPickerDemo extends StatefulWidget {
const ColorPickerDemo({super.key});
@override
State<ColorPickerDemo> createState() => _ColorPickerDemoState();
}
class _ColorPickerDemoState extends State<ColorPickerDemo> {
Color _color = Colors.grey;
Future<void> _choose() async {
final picked = await pickColor(context);
if (picked != null && mounted) setState(() => _color = picked);
}
@override
Widget build(BuildContext context) {
return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Container(width: 120, height: 120, color: _color), const SizedBox(height: 16), FilledButton(onPressed: _choose, child: const Text('Выбрать цвет'))]));
}
}
```

### Блок 3. Задание 30. Изоляция локальной темы (Theme nesting)

Файл `block_3/b30_local_theme/local_theme.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Локальная тема')), body: const LocalThemeDemo())));
class LocalThemeDemo extends StatelessWidget {
const LocalThemeDemo({super.key});
@override
Widget build(BuildContext context) {
return Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
FilledButton(onPressed: () {}, child: const Text('Обычная кнопка темы приложения')),
const SizedBox(height: 24),
Theme(
data: Theme.of(context).copyWith(filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(backgroundColor: Colors.green))),
child: Card(child: Padding(padding: const EdgeInsets.all(16), child: FilledButton(onPressed: () {}, child: const Text('Зелёная кнопка только в карточке')))),
),
],
),
);
}
}
```


## Блок 4 (задания 31–40). Управление состоянием и ключи (Keys)

### Блок 4. Задание 31. Интерактивный список To-Do с перестановкой

Файл `block_4/b31_reorderable_todo/reorderable_todo.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('To-Do')), body: const ReorderTodo())));
class TodoTile extends StatefulWidget {
const TodoTile({super.key, required this.title});
final String title;
@override
State<TodoTile> createState() => _TodoTileState();
}
class _TodoTileState extends State<TodoTile> {
bool _done = false;
@override
Widget build(BuildContext context) {
return ListTile(leading: Checkbox(value: _done, onChanged: (value) => setState(() => _done = value ?? false)), title: Text(widget.title, style: TextStyle(decoration: _done ? TextDecoration.lineThrough : null)));
}
}
class ReorderTodo extends StatefulWidget {
const ReorderTodo({super.key});
@override
State<ReorderTodo> createState() => _ReorderTodoState();
}
class _ReorderTodoState extends State<ReorderTodo> {
final List<String> _tasks = <String>['Купить молоко', 'Сдать лабораторную', 'Позвонить маме', 'Запустить сборку'];
@override
Widget build(BuildContext context) {
return ReorderableListView(
onReorder: (oldIndex, newIndex) {
if (newIndex > oldIndex) newIndex -= 1;
setState(() => _tasks.insert(newIndex, _tasks.removeAt(oldIndex)));
},
children: [for (final task in _tasks) TodoTile(key: ValueKey(task), title: task)],
);
}
}
```

### Блок 4. Задание 32. Удаление свайпом (Dismissible)

Файл `block_4/b32_dismissible_cards/dismissible_cards.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Удаление свайпом')), body: const DismissibleCards())));
class DismissibleCards extends StatefulWidget {
const DismissibleCards({super.key});
@override
State<DismissibleCards> createState() => _DismissibleCardsState();
}
class _DismissibleCardsState extends State<DismissibleCards> {
final List<int> _ids = <int>[1, 2, 3, 4, 5];
@override
Widget build(BuildContext context) {
return ListView(
children: [
for (final id in _ids)
Dismissible(
key: ValueKey(id),
direction: DismissDirection.endToStart,
background: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 16), child: const Icon(Icons.delete, color: Colors.white)),
onDismissed: (_) => setState(() => _ids.remove(id)),
child: Card(child: ListTile(title: Text('Карточка $id'))),
),
],
);
}
}
```

### Блок 4. Задание 33. Сброс формы из пяти полей через GlobalKey<FormState>

Файл `block_4/b33_form_reset_five/form_reset_five.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Сброс формы')), body: const FormResetFive())));
class FormResetFive extends StatefulWidget {
const FormResetFive({super.key});
@override
State<FormResetFive> createState() => _FormResetFiveState();
}
class _FormResetFiveState extends State<FormResetFive> {
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
static const List<String> _labels = <String>['Имя', 'Фамилия', 'Город', 'Телефон', 'Комментарий'];
@override
Widget build(BuildContext context) {
return Form(
key: _formKey,
child: ListView(
padding: const EdgeInsets.all(16),
children: [
for (final label in _labels) TextFormField(decoration: InputDecoration(labelText: label)),
const SizedBox(height: 16),
FilledButton(onPressed: () => _formKey.currentState!.reset(), child: const Text('Очистить все поля')),
],
),
);
}
}
```

### Блок 4. Задание 34. Сохранение позиции скролла при переключении вкладок

Файл `block_4/b34_page_storage_tabs/page_storage_tabs.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const PageStorageTabs()));
class PageStorageTabs extends StatefulWidget {
const PageStorageTabs({super.key});
@override
State<PageStorageTabs> createState() => _PageStorageTabsState();
}
class _PageStorageTabsState extends State<PageStorageTabs> {
int _index = 0;
@override
Widget build(BuildContext context) {
final pages = <Widget>[
ListView.builder(key: const PageStorageKey<String>('catalog_scroll'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('Товар №$i'))),
ListView.builder(key: const PageStorageKey<String>('news_scroll'), itemCount: 100, itemBuilder: (context, i) => ListTile(title: Text('Новость №$i'))),
];
return Scaffold(
appBar: AppBar(title: const Text('PageStorageKey')),
body: pages[_index],
bottomNavigationBar: NavigationBar(selectedIndex: _index, onDestinationSelected: (value) => setState(() => _index = value), destinations: const [NavigationDestination(icon: Icon(Icons.list), label: 'Каталог'), NavigationDestination(icon: Icon(Icons.newspaper), label: 'Новости')]),
);
}
}
```

### Блок 4. Задание 35. Анимация замены иконки через AnimatedSwitcher

Файл `block_4/b35_animated_switcher_icon/animated_switcher_icon.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('AnimatedSwitcher')), body: const SwitcherDemo())));
class SwitcherDemo extends StatefulWidget {
const SwitcherDemo({super.key});
@override
State<SwitcherDemo> createState() => _SwitcherDemoState();
}
class _SwitcherDemoState extends State<SwitcherDemo> {
bool _on = false;
@override
Widget build(BuildContext context) {
return Center(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
AnimatedSwitcher(
duration: const Duration(milliseconds: 400),
transitionBuilder: (child, animation) => RotationTransition(turns: animation, child: ScaleTransition(scale: animation, child: child)),
child: Icon(_on ? Icons.wb_sunny : Icons.nightlight_round, key: ValueKey<bool>(_on), size: 80),
),
const SizedBox(height: 16),
FilledButton(onPressed: () => setState(() => _on = !_on), child: const Text('Сменить иконку')),
],
),
);
}
}
```

### Блок 4. Задание 36. Ключи для сущностей каталога: ObjectKey и ValueKey по свойствам

Файл `block_4/b36_object_key_catalog/object_key_catalog.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('ObjectKey')), body: const ObjectKeyDemo())));
class CatalogItem {
const CatalogItem(this.sku, this.name);
final String sku;
final String name;
@override
bool operator ==(Object other) => other is CatalogItem && other.sku == sku && other.name == name;
@override
int get hashCode => Object.hash(sku, name);
}
class CounterRow extends StatefulWidget {
const CounterRow({super.key, required this.item});
final CatalogItem item;
@override
State<CounterRow> createState() => _CounterRowState();
}
class _CounterRowState extends State<CounterRow> {
int _count = 0;
@override
Widget build(BuildContext context) {
return ListTile(title: Text(widget.item.name), trailing: TextButton(onPressed: () => setState(() => _count++), child: Text('Нажато: $_count')));
}
}
class ObjectKeyDemo extends StatefulWidget {
const ObjectKeyDemo({super.key});
@override
State<ObjectKeyDemo> createState() => _ObjectKeyDemoState();
}
class _ObjectKeyDemoState extends State<ObjectKeyDemo> {
List<CatalogItem> _items = [const CatalogItem('a1', 'Наушники'), const CatalogItem('b2', 'Мышь')];
@override
Widget build(BuildContext context) {
return ListView(
children: [
const ListTile(title: Text('ObjectKey: сравнение по идентичности экземпляра')),
for (final item in _items) CounterRow(key: ObjectKey(item), item: item),
const ListTile(title: Text('ValueKey: сравнение по == (по набору свойств)')),
for (final item in _items) CounterRow(key: ValueKey(item), item: item),
Padding(padding: const EdgeInsets.all(16), child: FilledButton(onPressed: () => setState(() => _items = [for (final item in _items) CatalogItem(item.sku, item.name)]), child: const Text('Загрузить заново (новые экземпляры)'))),
const Padding(padding: EdgeInsets.all(16), child: Text('Нажмите на счётчики, затем обновите данные: у ObjectKey счётчики сбросятся, потому что экземпляры новые, у ValueKey сохранятся, потому что свойства равны. Для сравнения по набору свойств нужен именно ValueKey с переопределённым ==.')),
],
);
}
}
```

### Блок 4. Задание 37. Сброс состояния калькулятора в модальном окне через UniqueKey

Файл `block_4/b37_calculator_unique_key/calculator_unique_key.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Калькулятор')), body: const CalculatorLauncher())));
class Calculator extends StatefulWidget {
const Calculator({super.key});
@override
State<Calculator> createState() => _CalculatorState();
}
class _CalculatorState extends State<Calculator> {
int _sum = 0;
@override
Widget build(BuildContext context) {
return Column(mainAxisSize: MainAxisSize.min, children: [Text('Сумма: $_sum', style: const TextStyle(fontSize: 32)), FilledButton(onPressed: () => setState(() => _sum += 10), child: const Text('+10'))]);
}
}
class CalculatorLauncher extends StatelessWidget {
const CalculatorLauncher({super.key});
@override
Widget build(BuildContext context) {
return Center(
child: FilledButton(
onPressed: () {
Key key = UniqueKey();
showModalBottomSheet<void>(
context: context,
builder: (context) => StatefulBuilder(
builder: (context, setSheetState) => Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [Calculator(key: key), const SizedBox(height: 12), OutlinedButton(onPressed: () => setSheetState(() => key = UniqueKey()), child: const Text('Сбросить калькулятор'))])),
),
);
},
child: const Text('Открыть калькулятор'),
),
);
}
}
```

### Блок 4. Задание 38. Определение реальной высоты карточки через GlobalKey

Файл `block_4/b38_measure_card/measure_card.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Размер карточки')), body: const MeasureCard())));
class MeasureCard extends StatefulWidget {
const MeasureCard({super.key});
@override
State<MeasureCard> createState() => _MeasureCardState();
}
class _MeasureCardState extends State<MeasureCard> {
final GlobalKey _cardKey = GlobalKey();
String _size = 'Размер ещё не измерен';
@override
void initState() {
super.initState();
WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
}
void _measure() {
final size = _cardKey.currentContext?.size;
if (size == null) return;
final ratio = MediaQuery.devicePixelRatioOf(context);
setState(() => _size = 'Высота ${size.height.toStringAsFixed(1)} dp, ширина ${size.width.toStringAsFixed(1)} dp\nВ пикселях: ${(size.height * ratio).round()} x ${(size.width * ratio).round()}');
}
@override
Widget build(BuildContext context) {
return Padding(padding: const EdgeInsets.all(16), child: Column(children: [Card(key: _cardKey, child: const Padding(padding: EdgeInsets.all(24), child: Text('Карточка с текстом\nв несколько строк\nдля измерения высоты'))), const SizedBox(height: 16), Text(_size), FilledButton(onPressed: _measure, child: const Text('Измерить ещё раз'))]));
}
}
```

### Блок 4. Задание 39. Ошибка дублирующихся GlobalKey и её исправление

Файл `block_4/b39_duplicate_global_key/duplicate_global_key.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Дубли GlobalKey')), body: const DuplicateKeyDemo())));
class Box extends StatelessWidget {
const Box({super.key, required this.label});
final String label;
@override
Widget build(BuildContext context) => Container(width: 100, height: 60, margin: const EdgeInsets.all(8), color: Colors.teal, alignment: Alignment.center, child: Text(label, style: const TextStyle(color: Colors.white)));
}
class DuplicateArea extends StatelessWidget {
const DuplicateArea({super.key, required this.broken});
final bool broken;
static final GlobalKey _shared = GlobalKey();
static final GlobalKey _first = GlobalKey();
static final GlobalKey _second = GlobalKey();
@override
Widget build(BuildContext context) {
return Row(mainAxisSize: MainAxisSize.min, children: [Box(key: broken ? _shared : _first, label: 'A'), Box(key: broken ? _shared : _second, label: 'B')]);
}
}
class DuplicateKeyDemo extends StatefulWidget {
const DuplicateKeyDemo({super.key});
@override
State<DuplicateKeyDemo> createState() => _DuplicateKeyDemoState();
}
class _DuplicateKeyDemoState extends State<DuplicateKeyDemo> {
bool _broken = false;
@override
Widget build(BuildContext context) {
return Column(
children: [
SwitchListTile(title: const Text('Один GlobalKey на двух виджетах (ошибка)'), value: _broken, onChanged: (value) => setState(() => _broken = value)),
Center(child: DuplicateArea(broken: _broken)),
const Padding(padding: EdgeInsets.all(16), child: Text('При включённом переключателе Flutter выбрасывает исключение Multiple widgets used the same GlobalKey. Исправление: отдельный GlobalKey для каждого виджета (переключатель выключен).')),
],
);
}
}
```

### Блок 4. Задание 40. Перенос видеоплеера между полноэкранным и плавающим режимами

Файл `block_4/b40_player_reparenting/player_reparenting.dart`:

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Видеоплеер')), body: const PlayerMoveDemo())));
class FakePlayer extends StatefulWidget {
const FakePlayer({super.key, required this.size});
final double size;
@override
State<FakePlayer> createState() => _FakePlayerState();
}
class _FakePlayerState extends State<FakePlayer> {
Timer? _timer;
int _seconds = 0;
@override
void initState() {
super.initState();
_timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() => _seconds++));
}
@override
void dispose() {
_timer?.cancel();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Container(width: widget.size * 1.6, height: widget.size, color: Colors.black87, alignment: Alignment.center, child: Text('Воспроизведение: $_seconds с', style: const TextStyle(color: Colors.white)));
}
}
class PlayerMoveDemo extends StatefulWidget {
const PlayerMoveDemo({super.key});
@override
State<PlayerMoveDemo> createState() => _PlayerMoveDemoState();
}
class _PlayerMoveDemoState extends State<PlayerMoveDemo> {
final GlobalKey _playerKey = GlobalKey();
bool _full = true;
@override
Widget build(BuildContext context) {
final width = MediaQuery.sizeOf(context).width;
final player = FakePlayer(key: _playerKey, size: _full ? width / 1.6 : 90);
return Stack(
children: [
if (_full) Align(alignment: Alignment.topCenter, child: player),
if (!_full) Positioned(right: 16, bottom: 80, child: player),
Positioned(left: 16, bottom: 16, child: FilledButton(onPressed: () => setState(() => _full = !_full), child: Text(_full ? 'В плавающее окно' : 'На весь экран'))),
],
);
}
}
```


## Блок 5 (задания 41–50). Сложные каркасы Scaffold и композиция виджетов

### Блок 5. Задание 41. Экран профиля с растягивающейся шапкой (SliverAppBar)

Файл `block_5/b41_profile_sliver/profile_sliver.dart`:

```dart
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
```

### Блок 5. Задание 42. Плавающая панель плеера над BottomNavigationBar

Файл `block_5/b42_persistent_player_bar/persistent_player_bar.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const PlayerShell()));
class PlayerBar extends StatelessWidget {
const PlayerBar({super.key});
@override
Widget build(BuildContext context) {
return Material(
elevation: 8,
color: Theme.of(context).colorScheme.surfaceContainerHigh,
child: SizedBox(height: 64, child: Row(children: [const SizedBox(width: 16), const Icon(Icons.album, size: 36), const SizedBox(width: 12), const Expanded(child: Text('Исполнитель — Трек')), IconButton(onPressed: () {}, icon: const Icon(Icons.skip_previous)), IconButton(onPressed: () {}, icon: const Icon(Icons.pause)), IconButton(onPressed: () {}, icon: const Icon(Icons.skip_next))])),
);
}
}
class PlayerShell extends StatefulWidget {
const PlayerShell({super.key});
@override
State<PlayerShell> createState() => _PlayerShellState();
}
class _PlayerShellState extends State<PlayerShell> {
int _index = 0;
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Плеер')),
body: ListView.builder(itemCount: 30, itemBuilder: (context, i) => ListTile(title: Text('Трек ${i + 1}'))),
bottomNavigationBar: Column(
mainAxisSize: MainAxisSize.min,
children: [
const PlayerBar(),
NavigationBar(selectedIndex: _index, onDestinationSelected: (value) => setState(() => _index = value), destinations: const [NavigationDestination(icon: Icon(Icons.library_music), label: 'Медиатека'), NavigationDestination(icon: Icon(Icons.search), label: 'Поиск')]),
],
),
);
}
}
```

### Блок 5. Задание 43. Две плавающие кнопки в ряд

Файл `block_5/b43_two_fabs/two_fabs.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const TwoFabsPage()));
class TwoFabsPage extends StatelessWidget {
const TwoFabsPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Две кнопки')),
body: const Center(child: Text('Две FloatingActionButton справа внизу')),
floatingActionButton: Row(
mainAxisSize: MainAxisSize.min,
children: [
FloatingActionButton(heroTag: 'edit', onPressed: () {}, child: const Icon(Icons.edit)),
const SizedBox(width: 16),
FloatingActionButton(heroTag: 'add', onPressed: () {}, child: const Icon(Icons.add)),
],
),
);
}
}
```

### Блок 5. Задание 44. Экран настроек со сгруппированными секциями

Файл `block_5/b44_grouped_settings/grouped_settings.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: Scaffold(appBar: AppBar(title: const Text('Настройки')), body: const GroupedSettings())));
class SettingsGroup extends StatelessWidget {
const SettingsGroup({super.key, required this.title, required this.children});
final String title;
final List<Widget> children;
@override
Widget build(BuildContext context) {
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 8), child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
Container(
margin: const EdgeInsets.symmetric(horizontal: 16),
decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(16)),
child: Column(children: [for (var i = 0; i < children.length; i++) ...[children[i], if (i < children.length - 1) const Divider(height: 1)]]),
),
],
);
}
}
class GroupedSettings extends StatelessWidget {
const GroupedSettings({super.key});
@override
Widget build(BuildContext context) {
return ListView(
children: const [
SettingsGroup(title: 'АККАУНТ', children: [ListTile(leading: Icon(Icons.person), title: Text('Профиль'), trailing: Icon(Icons.chevron_right)), ListTile(leading: Icon(Icons.lock), title: Text('Безопасность'), trailing: Icon(Icons.chevron_right))]),
SettingsGroup(title: 'ПРИЛОЖЕНИЕ', children: [ListTile(leading: Icon(Icons.notifications), title: Text('Уведомления'), trailing: Icon(Icons.chevron_right)), ListTile(leading: Icon(Icons.language), title: Text('Язык'), trailing: Text('Русский')), ListTile(leading: Icon(Icons.palette), title: Text('Тема'), trailing: Icon(Icons.chevron_right))]),
],
);
}
}
```

### Блок 5. Задание 45. Шапка с волнообразной нижней границей

Файл `block_5/b45_wave_app_bar/wave_app_bar.dart`:

```dart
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
```

### Блок 5. Задание 46. Оформление заказа с закреплённым подвалом

Файл `block_5/b46_checkout_pinned_footer/checkout_pinned_footer.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const CheckoutPage()));
class CheckoutPage extends StatelessWidget {
const CheckoutPage({super.key});
@override
Widget build(BuildContext context) {
final prices = List<int>.generate(20, (i) => 200 + i * 50);
final total = prices.fold<int>(0, (sum, price) => sum + price);
return Scaffold(
appBar: AppBar(title: const Text('Оформление заказа')),
body: ListView.separated(itemCount: prices.length, separatorBuilder: (context, index) => const Divider(height: 1), itemBuilder: (context, index) => ListTile(leading: const Icon(Icons.shopping_bag), title: Text('Товар ${index + 1}'), trailing: Text('${prices[index]} ₽'))),
bottomNavigationBar: SafeArea(
child: Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, boxShadow: const [BoxShadow(blurRadius: 8, color: Colors.black26)]),
child: Row(
children: [
Expanded(child: Text('Итого: $total ₽', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
FilledButton(onPressed: () {}, child: const Text('Оплатить')),
],
),
),
),
);
}
}
```

### Блок 5. Задание 47. Полноэкранный загрузочный оверлей

Файл `block_5/b47_loading_overlay/loading_overlay.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const OverlayDemo()));
class OverlayDemo extends StatefulWidget {
const OverlayDemo({super.key});
@override
State<OverlayDemo> createState() => _OverlayDemoState();
}
class _OverlayDemoState extends State<OverlayDemo> {
bool _loading = false;
Future<void> _send() async {
setState(() => _loading = true);
await Future<void>.delayed(const Duration(seconds: 3));
if (mounted) setState(() => _loading = false);
}
@override
Widget build(BuildContext context) {
return Stack(
children: [
Scaffold(appBar: AppBar(title: const Text('Отправка данных')), body: Center(child: FilledButton(onPressed: _loading ? null : _send, child: const Text('Отправить')))),
if (_loading) const Positioned.fill(child: Stack(children: [ModalBarrier(color: Colors.black54, dismissible: false), Center(child: CircularProgressIndicator())])),
],
);
}
}
```

### Блок 5. Задание 48. Боковое меню с анимированным аватаром профиля

Файл `block_5/b48_animated_drawer/animated_drawer.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const AnimatedDrawerPage()));
class AnimatedDrawerPage extends StatefulWidget {
const AnimatedDrawerPage({super.key});
@override
State<AnimatedDrawerPage> createState() => _AnimatedDrawerPageState();
}
class _AnimatedDrawerPageState extends State<AnimatedDrawerPage> {
bool _expanded = false;
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Меню профиля')),
drawer: Drawer(
child: ListView(
children: [
Container(
height: 180,
color: Theme.of(context).colorScheme.primaryContainer,
alignment: Alignment.center,
child: AnimatedContainer(duration: const Duration(milliseconds: 300), width: _expanded ? 36 : 96, height: _expanded ? 36 : 96, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.teal), child: Icon(Icons.person, size: _expanded ? 20 : 56, color: Colors.white)),
),
ExpansionTile(title: const Text('Подменю'), onExpansionChanged: (value) => setState(() => _expanded = value), children: const [ListTile(title: Text('Пункт 1')), ListTile(title: Text('Пункт 2'))]),
const ListTile(leading: Icon(Icons.settings), title: Text('Настройки')),
],
),
),
body: const Center(child: Text('Откройте меню и раскройте подменю')),
);
}
}
```

### Блок 5. Задание 49. Вкладка со своим независимым навигатором

Файл `block_5/b49_nested_navigator/nested_navigator.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const NestedNavigatorPage()));
class NestedNavigatorPage extends StatefulWidget {
const NestedNavigatorPage({super.key});
@override
State<NestedNavigatorPage> createState() => _NestedNavigatorPageState();
}
class _NestedNavigatorPageState extends State<NestedNavigatorPage> {
int _index = 0;
@override
Widget build(BuildContext context) {
return Scaffold(
body: IndexedStack(index: _index, children: [Navigator(onGenerateRoute: (settings) => MaterialPageRoute<void>(builder: (_) => const CatalogRoot())), const Center(child: Text('Профиль'))]),
bottomNavigationBar: NavigationBar(selectedIndex: _index, onDestinationSelected: (value) => setState(() => _index = value), destinations: const [NavigationDestination(icon: Icon(Icons.store), label: 'Каталог'), NavigationDestination(icon: Icon(Icons.person), label: 'Профиль')]),
);
}
}
class CatalogRoot extends StatelessWidget {
const CatalogRoot({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Каталог')),
body: ListView(children: [for (var i = 1; i <= 5; i++) ListTile(title: Text('Товар $i'), onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => Scaffold(appBar: AppBar(title: Text('Товар $i')), body: Center(child: Text('Карточка товара $i'))))))]),
);
}
}
```

### Блок 5. Задание 50. Итоговый комплексный экран мобильного банка (Production Screen)

Файл `block_5/b50_bank_screen/bank_screen.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)), home: const BankHomePage()));
class Operation {
const Operation(this.title, this.amount, this.icon);
final String title;
final double amount;
final IconData icon;
}
class BankCard extends StatelessWidget {
const BankCard({super.key, required this.number, required this.balance});
final String number;
final double balance;
@override
Widget build(BuildContext context) {
return Container(
margin: const EdgeInsets.symmetric(horizontal: 8),
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF6750A4), Color(0xFF1E88E5)])),
child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Баланс', style: TextStyle(color: Colors.white70)), Text('${balance.toStringAsFixed(2)} ₽', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)), Text('**** ${number.substring(number.length - 4)}', style: const TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 2))]),
);
}
}
class CardsCarousel extends StatelessWidget {
const CardsCarousel({super.key});
@override
Widget build(BuildContext context) {
return SizedBox(height: 180, child: PageView(controller: PageController(viewportFraction: 0.9), children: const [BankCard(number: '4276123456781234', balance: 128450.75), BankCard(number: '5536987654325678', balance: 9320.10)]));
}
}
class QuickActions extends StatelessWidget {
const QuickActions({super.key});
@override
Widget build(BuildContext context) {
const actions = <(IconData, String)>[(Icons.swap_horiz, 'Перевод'), (Icons.phone_android, 'Телефон'), (Icons.receipt_long, 'Платежи'), (Icons.qr_code_scanner, 'QR-код')];
return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [for (final action in actions) Column(children: [CircleAvatar(radius: 28, child: Icon(action.$1)), const SizedBox(height: 4), Text(action.$2, style: const TextStyle(fontSize: 12))])]);
}
}
class OperationTile extends StatelessWidget {
const OperationTile({super.key, required this.operation});
final Operation operation;
@override
Widget build(BuildContext context) {
final income = operation.amount > 0;
return Dismissible(
key: ValueKey(operation.title),
direction: DismissDirection.startToEnd,
background: Container(color: Colors.green, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left: 16), child: const Row(children: [Icon(Icons.replay, color: Colors.white), SizedBox(width: 8), Text('Повторить платёж', style: TextStyle(color: Colors.white))])),
confirmDismiss: (direction) async {
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Платёж «${operation.title}» повторён')));
return false;
},
child: ListTile(leading: CircleAvatar(child: Icon(operation.icon)), title: Text(operation.title), trailing: Text('${income ? '+' : ''}${operation.amount.toStringAsFixed(2)} ₽', style: TextStyle(color: income ? Colors.green : Colors.black, fontWeight: FontWeight.bold))),
);
}
}
class OperationsList extends StatelessWidget {
const OperationsList({super.key});
static const List<Operation> items = [Operation('Пятёрочка', -1240.50, Icons.shopping_cart), Operation('Зарплата', 85000, Icons.work), Operation('Яндекс Go', -320, Icons.local_taxi), Operation('Кофейня', -250, Icons.coffee), Operation('Возврат за покупку', 1990, Icons.undo)];
@override
Widget build(BuildContext context) => Column(children: [for (final item in items) OperationTile(operation: item)]);
}
class NotificationButton extends StatelessWidget {
const NotificationButton({super.key, required this.count});
final int count;
@override
Widget build(BuildContext context) => IconButton(onPressed: () {}, icon: Badge.count(count: count, child: const Icon(Icons.notifications)));
}
class BankHomePage extends StatefulWidget {
const BankHomePage({super.key});
@override
State<BankHomePage> createState() => _BankHomePageState();
}
class _BankHomePageState extends State<BankHomePage> {
int _tab = 0;
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Мой банк'),
foregroundColor: Colors.white,
flexibleSpace: Container(decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF6750A4), Color(0xFF1E88E5)]))),
actions: const [NotificationButton(count: 3)],
),
body: ListView(
padding: const EdgeInsets.symmetric(vertical: 16),
children: const [CardsCarousel(), SizedBox(height: 24), QuickActions(), SizedBox(height: 24), Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Последние операции', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))), OperationsList()],
),
bottomNavigationBar: NavigationBar(selectedIndex: _tab, onDestinationSelected: (value) => setState(() => _tab = value), destinations: const [NavigationDestination(icon: Icon(Icons.home), label: 'Главная'), NavigationDestination(icon: Icon(Icons.history), label: 'История'), NavigationDestination(icon: Icon(Icons.person), label: 'Профиль')]),
);
}
}
```
