import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_clean_architecture/features/todo/presentation/providers/main_providers.dart';
import 'package:todo_clean_architecture/features/todo/presentation/widgets/app_button.dart';
import 'package:todo_clean_architecture/features/todo/presentation/widgets/app_input.dart';
import 'package:todo_clean_architecture/features/todo/presentation/widgets/app_text.dart';

class TodoPage extends ConsumerStatefulWidget {
  const TodoPage({super.key});

  @override
  ConsumerState<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends ConsumerState<TodoPage> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(todoNotifierProvider);

    return Scaffold(
      backgroundColor: Colors.blue[800],
      appBar: AppBar(
        backgroundColor: Colors.blue[800],
        centerTitle: true,
        title: AppText(text: "date", color: Colors.white),
        leading: Icon(Icons.format_align_left_outlined, color: Colors.white),
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.date_range_rounded, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: "Total tâche",
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    AppText(text: "0", color: Colors.grey[300], fontSize: 14),
                  ],
                ),

                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        title: AppText(text: "Nouveau tâche"),
                        content: Form(
                          key: formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppInput(
                                controller: titleController,
                                labelText: "Titre",
                                validator: (e) {
                                  if (e!.isEmpty) {
                                    return "Titre est obligatoire";
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                        actions: [
                          AppButton(
                            text: "Annuler",
                            textColor: Colors.grey[500],
                            onTap: () {
                              Navigator.pop(context);
                            },
                          ),

                          SizedBox(width: 14.0),

                          AppButton(
                            paddingHorizontal: 12.0,
                            paddingVertical: 4.0,
                            text: "Ajouter",
                            textColor: Colors.blue[800],
                            border: Border.all(color: Colors.blue[800]!),
                            radius: 6.0,
                            color: Colors.blue.withValues(alpha: 0.2),
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                ref
                                    .read(todoNotifierProvider.notifier)
                                    .addNewTodo(titleController.text.trim());

                                Navigator.pop(context);
                              }
                            },
                          ),
                        ],
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.0,
                      vertical: 10.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.add, color: Colors.blue[800]),
                        SizedBox(width: 4.0),
                        AppText(
                          text: "Nouveau",
                          color: Colors.blue[800],
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Container(
              padding: EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(40.0)),
              ),
              child: data.isEmpty
                  ? Center(
                      child: AppText(
                        text: "Aucune donnée pour le moment. Veillez ajouter.",
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    )
                  : ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final todo = data[index];

                        return ListTile(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppText(
                                text: todo.title,
                                fontWeight: FontWeight.w600,
                                fontSize: 18.0,
                              ),

                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.edit,
                                      color: Colors.blue[800],
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.delete, color: Colors.red),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          leading: Container(
                            height: 24,
                            width: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.blue[800],
                            ),
                            child: Center(
                              child: AppText(
                                text: todo.title[0],
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
