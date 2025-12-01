import 'package:hive/hive.dart';
import '../models/todo_item.dart';

class TodoRepository {
  static const boxName = 'todo_items';
  final Box<TodoItem> box;

  TodoRepository({required this.box});

  List<TodoItem> getAll() => box.values.toList();

  Future<void> add(TodoItem item) => box.put(item.id, item);

  Future<void> update(TodoItem item) => box.put(item.id, item);

  Future<void> delete(String id) => box.delete(id);
}