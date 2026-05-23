import 'package:flutter/material.dart';

void main() {
  runApp(const TodoApp());
}

// ─── App Root ────────────────────────────────────────────────────────────────

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFFBFBFF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
        ),
        useMaterial3: true,
      ),
      home: const TaskListScreen(),
    );
  }
}

// ─── Data Model ──────────────────────────────────────────────────────────────

enum TaskStatus { done, inProgress, todo }

class Task {
  final String id;
  final String title;
  final String time;
  final TaskStatus status;
  final Color themeColor;

  const Task({
    required this.id,
    required this.title,
    required this.time,
    required this.status,
    required this.themeColor,
  });
}

// ─── Sample Data ─────────────────────────────────────────────────────────────

const List<Task> sampleTasks = [
  Task(
    id: '01',
    title: 'Market Research',
    time: '10:00 AM (33 minutes ago)',
    status: TaskStatus.done,
    themeColor: Color(0xFFFF6B9D),
  ),
  Task(
    id: '02',
    title: 'Competitive Analysis',
    time: '12:00 PM',
    status: TaskStatus.inProgress,
    themeColor: Color(0xFFFF9B57),
  ),
  Task(
    id: '03',
    title: 'Create Low-fidelity Wireframe',
    time: '07:00 PM',
    status: TaskStatus.todo,
    themeColor: Color(0xFF6C63FF),
  ),
  Task(
    id: '04',
    title: 'How to pitch a Design Sprint',
    time: '09:00 PM',
    status: TaskStatus.todo,
    themeColor: Color(0xFF57C9E7),
  ),
];

// ─── Status Badge Helper ──────────────────────────────────────────────────────

extension TaskStatusExt on TaskStatus {
  String get label {
    switch (this) {
      case TaskStatus.done:
        return 'Done';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.todo:
        return 'To do';
    }
  }

  Color get badgeBg {
    switch (this) {
      case TaskStatus.done:
        return const Color(0xFFFFEDF4);
      case TaskStatus.inProgress:
        return const Color(0xFFFFF3EC);
      case TaskStatus.todo:
        return const Color(0xFFEFEEFF);
    }
  }
}

// ─── Screen 1 – Task List ────────────────────────────────────────────────────

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final List<Task> _tasks = List.from(sampleTasks);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'To-Do List',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: _tasks.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    return TaskCard(
                      task: _tasks[index],
                      onDelete: () {
                        setState(() {
                          _tasks.removeAt(index);
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newTask = await Navigator.push<Task>(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );
          if (newTask != null) {
            setState(() {
              _tasks.add(newTask);
            });
          }
        },
        backgroundColor: const Color(0xFF6C63FF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}

// ─── Task Card Widget ─────────────────────────────────────────────────────────

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onDelete;

  const TaskCard({super.key, required this.task, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.04 * 255).round()),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ID: ${task.id}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.access_time_rounded,
                          size: 14, color: task.themeColor),
                      const SizedBox(width: 6),
                      Text(
                        task.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: onDelete,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: task.themeColor.withAlpha(25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.delete_outline_rounded,
                      size: 18,
                      color: task.themeColor,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: task.status.badgeBg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    task.status.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: task.themeColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Screen 2 – Add Task ──────────────────────────────────────────────────────

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController(
    text: 'This application is designed for super shops. By using '
        'this application they can enter all their products in one '
        'place and can deliver. Customers will get a one-stop '
        'solution for their daily shopping.',
  );

  String _selectedCategory = 'Work';
  TimeOfDay _selectedTime = TimeOfDay.now();

  final List<Map<String, dynamic>> _categories = [
    {'label': 'Work', 'color': const Color(0xFFFF6B9D), 'icon': Icons.work_outline},
    {'label': 'Personal', 'color': const Color(0xFFFF9B57), 'icon': Icons.person_outline},
    {'label': 'Health', 'color': const Color(0xFF57C9E7), 'icon': Icons.favorite_outline},
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Add Task',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48), // Spacer for centering
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Task Title Input (needed for functional add)
                    const Text(
                      'Task Title',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _titleController,
                      decoration: _inputDecoration('Enter task title'),
                    ),
                    const SizedBox(height: 20),

                    // Task Group Selection
                    _buildSelectionCard(
                      label: 'Task Group',
                      value: _selectedCategory,
                      icon: _categories.firstWhere((c) => c['label'] == _selectedCategory)['icon'],
                      iconColor: _categories.firstWhere((c) => c['label'] == _selectedCategory)['color'],
                      onTap: () {
                        // Cycle through categories for demo
                        setState(() {
                          int index = _categories.indexWhere((c) => c['label'] == _selectedCategory);
                          _selectedCategory = _categories[(index + 1) % _categories.length]['label'];
                        });
                      },
                    ),
                    const SizedBox(height: 20),

                    // Description
                    const Text(
                      'Description',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F9FB),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: TextFormField(
                        controller: _descController,
                        maxLines: 6,
                        decoration: const InputDecoration(border: InputBorder.none),
                        style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Due Time
                    _buildSelectionCard(
                      label: 'Due Time',
                      value: _selectedTime.format(context),
                      icon: Icons.access_time,
                      iconColor: const Color(0xFF6C63FF),
                      onTap: () async {
                        final picked = await showTimePicker(context: context, initialTime: _selectedTime);
                        if (picked != null) setState(() => _selectedTime = picked);
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    if (_titleController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a title')));
                      return;
                    }
                    final cat = _categories.firstWhere((c) => c['label'] == _selectedCategory);
                    Navigator.pop(context, Task(
                      id: DateTime.now().second.toString().padLeft(2, '0'),
                      title: _titleController.text,
                      time: _selectedTime.format(context),
                      status: TaskStatus.todo,
                      themeColor: cat['color'],
                    ));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Text('Add', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionCard({required String label, required String value, required IconData icon, required Color iconColor, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9FB),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: iconColor.withAlpha(25), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
              ],
            ),
            const Spacer(),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF9F9FB),
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade200)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade200)),
    );
  }
}
