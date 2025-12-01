import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/todo_item.dart';
import '../cubit/todo_cubit.dart';

class TodoTile extends StatelessWidget {
  final TodoItem item;

  const TodoTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3)),
        ],
      ),

      child: Row(
        children: [
          // CHECKBOX
          GestureDetector(
            onTap: () => context.read<TodoCubit>().toggleTodo(item.id),
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: item.isDone
                      ? const Color.fromARGB(255, 255, 140, 224)
                      : Colors.grey,
                  width: 2,
                ),
                color: item.isDone
                    ? const Color.fromARGB(255, 255, 140, 224)
                    : Colors.transparent,
              ),
              child: item.isDone
                  ? Icon(Icons.check, size: 18, color: Colors.white)
                  : null,
            ),
          ),

          SizedBox(width: 14),

          // TITLE WITH ANIMATION
          Expanded(
            child: AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: 300),
              style: TextStyle(
                fontSize: 16,
                color: item.isDone ? Colors.grey : Colors.black87,
                decoration: item.isDone
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
              child: Text(item.title),
            ),
          ),

          // DELETE BUTTON
          IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () => context.read<TodoCubit>().deleteTodo(item.id),
          ),
        ],
      ),
    );
  }
}