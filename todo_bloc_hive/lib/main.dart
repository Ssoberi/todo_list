import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'models/todo_item.dart';
import 'repository/todo_repository.dart';
import 'cubit/todo_cubit.dart';
import 'screens/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(TodoItemAdapter());

  final box = await Hive.openBox<TodoItem>(TodoRepository.boxName);

  final repo = TodoRepository(box: box);

  runApp(MyApp(repository: repo));
}

class MyApp extends StatelessWidget {
  final TodoRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repository,
      child: BlocProvider(
        create: (_) => TodoCubit(repository: repository),
        child: MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()),
      ),
    );
  }
}