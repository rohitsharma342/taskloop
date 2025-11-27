import 'package:flutter/foundation.dart';
import '../models/task.dart';
import '../models/user.dart';
import '../models/team_member.dart';
import '../utils/constants.dart';

class DataService extends ChangeNotifier {
  List<Task> _tasks = [];
  User? _currentUser;
  List<TeamMember> _teamMembers = [];
  String _currentView = 'My Tasks';
  String _searchQuery = '';
  String _selectedPriorityFilter = 'All';

  List<Task> get tasks => _tasks;
  User? get currentUser => _currentUser;
  List<TeamMember> get teamMembers => _teamMembers;
  String get currentView => _currentView;
  String get searchQuery => _searchQuery;
  String get selectedPriorityFilter => _selectedPriorityFilter;

  List<Task> get filteredTasks {
    List<Task> filtered = List.from(_tasks);

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((task) => 
        task.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        task.description.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    // Filter by priority
    if (_selectedPriorityFilter != 'All') {
      filtered = filtered.where((task) => 
        task.priority == _selectedPriorityFilter
      ).toList();
    }

    // Filter by view (My Tasks vs Team Tasks)
    if (_currentView == 'My Tasks' && _currentUser != null) {
      filtered = filtered.where((task) => 
        task.assignee.id == _currentUser!.id
      ).toList();
    }

    return filtered;
  }

  int get totalTasks => _tasks.length;
  int get pendingTasks => _tasks.where((task) => !task.isCompleted).length;
  int get completedTasks => _tasks.where((task) => task.isCompleted).length;
  int get overdueTasks => _tasks.where((task) => task.isOverdue).length;

  DataService() {
    _initializeData();
  }

  void _initializeData() {
    // Initialize current user
    _currentUser = User(
      id: '1',
      name: 'John Doe',
      email: 'john.doe@example.com',
      profileImage: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&h=200&fit=crop&crop=face',
    );

    // Initialize team members
    _teamMembers = [
      TeamMember(
        id: '1',
        name: 'John Doe',
        email: 'john.doe@example.com',
        profileImage: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&h=200&fit=crop&crop=face',
        role: 'Team Lead',
      ),
      TeamMember(
        id: '2',
        name: 'Sarah Wilson',
        email: 'sarah.wilson@example.com',
        profileImage: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=200&h=200&fit=crop&crop=face',
      ),
      TeamMember(
        id: '3',
        name: 'Mike Johnson',
        email: 'mike.johnson@example.com',
        profileImage: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop&crop=face',
      ),
      TeamMember(
        id: '4',
        name: 'Emily Davis',
        email: 'emily.davis@example.com',
        profileImage: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200&h=200&fit=crop&crop=face',
      ),
    ];

    // Initialize sample tasks
    final now = DateTime.now();
    _tasks = [
      Task(
        id: '1',
        title: 'Design New Landing Page',
        description: 'Create a modern and responsive landing page for the new product launch.',
        priority: 'High',
        dueDate: now.add(const Duration(days: 2)),
        assignee: _teamMembers[1],
        createdAt: now.subtract(const Duration(days: 3)),
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
      Task(
        id: '2',
        title: 'Update User Documentation',
        description: 'Review and update the user documentation with latest features.',
        priority: 'Medium',
        dueDate: now.add(const Duration(days: 5)),
        assignee: _teamMembers[0],
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(hours: 12)),
      ),
      Task(
        id: '3',
        title: 'Fix Login Bug',
        description: 'Resolve the authentication issue reported by users.',
        priority: 'High',
        dueDate: now.add(const Duration(days: 1)),
        assignee: _teamMembers[2],
        isCompleted: true,
        createdAt: now.subtract(const Duration(days: 4)),
        updatedAt: now.subtract(const Duration(hours: 6)),
      ),
      Task(
        id: '4',
        title: 'Conduct User Research',
        description: 'Interview 10 users to gather feedback on the new features.',
        priority: 'Low',
        dueDate: now.add(const Duration(days: 10)),
        assignee: _teamMembers[3],
        createdAt: now.subtract(const Duration(days: 1)),
        updatedAt: now.subtract(const Duration(hours: 2)),
      ),
      Task(
        id: '5',
        title: 'Optimize Database Queries',
        description: 'Improve performance by optimizing slow database queries.',
        priority: 'Medium',
        dueDate: now.subtract(const Duration(days: 1)),
        assignee: _teamMembers[2],
        createdAt: now.subtract(const Duration(days: 5)),
        updatedAt: now.subtract(const Duration(days: 2)),
      ),
    ];
  }

  void setCurrentView(String view) {
    _currentView = view;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setPriorityFilter(String priority) {
    _selectedPriorityFilter = priority;
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask.copyWith(updatedAt: DateTime.now());
      notifyListeners();
    }
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  void toggleTaskCompletion(String taskId) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  void updateProfile(User updatedUser) {
    _currentUser = updatedUser;
    notifyListeners();
  }

  TeamMember? getTeamMemberById(String id) {
    try {
      return _teamMembers.firstWhere((member) => member.id == id);
    } catch (e) {
      return null;
    }
  }
}