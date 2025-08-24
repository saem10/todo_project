import 'package:flutter/material.dart';
import 'package:todo_project/screens/todo.dart';

class AddNewTodoScreen extends StatefulWidget {
  const AddNewTodoScreen({super.key});

  @override
  State<AddNewTodoScreen> createState() => _AddNewTodoScreenState();
}

class _AddNewTodoScreenState extends State<AddNewTodoScreen> {

  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add New Todo List')),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleTEController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                    labelText: 'Title',
                    hintText: 'Write todo title',
                  ),
                  validator: (String? value){
                    if (value == null || value.trim().isEmpty){
                      return 'Enter Your Title';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionTEController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                    labelText: 'description',
                    hintText: 'write your description here',
                  ),
                  validator: (String? value){
                    if(value == null || value.trim().isEmpty){
                      return 'Enter your description';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 24,),
                ElevatedButton(onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Todo todo = Todo(title: _titleTEController.text.trim(),
                        description: _descriptionTEController.text.trim(),
                    );
                    Navigator.pop(context, todo);
                  }
                },
                    child: const Text('add')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
