import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_colors.dart';
import '../../widgets/aether_button.dart';
import '../../widgets/aether_text_field.dart';
import '../../models/task_model.dart';
import '../../services/task_service.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String _selectedPriority = 'Mid';
  bool _isLoading = false;

  void _saveTask() async {
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Title is required.')),
      );
      return;
    }

    setState(() => _isLoading = true);
    
    try {
      final taskService = context.read<TaskService?>();
      if (taskService != null) {
        final newTask = Task(
          id: '',
          userId: FirebaseAuth.instance.currentUser?.uid ?? '',
          title: _titleController.text.trim(),
          description: _descController.text.trim(),
          date: _selectedDate,
          status: 'Pending',
          priority: _selectedPriority,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await taskService.addTask(newTask);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        context.pop();
      }
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.accentCopper,
              surface: AppColors.bgCard,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CRAFT TASK'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.bgGradient,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AetherTextField(
                label: 'TASK TITLE',
                controller: _titleController,
              ).animate().fade(duration: 400.ms).slideY(begin: 0.1, end: 0, duration: 400.ms, curve: Curves.easeOut),
              const SizedBox(height: 24),
              AetherTextField(
                label: 'DESCRIPTION (OPTIONAL)',
                controller: _descController,
                maxLines: 4,
              ).animate().fade(duration: 400.ms, delay: 100.ms).slideY(begin: 0.1, end: 0, duration: 400.ms, curve: Curves.easeOut),
              const SizedBox(height: 24),
              const Text(
                'TARGET DATE',
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _pickDate,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.bgCardAlt,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, color: AppColors.textSecondary, size: 20),
                      const SizedBox(width: 12),
                      Text(
                        DateFormat('MMMM dd, yyyy').format(_selectedDate),
                        style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ).animate().fade(duration: 400.ms, delay: 200.ms).slideY(begin: 0.1, end: 0, duration: 400.ms, curve: Curves.easeOut),
              const SizedBox(height: 24),
              const Text(
                'PRIORITY LEVEL',
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: ['Low', 'Mid', 'High'].map((priority) {
                  final isSelected = _selectedPriority == priority;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: priority == 'High' ? 0 : 8.0,
                      ),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedPriority = priority),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected 
                              ? (priority == 'High' ? AppColors.priorityHigh : priority == 'Mid' ? AppColors.priorityMid : AppColors.priorityLow).withValues(alpha: 0.2)
                              : AppColors.bgCardAlt,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected 
                                ? (priority == 'High' ? AppColors.priorityHigh : priority == 'Mid' ? AppColors.priorityMid : AppColors.priorityLow)
                                : AppColors.borderSubtle,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            priority.toUpperCase(),
                            style: TextStyle(
                              color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 48),
              AetherButton(
                label: 'INITIALIZE TASK',
                isLoading: _isLoading,
                onPressed: _saveTask,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
