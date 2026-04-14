// ─────────────────────────────────────────────────────────────────────────────
//  VIEWMODEL
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:saas/models/employee_task.dart';



class TaskViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String _searchQuery = '';
  String _priorityFilter = 'ALL';
  String _timeFilter = 'ALL';
  String _sortOrder = 'NEAREST';
  final Set<TaskGroup> _collapsedGroups = {};

  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String get priorityFilter => _priorityFilter;
  String get timeFilter => _timeFilter;
  String get sortOrder => _sortOrder;

  bool isGroupCollapsed(TaskGroup g) => _collapsedGroups.contains(g);

  void toggleGroup(TaskGroup g) {
    if (_collapsedGroups.contains(g)) {
      _collapsedGroups.remove(g);
    } else {
      _collapsedGroups.add(g);
    }
    notifyListeners();
  }

  void setSearch(String q) {
    _searchQuery = q;
    notifyListeners();
  }

  void setPriority(String p) {
    _priorityFilter = p;
    notifyListeners();
  }

  void setSort(String s) {
    _sortOrder = s;
    notifyListeners();
  }

  // ── Sample data matching the screenshot ──────────────────────────────────

  static const List<TaskModel> _allTasks = [
    // TODAY
    TaskModel(id: 't1', title: 'Store Inventory Audit',
        storeName: 'Big Bazaar Central', address: 'MG Road, Bengaluru',
        category: TaskCategory.audit, status: TaskStatus.pending,
        priority: TaskPriority.high, group: TaskGroup.today,
        distanceKm: 1.2, arrivalMins: 20),
    TaskModel(id: 't2', title: 'Merchandise Display',
        storeName: 'Reliance Fresh', address: 'Indiranagar, Bengaluru',
        category: TaskCategory.retail, status: TaskStatus.inProgress,
        priority: TaskPriority.medium, group: TaskGroup.today,
        distanceKm: 3.4, arrivalMins: 25),
    TaskModel(id: 't3', title: 'Feedback Survey',
        storeName: 'Spar Hyper', address: 'Bannerghatta, Bengaluru',
        category: TaskCategory.survey, status: TaskStatus.pending,
        priority: TaskPriority.medium, group: TaskGroup.today,
        distanceKm: 5.6, arrivalMins: 45),
    // YESTERDAY
    TaskModel(id: 'y1', title: 'Payment Collection',
        storeName: 'More Megamart', address: 'Koramangala, Bengaluru',
        category: TaskCategory.finance, status: TaskStatus.delayed,
        priority: TaskPriority.low, group: TaskGroup.yesterday,
        distanceKm: 0.8, arrivalMins: 10),
    TaskModel(id: 'y2', title: 'Store Inspection Audit',
        storeName: 'Reliance Digital', address: 'Jayanagar, Bengaluru',
        category: TaskCategory.audit, status: TaskStatus.pending,
        priority: TaskPriority.high, group: TaskGroup.yesterday,
        distanceKm: 4.2, arrivalMins: 30),
    TaskModel(id: 'y3', title: 'Hardware Maintenance',
        storeName: 'Star Bazaar', address: 'Hebbal, Bengaluru',
        category: TaskCategory.retail, status: TaskStatus.delayed,
        priority: TaskPriority.medium, group: TaskGroup.yesterday,
        distanceKm: 9.5, arrivalMins: 45),
    // THIS WEEK
    TaskModel(id: 'w1', title: 'Market Competitor Analysis',
        storeName: 'D-Mart Sarjapur', address: 'Sarjapur Road, Bengaluru',
        category: TaskCategory.survey, status: TaskStatus.pending,
        priority: TaskPriority.medium, group: TaskGroup.thisWeek,
        distanceKm: 6.1, arrivalMins: 35),
    TaskModel(id: 'w2', title: 'Display Unit Setup',
        storeName: 'Nike Factory Store', address: 'Whitefield, Bengaluru',
        category: TaskCategory.retail, status: TaskStatus.pending,
        priority: TaskPriority.high, group: TaskGroup.thisWeek,
        distanceKm: 8.2, arrivalMins: 50),
    TaskModel(id: 'w3', title: 'Promotional Campaign Setup',
        storeName: 'Lifestyle Store', address: 'Orion Mall, Bengaluru',
        category: TaskCategory.retail, status: TaskStatus.pending,
        priority: TaskPriority.high, group: TaskGroup.thisWeek,
        distanceKm: 10.3, arrivalMins: 55),
    // THIS MONTH
    TaskModel(id: 'm1', title: 'Audit Report Filing',
        storeName: 'Zudio Indiranagar', address: 'Indiranagar, Bengaluru',
        category: TaskCategory.audit, status: TaskStatus.pending,
        priority: TaskPriority.low, group: TaskGroup.thisMonth,
        distanceKm: 2.9, arrivalMins: 15),
    TaskModel(id: 'm2', title: 'Customer Loyalty Drive',
        storeName: 'Shoppers Stop', address: 'Koramangala, Bengaluru',
        category: TaskCategory.survey, status: TaskStatus.pending,
        priority: TaskPriority.medium, group: TaskGroup.thisMonth,
        distanceKm: 3.9, arrivalMins: 25),
    TaskModel(id: 'm3', title: 'Annual Stock Reconciliation',
        storeName: 'Croma Electronics', address: 'Phoenix Marketcity, Bengaluru',
        category: TaskCategory.finance, status: TaskStatus.pending,
        priority: TaskPriority.high, group: TaskGroup.thisMonth,
        distanceKm: 7.5, arrivalMins: 40),
  ];

  List<TaskModel> get filteredTasks {
    var list = List<TaskModel>.from(_allTasks);

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list.where((t) =>
          t.title.toLowerCase().contains(q) ||
          t.storeName.toLowerCase().contains(q)).toList();
    }

    if (_priorityFilter != 'ALL') {
      list = list.where((t) => t.priorityLabel == _priorityFilter).toList();
    }

    if (_sortOrder == 'NEAREST') {
      list.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    } else if (_sortOrder == 'FARTHEST') {
      list.sort((a, b) => b.distanceKm.compareTo(a.distanceKm));
    }

    return list;
  }

  Map<TaskGroup, List<TaskModel>> get groupedTasks {
    final filtered = filteredTasks;
    final Map<TaskGroup, List<TaskModel>> result = {};
    for (final g in TaskGroup.values) {
      final items = filtered.where((t) => t.group == g).toList();
      if (items.isNotEmpty) result[g] = items;
    }
    return result;
  }

  int countForGroup(TaskGroup g) =>
      _allTasks.where((t) => t.group == g).length;
}