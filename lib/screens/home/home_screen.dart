import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../theme/app_colors.dart';
import '../../widgets/quote_card.dart';
import '../../widgets/progress_ring.dart';
import '../../widgets/task_card.dart';
import '../../widgets/empty_state.dart';
import '../../models/task_model.dart';
import '../../models/quote_model.dart';
import '../../models/ai_prioritization_model.dart';
import '../../services/ai_service.dart';
import '../../services/task_service.dart';
import '../../services/quote_service.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedFilter = 'All';
  final AIService _aiService = AIService();
  Quote? _quote;
  bool _quoteLoading = true;
  bool _quoteError = false;

  @override
  void initState() {
    super.initState();
    _loadQuote();
  }

  Future<void> _loadQuote() async {
    setState(() {
      _quoteLoading = true;
      _quoteError = false;
    });
    try {
      final quote = await QuoteService().fetchQuote();
      if (mounted) {
        setState(() {
          _quote = quote;
          _quoteLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _quoteError = true;
          _quoteLoading = false;
        });
      }
    }
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return 'Good morning,';
    } else if (hour >= 12 && hour < 17) {
      return 'Good afternoon,';
    } else if (hour >= 17 && hour < 21) {
      return 'Good evening,';
    } else {
      return 'Good night,';
    }
  }

  void _showAIPrioritization(List<Task> tasks) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.bgCard,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return _AIPrioritizationSheet(aiService: _aiService, tasks: tasks);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final taskService = context.watch<TaskService?>();
    final user = FirebaseAuth.instance.currentUser;

    if (taskService == null) {
      return const Scaffold(
        backgroundColor: AppColors.bgDeep,
        body: Center(child: CircularProgressIndicator(color: AppColors.accentCopper)),
      );
    }

    return StreamBuilder<List<Task>>(
      stream: taskService.getTasksStream(),
      builder: (context, snapshot) {
        final allTasks = snapshot.data ?? [];
        
        final completedTasks = allTasks.where((t) => t.status == 'Completed').length;
        final remainingTasks = allTasks.length - completedTasks;
        final completionPercentage = allTasks.isEmpty ? 0.0 : completedTasks / allTasks.length;

        List<Task> filteredTasks = allTasks;
        if (_selectedFilter != 'All') {
          filteredTasks = allTasks.where((t) => t.status == _selectedFilter).toList();
        }

        return Scaffold(
          body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.bgGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    gradient: AppColors.cardGradient,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.borderSubtle, width: 1),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'WELCOME BACK',
                            style: TextStyle(
                              color: AppColors.textTertiary,
                              fontSize: 10,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _getGreeting(),
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            user?.displayName ?? 'Aether User', 
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings, color: AppColors.textSecondary),
                        onPressed: () => context.push('/profile'),
                      ),
                    ],
                  ),
                ).animate().fade(duration: 600.ms).slideY(begin: 0.1, end: 0, duration: 600.ms, curve: Curves.easeOut),
                const SizedBox(height: 32),

                QuoteCard(
                  quote: _quote,
                  isLoading: _quoteLoading,
                  hasError: _quoteError,
                  onRefresh: _loadQuote,
                ).animate().fade(duration: 600.ms, delay: 200.ms).slideX(begin: 0.05, end: 0, duration: 600.ms, curve: Curves.easeOut),
                
                const SizedBox(height: 24),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ProgressRing(
                        percentage: completionPercentage,
                        size: 100,
                      ),
                      const SizedBox(width: 24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$completedTasks tasks completed',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '· $remainingTasks remaining',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fade(duration: 600.ms, delay: 400.ms).scale(begin: const Offset(0.95, 0.95), duration: 600.ms, curve: Curves.easeOut),

                const SizedBox(height: 32),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Today's Tasks",
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      DateFormat('MMMM d, yyyy').format(DateTime.now()), 
                      style: const TextStyle(
                        color: AppColors.textTertiary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ).animate().fade(duration: 600.ms, delay: 600.ms).slideY(begin: 0.1, end: 0, duration: 600.ms, curve: Curves.easeOut),
                const SizedBox(height: 16),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['All', 'Pending', 'Completed'].map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => _selectedFilter = filter);
                            }
                          },
                          backgroundColor: AppColors.bgCard,
                          selectedColor: AppColors.accentCopper,
                          labelStyle: TextStyle(
                            color: isSelected ? AppColors.bgDeep : AppColors.textPrimary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected ? Colors.transparent : AppColors.borderSubtle,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ).animate().fade(duration: 600.ms, delay: 700.ms).slideX(begin: -0.05, end: 0, duration: 600.ms, curve: Curves.easeOut),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => _showAIPrioritization(allTasks),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.accentViolet.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.accentViolet),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_awesome, color: AppColors.accentViolet, size: 14),
                        SizedBox(width: 6),
                        Text(
                          'AI Priority Coach',
                          style: TextStyle(
                            color: AppColors.accentViolet,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().fade(duration: 600.ms, delay: 800.ms).slideY(begin: 0.1, end: 0, duration: 600.ms, curve: Curves.easeOut),
                const SizedBox(height: 24),

                if (filteredTasks.isEmpty)
                  const SizedBox(height: 200, child: EmptyState())
                else
                  ...filteredTasks.asMap().entries.map((entry) {
                    int index = entry.key;
                    Task task = entry.value;
                    return TaskCard(
                      task: task,
                      onCompleteTap: () {
                        if (task.status == 'Completed') {
                          taskService.markPending(task.id);
                        } else {
                          taskService.markComplete(task.id);
                        }
                      },
                      onDeleteTap: () => taskService.deleteTask(task.id),
                    ).animate().fade(duration: 400.ms, delay: (800 + (index * 100)).ms).slideY(begin: 0.1, end: 0, duration: 400.ms, curve: Curves.easeOut);
                  }),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/add-task'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            gradient: AppColors.copperGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.accentCopperGlow,
                blurRadius: 16,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(Icons.add, color: AppColors.bgDeep, size: 28),
        ),
      ).animate().fade(duration: 600.ms, delay: 1000.ms).scale(begin: const Offset(0.5, 0.5), duration: 600.ms, curve: Curves.easeOutBack),
    );
      },
    );
  }
}

class _AIPrioritizationSheet extends StatefulWidget {
  final AIService aiService;
  final List<Task> tasks;
  const _AIPrioritizationSheet({required this.aiService, required this.tasks});

  @override
  State<_AIPrioritizationSheet> createState() => _AIPrioritizationSheetState();
}

class _AIPrioritizationSheetState extends State<_AIPrioritizationSheet> {
  AIPrioritization? _prioritization;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadPrioritization();
  }

  Future<void> _loadPrioritization() async {
    try {
      final result = await widget.aiService.analyzeAndPrioritize(widget.tasks);
      if (mounted) {
        setState(() {
          _prioritization = result;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Failed to load AI priority analysis. Please try again.';
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildUrgencyBadge(String urgency) {
    IconData iconData;
    Color color;

    switch (urgency.toLowerCase()) {
      case 'critical':
        iconData = Icons.error;
        color = AppColors.priorityHigh;
        break;
      case 'high':
        iconData = Icons.warning;
        color = AppColors.accentCopper;
        break;
      case 'medium':
        iconData = Icons.info;
        color = AppColors.accentViolet;
        break;
      case 'low':
      default:
        iconData = Icons.check_circle_outline;
        color = AppColors.priorityLow;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(iconData, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            urgency.toUpperCase(),
            style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.85),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome, color: AppColors.accentViolet),
                const SizedBox(width: 8),
                const Text(
                  'AI Priority Analysis',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (!_isLoading && _prioritization != null)
                  Text(
                    '${widget.tasks.length} Tasks',
                    style: const TextStyle(color: AppColors.textTertiary, fontSize: 12),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            if (_isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: CircularProgressIndicator(color: AppColors.accentViolet),
                ),
              )
            else if (_error != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_error!, style: const TextStyle(color: AppColors.priorityHigh)),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _isLoading = true;
                        _error = null;
                      });
                      _loadPrioritization();
                    },
                    child: const Text('RETRY', style: TextStyle(color: AppColors.accentViolet, fontWeight: FontWeight.bold)),
                  ),
                ],
              )
            else if (_prioritization != null) ...[
              // Focus Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.accentCopper.withValues(alpha: 0.15),
                      AppColors.accentViolet.withValues(alpha: 0.15),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.accentCopper.withValues(alpha: 0.5)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.center_focus_strong, color: AppColors.accentCopper, size: 16),
                        const SizedBox(width: 8),
                        Text(
                          'FOCUS NOW',
                          style: TextStyle(color: AppColors.accentCopper.withValues(alpha: 0.8), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _prioritization!.focusTask.title,
                      style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _prioritization!.focusTask.reason,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
                    ),
                  ],
                ),
              ).animate().fade(duration: 500.ms).slideY(begin: 0.1, end: 0, duration: 500.ms, curve: Curves.easeOut),
              const SizedBox(height: 24),

              // Priority List
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _prioritization!.priorityOrder.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = _prioritization!.priorityOrder[index];
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.bgCardAlt,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderSubtle),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${index + 1}',
                            style: const TextStyle(color: AppColors.textTertiary, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.action,
                                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                                ),
                                const SizedBox(height: 8),
                                _buildUrgencyBadge(item.urgency),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ).animate().fade(duration: 500.ms, delay: (index * 100).ms).slideX(begin: 0.1, end: 0, duration: 500.ms, curve: Curves.easeOut);
                  },
                ),
              ),

              const SizedBox(height: 16),
              // Insight Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.bgCardAlt,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderSubtle),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb_outline, color: AppColors.textTertiary, size: 16),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _prioritization!.insight,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontStyle: FontStyle.italic),
                      ),
                    ),
                  ],
                ),
              ).animate().fade(duration: 500.ms, delay: 600.ms),
            ],
          ],
        ),
      ),
    );
  }
}
