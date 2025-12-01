import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../models/todo_item.dart';
import '../repository/todo_repository.dart';

class TodoCubit extends Cubit<List<TodoItem>> {
  final TodoRepository repository;
  final _uuid = Uuid();

  TodoCubit({required this.repository}) : super([]) {
    loadTodos();
  }

  void loadTodos() {
    final items = repository.getAll();
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    emit(items);
  }

  Future<void> addTodo(String title) async {
    final item = TodoItem(id: _uuid.v4(), title: title);
    await repository.add(item);
    loadTodos();
  }

  Future<void> toggleTodo(String id) async {
    final current = state.firstWhere((e) => e.id == id);
    final updated = current.copyWith(isDone: !current.isDone);
    await repository.update(updated);
    loadTodos();
  }

  Future<void> deleteTodo(String id) async {
    await repository.delete(id);
    loadTodos();
  }
}