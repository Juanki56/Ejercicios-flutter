import 'package:flutter/material.dart';
import 'screens/imc_screen.dart';
import 'screens/password_screen.dart';
import 'screens/todo_screen.dart';
import 'screens/temp_screen.dart';
import 'screens/analyzer_screen.dart';


void main() => runApp(const MyApp());


class MyApp extends StatelessWidget {
const MyApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
title: '5 Screens Ejercicios',
theme: ThemeData(primarySwatch: Colors.blue),
home: const HomePage(),
);
}
}


class HomePage extends StatefulWidget {
const HomePage({super.key});
@override
State<HomePage> createState() => _HomePageState();
}


class _HomePageState extends State<HomePage> {
int _index = 0;
final _screens = const [
ImcScreen(),
PasswordScreen(),
TodoScreen(),
TempScreen(),
AnalyzerScreen(),
];


@override
Widget build(BuildContext context) {
return Scaffold(
body: _screens[_index],
bottomNavigationBar: BottomNavigationBar(
currentIndex: _index,
type: BottomNavigationBarType.fixed,
items: const [
BottomNavigationBarItem(icon: Icon(Icons.monitor_weight), label: 'IMC'),
BottomNavigationBarItem(icon: Icon(Icons.lock), label: 'Password'),
BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Tareas'),
BottomNavigationBarItem(icon: Icon(Icons.thermostat), label: 'Temp'),
BottomNavigationBarItem(icon: Icon(Icons.text_snippet), label: 'Analizador'),
],
onTap: (i) => setState(() => _index = i),
),
);
}
}