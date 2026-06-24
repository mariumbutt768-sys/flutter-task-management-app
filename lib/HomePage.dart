import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<String> tasks = [];
  List<bool> completedTasks = [];
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  void saveTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setStringList('tasks', tasks);
    prefs.setStringList(
      'completedTasks',
      completedTasks.map((e) => e.toString()).toList(),
    );
  }

  void loadTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? savedTasks = prefs.getStringList('tasks');
    List<String>? savedCompleted = prefs.getStringList('completedTasks');

    if (savedTasks != null) {
      setState(() {
        tasks = savedTasks;
        if (savedCompleted != null &&
            savedCompleted.length == savedTasks.length) {
          completedTasks = savedCompleted.map((e) => e == 'true').toList();
        } else {
          completedTasks = List<bool>.filled(savedTasks.length, false);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Center(
          child: Text(
            'Task Management',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
        ),
        backgroundColor: Color(0xFF2196F3),
        elevation: 4,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white, size: 30),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return Dialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Header band
                        Container(
                          padding: EdgeInsets.fromLTRB(20, 18, 20, 16),
                          decoration: BoxDecoration(
                            color: Color(0xFF1976D2),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.checklist,
                                    color: Colors.white, size: 18),
                              ),
                              SizedBox(width: 10),
                              Text(
                                'New Task',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Body
                        Padding(
                          padding: EdgeInsets.fromLTRB(20, 18, 20, 18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  hintText: 'What do you need to do?',
                                  prefixIcon: Icon(Icons.edit_outlined,
                                      color: Color(0xFF1976D2), size: 20),
                                  filled: true,
                                  fillColor: Color(0xFFF0F6FB),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                        color: Color(0xFFBBDEFB), width: 1.5),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                        color: Color(0xFFBBDEFB), width: 1.5),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                        color: Color(0xFF1976D2), width: 1.5),
                                  ),
                                ),
                              ),
                              SizedBox(height: 18),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextButton(
                                      style: TextButton.styleFrom(
                                        backgroundColor: Color(0xFFF5F5F5),
                                        padding:
                                        EdgeInsets.symmetric(vertical: 12),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(12),
                                        ),
                                      ),
                                      onPressed: () {
                                        _controller.clear();
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                        'Cancel',
                                        style: TextStyle(
                                          color: Color(0xFF78909C),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: TextButton(
                                      style: TextButton.styleFrom(
                                        backgroundColor: Color(0xFF1976D2),
                                        padding:
                                        EdgeInsets.symmetric(vertical: 12),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(12),
                                        ),
                                      ),
                                      onPressed: () {
                                        if (_controller.text.isNotEmpty) {
                                          setState(() {
                                            tasks.add(_controller.text);
                                            completedTasks.add(false);
                                          });
                                          saveTasks();
                                          _controller.clear();
                                          Navigator.pop(context);
                                        }
                                      },
                                      child: Text(
                                        'Add Task',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
            padding: EdgeInsets.all(8),
            tooltip: 'Add Task',
            highlightColor: Colors.redAccent,
          ),
        ],
      ),
      body: tasks.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_alt, size: 80, color: Color(0xFF90CAF9)),
            SizedBox(height: 16),
            Text(
              'No tasks yet!',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Tap + to add a new task',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: completedTasks[index] ? Color(0xFFF3FAFF) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF2196F3).withOpacity(0.12),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 64,
                    color: completedTasks[index]
                        ? Color(0xFF90CAF9)
                        : Color(0xFF1976D2),
                  ),
                  Expanded(
                    child: ListTile(
                      title: Text(
                        tasks[index],
                        style: TextStyle(
                          decoration: completedTasks[index]
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          color: completedTasks[index]
                              ? Color(0xFF64B5F6)
                              : Colors.black87,
                          fontSize: 16,
                        ),
                      ),
                      leading: IconButton(
                        icon: Icon(
                          completedTasks[index]
                              ? Icons.check_circle
                              : Icons.check_circle_outline,
                          color: completedTasks[index]
                              ? Color(0xFF1565C0)
                              : Color(0xFF1976D2),
                          size: 28,
                        ),
                        onPressed: () {
                          setState(() {
                            completedTasks[index] = !completedTasks[index];
                          });
                          saveTasks();
                        },
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () {
                          setState(() {
                            tasks.removeAt(index);
                            completedTasks.removeAt(index);
                          });
                          saveTasks();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}