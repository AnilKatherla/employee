// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// // ─────────────────────────────────────────────────────────────
// // MODEL LAYER
// // ─────────────────────────────────────────────────────────────

// enum OrderStatus { pending, completed }

// class OrderModel {
//   final String id;
//   final String store;
//   final String storeInitial;
//   final Color storeColor;
//   final int items;
//   final double value;
//   final OrderStatus status;
//   final DateTime createdAt;

//   const OrderModel({
//     required this.id,
//     required this.store,
//     required this.storeInitial,
//     required this.storeColor,
//     required this.items,
//     required this.value,
//     required this.status,
//     required this.createdAt,
//   });
// }

// class OrderStats {
//   final double totalRevenue;
//   final int totalOrders;
//   final int totalPending;
//   final int totalCompleted;

//   const OrderStats({
//     required this.totalRevenue,
//     required this.totalOrders,
//     required this.totalPending,
//     required this.totalCompleted,
//   });
// }

// // ─────────────────────────────────────────────────────────────
// // REPOSITORY
// // ─────────────────────────────────────────────────────────────

// class OrderRepository {
//   static final List<OrderModel> _orders = [
//     OrderModel(
//       id: 'ORD-892',
//       store: 'Reliance Fresh',
//       storeInitial: 'R',
//       storeColor: const Color(0xFF6EE7B7),
//       items: 12,
//       value: 14200,
//       status: OrderStatus.pending,
//       createdAt: DateTime.now(),
//     ),
//     OrderModel(
//       id: 'ORD-891',
//       store: 'Global Mart',
//       storeInitial: 'G',
//       storeColor: const Color(0xFF93C5FD),
//       items: 5,
//       value: 6800,
//       status: OrderStatus.completed,
//       createdAt: DateTime.now().subtract(const Duration(hours: 2)),
//     ),
//     OrderModel(
//       id: 'ORD-890',
//       store: 'Daily Needs',
//       storeInitial: 'D',
//       storeColor: const Color(0xFFFCA5A5),
//       items: 23,
//       value: 32500,
//       status: OrderStatus.pending,
//       createdAt: DateTime.now().subtract(const Duration(days: 1)),
//     ),
//     OrderModel(
//       id: 'ORD-889',
//       store: 'SuperMart',
//       storeInitial: 'S',
//       storeColor: const Color(0xFFC4B5FD),
//       items: 8,
//       value: 9800,
//       status: OrderStatus.completed,
//       createdAt: DateTime.now().subtract(const Duration(days: 1)),
//     ),
//   ];

//   Future<List<OrderModel>> fetchOrders() async {
//     await Future.delayed(const Duration(milliseconds: 600));
//     return List.unmodifiable(_orders);
//   }

//   OrderStats computeStats(List<OrderModel> orders) {
//     return OrderStats(
//       totalRevenue: orders.fold(0, (s, o) => s + o.value),
//       totalOrders: orders.length,
//       totalPending: orders.where((o) => o.status == OrderStatus.pending).length,
//       totalCompleted:
//           orders.where((o) => o.status == OrderStatus.completed).length,
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // VIEWMODEL LAYER
// // ─────────────────────────────────────────────────────────────

// enum FilterType { all, pending, completed }

// class OrdersViewModel extends ChangeNotifier {
//   final OrderRepository _repository;

//   OrdersViewModel([OrderRepository? repository])
//       : _repository = repository ?? OrderRepository() {
//     _init();
//   }

//   bool _isLoading = true;
//   String _searchQuery = '';
//   FilterType _activeFilter = FilterType.all;
//   List<OrderModel> _allOrders = [];
//   OrderStats? _stats;
//   String? _error;

//   bool get isLoading => _isLoading;
//   String get searchQuery => _searchQuery;
//   FilterType get activeFilter => _activeFilter;
//   OrderStats? get stats => _stats;
//   String? get error => _error;

//   List<OrderModel> get filteredOrders {
//     return _allOrders.where((order) {
//       final matchFilter = _activeFilter == FilterType.all ||
//           (_activeFilter == FilterType.pending &&
//               order.status == OrderStatus.pending) ||
//           (_activeFilter == FilterType.completed &&
//               order.status == OrderStatus.completed);
//       final matchSearch = _searchQuery.isEmpty ||
//           order.id.toLowerCase().contains(_searchQuery.toLowerCase()) ||
//           order.store.toLowerCase().contains(_searchQuery.toLowerCase());
//       return matchFilter && matchSearch;
//     }).toList();
//   }

//   Future<void> _init() async {
//     try {
//       _isLoading = true;
//       notifyListeners();
//       _allOrders = await _repository.fetchOrders();
//       _stats = _repository.computeStats(_allOrders);
//       _error = null;
//     } catch (e) {
//       _error = e.toString();
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }

//   void setFilter(FilterType filter) {
//     _activeFilter = filter;
//     notifyListeners();
//   }

//   void setSearch(String query) {
//     _searchQuery = query;
//     notifyListeners();
//   }

//   void refresh() => _init();

//   String formatCurrency(double value) {
//     final formatted = value.toStringAsFixed(0);
//     final result = StringBuffer();
//     final chars = formatted.split('').reversed.toList();
//     for (int i = 0; i < chars.length; i++) {
//       if (i == 3 && i < chars.length) result.write(',');
//       else if (i > 3 && (i - 3) % 2 == 0) result.write(',');
//       result.write(chars[i]);
//     }
//     return '₹${result.toString().split('').reversed.join()}';
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // VIEW LAYER — Main Screen
// // ─────────────────────────────────────────────────────────────

// class OrdersDashboardScreen extends StatefulWidget {
//   final OrdersViewModel? viewModel;
//   const OrdersDashboardScreen({super.key, this.viewModel});

//   @override
//   State<OrdersDashboardScreen> createState() => _OrdersDashboardScreenState();
  
// }

// class _OrdersDashboardScreenState extends State<OrdersDashboardScreen>
//     with TickerProviderStateMixin {
//   late final OrdersViewModel _vm;
//   late final VoidCallback _vmListener;
//   late final AnimationController _headerAnim;
//   late final AnimationController _cardsAnim;
//   late final AnimationController _listAnim;
//   late final TextEditingController _searchController;

//   @override
//   void initState() {
//     super.initState();
//     _vm = widget.viewModel ?? context.read<OrdersViewModel>();
//     _searchController = TextEditingController();
//     _headerAnim = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 600))
//       ..forward();
//     _cardsAnim = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 700));
//     _listAnim = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 800));

//     _vmListener = () {
//       if (!_vm.isLoading) {
//         _cardsAnim.forward();
//         Future.delayed(
//             const Duration(milliseconds: 200), () => _listAnim.forward());
//       }
//     };
//     _vm.addListener(_vmListener);
//   }

//   @override
//   void dispose() {
//     _vm.removeListener(_vmListener);
//     _headerAnim.dispose();
//     _cardsAnim.dispose();
//     _listAnim.dispose();
//     _searchController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _vm,
//       builder: (context, _) {
//         return Scaffold(
//           backgroundColor: const Color(0xFF0B0F1C),
//           body: SafeArea(
//             child: Column(
//               children: [
//                 _TopBar(headerAnim: _headerAnim),
//                 Expanded(
//                   child: _vm.isLoading
//                       ? const _LoadingState()
//                       : _vm.error != null
//                           ? _ErrorState(onRetry: _vm.refresh)
//                           : _DashboardContent(
//                               vm: _vm,
//                               cardsAnim: _cardsAnim,
//                               listAnim: _listAnim,
//                               searchController: _searchController,
//                             ),
//                 ),
//               ],
//             ),
//           ),
//           floatingActionButton: _CreateOrderFAB(headerAnim: _headerAnim),
//         );
//       },
//     );
//   }
// }

// // ─── Top Bar ─────────────────────────────────────────────────

// class _TopBar extends StatelessWidget {
//   final AnimationController headerAnim;
//   const _TopBar({required this.headerAnim});

//   @override
//   Widget build(BuildContext context) {
//     final canPop = Navigator.of(context).canPop();
//     return FadeTransition(
//       opacity: headerAnim,
//       child: SlideTransition(
//         position: Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero)
//             .animate(
//                 CurvedAnimation(parent: headerAnim, curve: Curves.easeOut)),
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//           decoration: const BoxDecoration(
//             color: Color(0xFF0B0F1C),
//             border: Border(
//               bottom: BorderSide(color: Color(0xFF1E2D40), width: 1),
//             ),
//           ),
//           child: Row(
//             children: [
//               // Back button
//               if (canPop) ...[
//                 GestureDetector(
//                   onTap: () => Navigator.of(context).pop(),
//                   child: Container(
//                     width: 34,
//                     height: 34,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF111827),
//                       borderRadius: BorderRadius.circular(10),
//                       border: Border.all(color: const Color(0xFF1E2D40)),
//                     ),
//                     child: const Icon(Icons.arrow_back_ios_new_rounded,
//                         size: 14, color: Color(0xFF5A6A8A)),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//               ],
//               // ✅ FIX: Flexible so it shrinks instead of overflowing
//               Flexible(
//                 child: Container(
//                   height: 38,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF111827),
//                     borderRadius: BorderRadius.circular(12),
//                     border: Border.all(color: const Color(0xFF1E2D40)),
//                   ),
//                   child: Row(
//                     children: [
//                       const SizedBox(width: 10),
//                       const Icon(Icons.search,
//                           size: 16, color: Color(0xFF5A6A8A)),
//                       const SizedBox(width: 6),
//                       const Flexible(
//                         child: Text(
//                           'Quick search...',
//                           overflow: TextOverflow.ellipsis, // ✅ clips cleanly
//                           style: TextStyle(
//                               color: Color(0xFF5A6A8A), fontSize: 13),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               _IconBtn(icon: Icons.wb_sunny_outlined),
//               const SizedBox(width: 6),
//               Stack(
//                 children: [
//                   _IconBtn(icon: Icons.notifications_outlined),
//                   Positioned(
//                     right: 3,
//                     top: 3,
//                     child: Container(
//                       width: 15,
//                       height: 15,
//                       decoration: const BoxDecoration(
//                         color: Color(0xFF38BDF8),
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Center(
//                         child: Text('14',
//                             style: TextStyle(
//                                 fontSize: 7,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold)),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(width: 8),
//               Container(
//                 width: 34,
//                 height: 34,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: const Color(0xFF1E293B),
//                   border: Border.all(
//                       color: const Color(0xFF38BDF8).withOpacity(0.5),
//                       width: 1.5),
//                 ),
//                 child:
//                     const Icon(Icons.person, size: 17, color: Color(0xFF93C5FD)),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _IconBtn extends StatelessWidget {
//   final IconData icon;
//   const _IconBtn({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 34,
//       height: 34,
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: const Color(0xFF1E2D40)),
//       ),
//       child: Icon(icon, size: 17, color: const Color(0xFF6A7F96)),
//     );
//   }
// }

// // ─── Dashboard Content ────────────────────────────────────────

// class _DashboardContent extends StatelessWidget {
//   final OrdersViewModel vm;
//   final AnimationController cardsAnim;
//   final AnimationController listAnim;
//   final TextEditingController searchController;

//   const _DashboardContent({
//     required this.vm,
//     required this.cardsAnim,
//     required this.listAnim,
//     required this.searchController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return RefreshIndicator(
//       onRefresh: () async => vm.refresh(),
//       color: const Color(0xFF38BDF8),
//       backgroundColor: const Color(0xFF111827),
//       child: CustomScrollView(
//         physics: const BouncingScrollPhysics(),
//         slivers: [
//           SliverToBoxAdapter(child: _PageHeader(cardsAnim: cardsAnim)),
//           SliverToBoxAdapter(child: _StatsGrid(vm: vm, anim: cardsAnim)),
//           SliverToBoxAdapter(
//             child: _OrderHistorySection(
//               vm: vm,
//               listAnim: listAnim,
//               searchController: searchController,
//             ),
//           ),
//           const SliverToBoxAdapter(child: SizedBox(height: 100)),
//         ],
//       ),
//     );
//   }
// }

// // ─── Page Header ─────────────────────────────────────────────

// class _PageHeader extends StatelessWidget {
//   final AnimationController cardsAnim;
//   const _PageHeader({required this.cardsAnim});

//   @override
//   Widget build(BuildContext context) {
//     return FadeTransition(
//       opacity: cardsAnim,
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   width: 4,
//                   height: 26,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF38BDF8),
//                     borderRadius: BorderRadius.circular(2),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 const Text(
//                   'Orders Dashboard',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.w700,
//                     letterSpacing: -0.5,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 5),
//             const Padding(
//               padding: EdgeInsets.only(left: 14),
//               child: Text(
//                 'Manage store orders and monitor your revenue streams',
//                 style: TextStyle(color: Color(0xFF5A6A8A), fontSize: 12),
//               ),
//             ),
//             const SizedBox(height: 18),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── Stats Grid ───────────────────────────────────────────────

// class _StatsGrid extends StatelessWidget {
//   final OrdersViewModel vm;
//   final AnimationController anim;
//   const _StatsGrid({required this.vm, required this.anim});
  
  

//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     final stats = vm.stats!;
//     final cards = [
//       _StatCardData(
//         label: 'TOTAL REVENUE',
//         value: vm.formatCurrency(stats.totalRevenue),
//         icon: Icons.currency_rupee_rounded,
//         accent: const Color(0xFF38BDF8),
//         delay: 0.0,
//       ),
//       _StatCardData(
//         label: 'TOTAL ORDERS',
//         value: stats.totalOrders.toString(),
//         icon: Icons.shopping_bag_outlined,
//         accent: const Color(0xFF818CF8),
//         delay: 0.1,
//       ),
//       _StatCardData(
//         label: 'TOTAL PENDING',
//         value: stats.totalPending.toString(),
//         icon: Icons.pending_outlined,
//         accent: const Color(0xFFF59E0B),
//         delay: 0.2,
//       ),
//       _StatCardData(
//         label: 'COMPLETED',
//         value: stats.totalCompleted.toString(),
//         icon: Icons.check_circle_outline,
//         accent: const Color(0xFF10B981),
//         delay: 0.3,
//       ),
//     ];

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: GridView.count(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         crossAxisCount: 2,
//         mainAxisSpacing: 12,
//         crossAxisSpacing: 12,
//         // childAspectRatio: 1.50,
//         //double width = MediaQuery.of(context).size.width;

//           childAspectRatio: width < 350 ? 1.7 : 1.5,
//       children: cards
//           .map((c) => _AnimatedStatCard(data: c, anim: anim))
//           .toList(),
//       ),
//     );
//   }
// }

// class _StatCardData {
//   final String label, value;
//   final IconData icon;
//   final Color accent;
//   final double delay;
//   const _StatCardData({
//     required this.label,
//     required this.value,
//     required this.icon,
//     required this.accent,
//     required this.delay,
//   });
// }

// class _AnimatedStatCard extends StatelessWidget {
//   final _StatCardData data;
//   final AnimationController anim;
//   const _AnimatedStatCard({required this.data, required this.anim});

//   @override
//   Widget build(BuildContext context) {
//     final delayedAnim = CurvedAnimation(
//       parent: anim,
//       curve: Interval(data.delay, data.delay + 0.6, curve: Curves.easeOut),
//     );
//     return FadeTransition(
//       opacity: delayedAnim,
//       child: SlideTransition(
//         position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
//             .animate(delayedAnim),
//         child: _StatCard(data: data),
//       ),
//     );
//   }
// }

// class _StatCard extends StatefulWidget {
//   final _StatCardData data;
//   const _StatCard({required this.data});

//   @override
//   State<_StatCard> createState() => _StatCardState();
// }

// class _StatCardState extends State<_StatCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     double width = MediaQuery.of(context).size.width;
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) => setState(() => _pressed = false),
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedScale(
//         scale: _pressed ? 0.95 : 1.0,
//         duration: const Duration(milliseconds: 120),
//         child: Container(
//           padding: const EdgeInsets.all(12), // ✅ FIX: was 14
//           decoration: BoxDecoration(
//             color: const Color(0xFF111827),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: const Color(0xFF1E2D40)),
//             boxShadow: [
//               BoxShadow(
//                 color: widget.data.accent.withOpacity(0.08),
//                 blurRadius: 20,
//                 spreadRadius: -4,
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Container(
//                 // width: 32,
//                 // height: 32,
//                 width: width < 350 ? 28 : 32,
//                  height: width < 350 ? 28 : 32,
//                 decoration: BoxDecoration(
//                   color: widget.data.accent.withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(9),
//                 ),
//                 child:
//                     // Icon(widget.data.icon, size: 16, color: widget.data.accent),
                   

// Icon(
//   widget.data.icon,
//   size: width < 350 ? 14 : 16,
//   color: widget.data.accent,
// ),
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     widget.data.label,
//                     style:  TextStyle(
//                       color: Color(0xFF5A6A8A),
//                       // fontSize: 9,
//                       fontSize: width < 350 ? 8 : 9,
//                       fontWeight: FontWeight.w600,
//                       letterSpacing: 0.7,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     widget.data.value,
//                     style:  TextStyle(
//                       color: Colors.white,
//                       // fontSize: 19,
//                       fontSize: width < 350 ? 15 : 18,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: -0.5,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── Order History Section ────────────────────────────────────

// class _OrderHistorySection extends StatelessWidget {
//   final OrdersViewModel vm;
//   final AnimationController listAnim;
//   final TextEditingController searchController;

//   const _OrderHistorySection({
//     required this.vm,
//     required this.listAnim,
//     required this.searchController,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return FadeTransition(
//       opacity: listAnim,
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 const Text(
//                   'Order History',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w700,
//                     letterSpacing: -0.3,
//                   ),
//                 ),
//                 const Spacer(),
//                 _ExportButton(),
//               ],
//             ),
//             const SizedBox(height: 14),
//             Container(
//               height: 44,
//               decoration: BoxDecoration(
//                 color: const Color(0xFF111827),
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: const Color(0xFF1E2D40)),
//               ),
//               child: TextField(
//                 controller: searchController,
//                 onChanged: vm.setSearch,
//                 style: const TextStyle(color: Colors.white, fontSize: 14),
//                 decoration: const InputDecoration(
//                   hintText: 'Search orders...',
//                   hintStyle:
//                       TextStyle(color: Color(0xFF5A6A8A), fontSize: 13),
//                   prefixIcon: Icon(Icons.search,
//                       size: 18, color: Color(0xFF5A6A8A)),
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(vertical: 13),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 12),
//             _FilterRow(vm: vm),
//             const SizedBox(height: 16),
//             if (vm.filteredOrders.isEmpty)
//               const _EmptyState()
//             else
//               ...vm.filteredOrders.asMap().entries.map(
//                     (e) => _AnimatedOrderCard(
//                       order: e.value,
//                       index: e.key,
//                       anim: listAnim,
//                       vm: vm,
//                     ),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _ExportButton extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: const Color(0xFF1E2D40)),
//       ),
//       child: const Row(
//         children: [
//           Icon(Icons.file_download_outlined,
//               size: 14, color: Color(0xFF6A7F96)),
//           SizedBox(width: 5),
//           Text('Export',
//               style: TextStyle(
//                   color: Color(0xFF6A7F96),
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500)),
//           SizedBox(width: 4),
//           Icon(Icons.keyboard_arrow_down,
//               size: 14, color: Color(0xFF5A6A8A)),
//         ],
//       ),
//     );
//   }
// }

// // ─── Filter Row ───────────────────────────────────────────────

// class _FilterRow extends StatelessWidget {
//   final OrdersViewModel vm;
//   const _FilterRow({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         _FilterChip(
//           label: 'All',
//           icon: Icons.grid_view_rounded,
//           isActive: vm.activeFilter == FilterType.all,
//           onTap: () => vm.setFilter(FilterType.all),
//         ),
//         const SizedBox(width: 8),
//         _FilterChip(
//           label: 'Pending',
//           icon: Icons.schedule,
//           isActive: vm.activeFilter == FilterType.pending,
//           onTap: () => vm.setFilter(FilterType.pending),
//         ),
//         const SizedBox(width: 8),
//         _FilterChip(
//           label: 'Completed',
//           icon: Icons.check_circle_outline,
//           isActive: vm.activeFilter == FilterType.completed,
//           onTap: () => vm.setFilter(FilterType.completed),
//         ),
//       ],
//     );
//   }
// }

// class _FilterChip extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   final bool isActive;
//   final VoidCallback onTap;

//   const _FilterChip({
//     required this.label,
//     required this.icon,
//     required this.isActive,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
//         decoration: BoxDecoration(
//           color: isActive
//               ? const Color(0xFF38BDF8).withOpacity(0.12)
//               : const Color(0xFF111827),
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(
//             color: isActive
//                 ? const Color(0xFF38BDF8).withOpacity(0.4)
//                 : const Color(0xFF1E2D40),
//           ),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               icon,
//               size: 13,
//               color: isActive
//                   ? const Color(0xFF38BDF8)
//                   : const Color(0xFF5A6A8A),
//             ),
//             const SizedBox(width: 5),
//             Text(
//               label,
//               style: TextStyle(
//                 color: isActive
//                     ? const Color(0xFF38BDF8)
//                     : const Color(0xFF6A7F96),
//                 fontSize: 12,
//                 fontWeight:
//                     isActive ? FontWeight.w600 : FontWeight.w400,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─── Animated Order Card ──────────────────────────────────────

// class _AnimatedOrderCard extends StatelessWidget {
//   final OrderModel order;
//   final int index;
//   final AnimationController anim;
//   final OrdersViewModel vm;

//   const _AnimatedOrderCard({
//     required this.order,
//     required this.index,
//     required this.anim,
//     required this.vm,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final delay = (index * 0.1).clamp(0.0, 0.6);
//     final delayedAnim = CurvedAnimation(
//       parent: anim,
//       curve: Interval(delay, (delay + 0.5).clamp(0.0, 1.0),
//           curve: Curves.easeOut),
//     );
//     return FadeTransition(
//       opacity: delayedAnim,
//       child: SlideTransition(
//         position: Tween<Offset>(begin: const Offset(0.05, 0), end: Offset.zero)
//             .animate(delayedAnim),
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 10),
//           child: _OrderCard(order: order, vm: vm),
//         ),
//       ),
//     );
//   }
// }

// class _OrderCard extends StatefulWidget {
//   final OrderModel order;
//   final OrdersViewModel vm;
//   const _OrderCard({required this.order, required this.vm});

//   @override
//   State<_OrderCard> createState() => _OrderCardState();
// }

// class _OrderCardState extends State<_OrderCard> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     final order = widget.order;
//     final isPending = order.status == OrderStatus.pending;

//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) {
//         setState(() => _pressed = false);
//         _showOrderDetail(context, order);
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedScale(
//         scale: _pressed ? 0.97 : 1.0,
//         duration: const Duration(milliseconds: 120),
//         child: Container(
//           padding: const EdgeInsets.all(14),
//           decoration: BoxDecoration(
//             color: const Color(0xFF111827),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: const Color(0xFF1E2D40)),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 44,
//                 height: 44,
//                 decoration: BoxDecoration(
//                   color: order.storeColor.withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(12),
//                   border:
//                       Border.all(color: order.storeColor.withOpacity(0.3)),
//                 ),
//                 child: Center(
//                   child: Text(
//                     order.storeInitial,
//                     style: TextStyle(
//                       color: order.storeColor,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Text(
//                           order.id,
//                           style: const TextStyle(
//                             color: Color(0xFF38BDF8),
//                             fontSize: 13,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                         const Spacer(),
//                         Text(
//                           widget.vm.formatCurrency(order.value),
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 4),
//                     Row(
//                       children: [
//                         Text(
//                           order.store,
//                           style: const TextStyle(
//                             color: Color(0xFFB0BEC5),
//                             fontSize: 13,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                         const Spacer(),
//                         _StatusBadge(isPending: isPending),
//                       ],
//                     ),
//                     const SizedBox(height: 6),
//                     Row(
//                       children: [
//                         const Icon(Icons.inventory_2_outlined,
//                             size: 12, color: Color(0xFF5A6A8A)),
//                         const SizedBox(width: 4),
//                         Text(
//                           '${order.items} items',
//                           style: const TextStyle(
//                               color: Color(0xFF5A6A8A), fontSize: 11),
//                         ),
//                         const SizedBox(width: 12),
//                         const Icon(Icons.access_time_outlined,
//                             size: 12, color: Color(0xFF5A6A8A)),
//                         const SizedBox(width: 4),
//                         Text(
//                           order.createdAt.day == DateTime.now().day
//                               ? 'Today'
//                               : 'Yesterday',
//                           style: const TextStyle(
//                               color: Color(0xFF5A6A8A), fontSize: 11),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _showOrderDetail(BuildContext context, OrderModel order) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder: (_) => _OrderDetailSheet(order: order, vm: widget.vm),
//     );
//   }
// }

// class _StatusBadge extends StatelessWidget {
//   final bool isPending;
//   const _StatusBadge({required this.isPending});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//       decoration: BoxDecoration(
//         color: isPending
//             ? const Color(0xFFF59E0B).withOpacity(0.12)
//             : const Color(0xFF10B981).withOpacity(0.12),
//         borderRadius: BorderRadius.circular(6),
//         border: Border.all(
//           color: isPending
//               ? const Color(0xFFF59E0B).withOpacity(0.3)
//               : const Color(0xFF10B981).withOpacity(0.3),
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 5,
//             height: 5,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: isPending
//                   ? const Color(0xFFF59E0B)
//                   : const Color(0xFF10B981),
//             ),
//           ),
//           const SizedBox(width: 4),
//           Text(
//             isPending ? 'Pending' : 'Completed',
//             style: TextStyle(
//               color: isPending
//                   ? const Color(0xFFF59E0B)
//                   : const Color(0xFF10B981),
//               fontSize: 10,
//               fontWeight: FontWeight.w600,
//               letterSpacing: 0.3,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─── Order Detail Bottom Sheet ────────────────────────────────

// class _OrderDetailSheet extends StatelessWidget {
//   final OrderModel order;
//   final OrdersViewModel vm;
//   const _OrderDetailSheet({required this.order, required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     final isPending = order.status == OrderStatus.pending;
//     return Container(
//       padding:
//           EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//       decoration: const BoxDecoration(
//         color: Color(0xFF111827),
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Center(
//               child: Container(
//                 width: 36,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF2E4060),
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Row(
//               children: [
//                 Container(
//                   width: 48,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     color: order.storeColor.withOpacity(0.15),
//                     borderRadius: BorderRadius.circular(14),
//                     border: Border.all(
//                         color: order.storeColor.withOpacity(0.3)),
//                   ),
//                   child: Center(
//                     child: Text(order.storeInitial,
//                         style: TextStyle(
//                             color: order.storeColor,
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold)),
//                   ),
//                 ),
//                 const SizedBox(width: 14),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(order.id,
//                         style: const TextStyle(
//                             color: Color(0xFF38BDF8),
//                             fontWeight: FontWeight.w600,
//                             fontSize: 14)),
//                     Text(order.store,
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w700,
//                             fontSize: 18)),
//                   ],
//                 ),
//                 const Spacer(),
//                 _StatusBadge(isPending: isPending),
//               ],
//             ),
//             const SizedBox(height: 24),
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF0B0F1C),
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(color: const Color(0xFF1E2D40)),
//               ),
//               child: Column(
//                 children: [
//                   _DetailRow(label: 'Items', value: '${order.items} items'),
//                   const SizedBox(height: 12),
//                   _DetailRow(
//                       label: 'Order Value',
//                       value: vm.formatCurrency(order.value)),
//                   const SizedBox(height: 12),
//                   _DetailRow(
//                       label: 'Date',
//                       value: order.createdAt.day == DateTime.now().day
//                           ? 'Today'
//                           : 'Yesterday'),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () => Navigator.pop(context),
//                     style: OutlinedButton.styleFrom(
//                       side: const BorderSide(color: Color(0xFF1E2D40)),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12)),
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                     ),
//                     child: const Text('Close',
//                         style: TextStyle(color: Color(0xFF6A7F96))),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () => Navigator.pop(context),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF38BDF8),
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12)),
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                     ),
//                     child: const Text('View Order',
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w600)),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _DetailRow extends StatelessWidget {
//   final String label, value;
//   const _DetailRow({required this.label, required this.value});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label,
//             style:
//                 const TextStyle(color: Color(0xFF5A6A8A), fontSize: 13)),
//         Text(value,
//             style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600)),
//       ],
//     );
//   }
// }

// // ─── FAB ─────────────────────────────────────────────────────
// // ✅ FIX: Replaced FloatingActionButton.extended (~56px) with a slim
// //         ElevatedButton.icon in a SizedBox(height: 44) for a sleek
// //         mobile-friendly look with sky-blue glow shadow.

// class _CreateOrderFAB extends StatelessWidget {
//   final AnimationController headerAnim;
//   const _CreateOrderFAB({required this.headerAnim});

//   @override
//   Widget build(BuildContext context) {
//     return ScaleTransition(
//       scale: CurvedAnimation(parent: headerAnim, curve: Curves.elasticOut),
//       child: SizedBox(
//         height: 44, // ✅ slim height
//         child: ElevatedButton.icon(
//           onPressed: () {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: const Text('Create Order tapped'),
//                 backgroundColor: const Color(0xFF38BDF8),
//                 behavior: SnackBarBehavior.floating,
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10)),
//               ),
//             );
//           },
//           style: ElevatedButton.styleFrom(
//             backgroundColor: const Color(0xFF38BDF8),
//             foregroundColor: Colors.white,
//             elevation: 8,
//             shadowColor: const Color(0xFF38BDF8).withOpacity(0.45),
//             padding: const EdgeInsets.symmetric(horizontal: 22),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(14),
//             ),
//           ),
//           icon: const Icon(Icons.add_rounded, size: 20, color: Colors.white),
//           label: const Text(
//             'Create Order',
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.w700,
//               fontSize: 14,
//               letterSpacing: 0.3,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── Loading / Error / Empty States ──────────────────────────

// class _LoadingState extends StatelessWidget {
//   const _LoadingState();

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           SizedBox(
//             width: 32,
//             height: 32,
//             child: CircularProgressIndicator(
//               strokeWidth: 2.5,
//               color: Color(0xFF38BDF8),
//             ),
//           ),
//           SizedBox(height: 16),
//           Text('Loading orders...',
//               style: TextStyle(color: Color(0xFF5A6A8A), fontSize: 13)),
//         ],
//       ),
//     );
//   }
// }

// class _ErrorState extends StatelessWidget {
//   final VoidCallback onRetry;
//   const _ErrorState({required this.onRetry});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Icon(Icons.error_outline,
//               size: 48, color: Color(0xFFEF4444)),
//           const SizedBox(height: 12),
//           const Text('Something went wrong',
//               style: TextStyle(color: Color(0xFF6A7F96))),
//           const SizedBox(height: 16),
//           ElevatedButton(
//             onPressed: onRetry,
//             style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF38BDF8)),
//             child: const Text('Retry'),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _EmptyState extends StatelessWidget {
//   const _EmptyState();

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Padding(
//         padding: EdgeInsets.all(32),
//         child: Column(
//           children: [
//             Icon(Icons.inbox_outlined,
//                 size: 48, color: Color(0xFF2E4060)),
//             SizedBox(height: 12),
//             Text('No orders found',
//                 style:
//                     TextStyle(color: Color(0xFF5A6A8A), fontSize: 14)),
//           ],
//         ),
//       ),
//     );
//   }
// }
// orders_dashboard_screen.dart
//
// Flutter implementation of the Orders Dashboard screen — Light Theme Edition.
// Architecture : MVVM  (Model → ViewModel → View)
// Layout       : Mobile-first, SafeArea aware, no overflow
// Design       : Consistent with MyTasksScreen / StoreVisitsScreen light SaaS theme

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ════════════════════════════════════════════════════════
// DESIGN TOKENS — import from shared app_colors.dart in production
// ════════════════════════════════════════════════════════

abstract class AppColors {
  // Backgrounds
  static const Color scaffold   = Color(0xFFF5F7FA);
  static const Color card       = Color(0xFFFFFFFF);
  static const Color cardAlt    = Color(0xFFF9FAFB);
  static const Color panelBg    = Color(0xFFEEF2F7);

  // Borders & dividers
  static const Color border     = Color(0xFFE4E9F0);
  static const Color divider    = Color(0xFFF0F2F6);

  // Text
  static const Color textPrimary   = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textMuted     = Color(0xFF9CA3AF);

  // Accents
  static const Color blue       = Color(0xFF0EA5E9);
  static const Color blueSoft   = Color(0xFFE0F2FE);
  static const Color green      = Color(0xFF10B981);
  static const Color greenSoft  = Color(0xFFD1FAE5);
  static const Color purple     = Color(0xFF6366F1);
  static const Color purpleSoft = Color(0xFFEDE9FE);
  static const Color amber      = Color(0xFFF59E0B);
  static const Color amberSoft  = Color(0xFFFEF3C7);
  static const Color red        = Color(0xFFEF4444);
  static const Color redSoft    = Color(0xFFFEE2E2);

  // Shadows
  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowMid   = Color(0x14000000);
}

abstract class AppTextStyles {
  static const TextStyle labelXS = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.7,
    color: AppColors.textMuted,
  );

  static const TextStyle labelSM = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textMuted,
  );

  static const TextStyle bodySM = TextStyle(
    fontSize: 11,
    color: AppColors.textSecondary,
  );

  static const TextStyle bodyMD = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleSM = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleMD = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
}

// Shared card decoration — identical to MyTasksScreen & StoreVisitsScreen
BoxDecoration _cardDecoration({double radius = 14, Color? color}) =>
    BoxDecoration(
      color: color ?? AppColors.card,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 2)),
        BoxShadow(color: AppColors.shadowMid,   blurRadius: 1, offset: Offset(0, 1)),
      ],
    );

// ════════════════════════════════════════════════════════
// MODEL LAYER
// ════════════════════════════════════════════════════════

enum OrderStatus { pending, completed }

class OrderModel {
  final String id;
  final String store;
  final String storeInitial;
  final Color storeColor;
  final int items;
  final double value;
  final OrderStatus status;
  final DateTime createdAt;

  const OrderModel({
    required this.id,
    required this.store,
    required this.storeInitial,
    required this.storeColor,
    required this.items,
    required this.value,
    required this.status,
    required this.createdAt,
  });
}

class OrderStats {
  final double totalRevenue;
  final int totalOrders;
  final int totalPending;
  final int totalCompleted;

  const OrderStats({
    required this.totalRevenue,
    required this.totalOrders,
    required this.totalPending,
    required this.totalCompleted,
  });
}

// ════════════════════════════════════════════════════════
// REPOSITORY
// ════════════════════════════════════════════════════════

class OrderRepository {
  static final List<OrderModel> _orders = [
    OrderModel(
      id: 'ORD-892',
      store: 'Reliance Fresh',
      storeInitial: 'R',
      storeColor: const Color(0xFF10B981),
      items: 12,
      value: 14200,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
    ),
    OrderModel(
      id: 'ORD-891',
      store: 'Global Mart',
      storeInitial: 'G',
      storeColor: const Color(0xFF0EA5E9),
      items: 5,
      value: 6800,
      status: OrderStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    OrderModel(
      id: 'ORD-890',
      store: 'Daily Needs',
      storeInitial: 'D',
      storeColor: const Color(0xFFEF4444),
      items: 23,
      value: 32500,
      status: OrderStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    OrderModel(
      id: 'ORD-889',
      store: 'SuperMart',
      storeInitial: 'S',
      storeColor: const Color(0xFF6366F1),
      items: 8,
      value: 9800,
      status: OrderStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  Future<List<OrderModel>> fetchOrders() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.unmodifiable(_orders);
  }

  OrderStats computeStats(List<OrderModel> orders) {
    return OrderStats(
      totalRevenue:   orders.fold(0, (s, o) => s + o.value),
      totalOrders:    orders.length,
      totalPending:   orders.where((o) => o.status == OrderStatus.pending).length,
      totalCompleted: orders.where((o) => o.status == OrderStatus.completed).length,
    );
  }
}

// ════════════════════════════════════════════════════════
// VIEWMODEL LAYER
// ════════════════════════════════════════════════════════

enum FilterType { all, pending, completed }

class OrdersViewModel extends ChangeNotifier {
  final OrderRepository _repository;

  OrdersViewModel([OrderRepository? repository])
      : _repository = repository ?? OrderRepository() {
    _init();
  }

  bool _isLoading = true;
  String _searchQuery = '';
  FilterType _activeFilter = FilterType.all;
  List<OrderModel> _allOrders = [];
  OrderStats? _stats;
  String? _error;

  bool get isLoading    => _isLoading;
  String get searchQuery => _searchQuery;
  FilterType get activeFilter => _activeFilter;
  OrderStats? get stats => _stats;
  String? get error     => _error;

  List<OrderModel> get filteredOrders {
    return _allOrders.where((order) {
      final matchFilter = _activeFilter == FilterType.all ||
          (_activeFilter == FilterType.pending   && order.status == OrderStatus.pending) ||
          (_activeFilter == FilterType.completed && order.status == OrderStatus.completed);
      final matchSearch = _searchQuery.isEmpty ||
          order.id.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          order.store.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchFilter && matchSearch;
    }).toList();
  }

  Future<void> _init() async {
    try {
      _isLoading = true;
      notifyListeners();
      _allOrders = await _repository.fetchOrders();
      _stats     = _repository.computeStats(_allOrders);
      _error     = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setFilter(FilterType filter) {
    if (_activeFilter == filter) return;
    _activeFilter = filter;
    notifyListeners();
  }

  void setSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void refresh() => _init();

  String formatCurrency(double value) {
    final formatted = value.toStringAsFixed(0);
    final result = StringBuffer();
    final chars  = formatted.split('').reversed.toList();
    for (int i = 0; i < chars.length; i++) {
      if (i == 3 && i < chars.length)          result.write(',');
      else if (i > 3 && (i - 3) % 2 == 0)     result.write(',');
      result.write(chars[i]);
    }
    return '₹${result.toString().split('').reversed.join()}';
  }
}

// ════════════════════════════════════════════════════════
// ENTRY POINT
// ════════════════════════════════════════════════════════

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.scaffold,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.blue,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.card,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      home: ChangeNotifierProvider(
        create: (_) => OrdersViewModel(),
        child: const OrdersDashboardScreen(),
      ),
    ),
  );
}

// ════════════════════════════════════════════════════════
// SCREEN  (Stateful — owns animation controllers only)
// ════════════════════════════════════════════════════════

class OrdersDashboardScreen extends StatefulWidget {
  final OrdersViewModel? viewModel;
  const OrdersDashboardScreen({super.key, this.viewModel});

  @override
  State<OrdersDashboardScreen> createState() => _OrdersDashboardScreenState();
}

class _OrdersDashboardScreenState extends State<OrdersDashboardScreen>
    with TickerProviderStateMixin {
  late final OrdersViewModel _vm;
  late final VoidCallback _vmListener;
  late final AnimationController _headerAnim;
  late final AnimationController _cardsAnim;
  late final AnimationController _listAnim;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _vm = widget.viewModel ?? context.read<OrdersViewModel>();
    _searchController = TextEditingController();

    _headerAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 600))
      ..forward();
    _cardsAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _listAnim  = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

    _vmListener = () {
      if (!_vm.isLoading) {
        _cardsAnim.forward();
        Future.delayed(const Duration(milliseconds: 200), () => _listAnim.forward());
      }
    };
    _vm.addListener(_vmListener);
  }

  @override
  void dispose() {
    _vm.removeListener(_vmListener);
    _headerAnim.dispose();
    _cardsAnim.dispose();
    _listAnim.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _vm,
      builder: (context, _) => Scaffold(
        backgroundColor: AppColors.scaffold,
        appBar: _OrdersAppBar(headerAnim: _headerAnim),
        body: SafeArea(
          top: false,
          child: _vm.isLoading
              ? const _LoadingState()
              : _vm.error != null
                  ? _ErrorState(onRetry: _vm.refresh)
                  : _DashboardContent(
                      vm: _vm,
                      cardsAnim: _cardsAnim,
                      listAnim: _listAnim,
                      searchController: _searchController,
                    ),
        ),
        floatingActionButton: _CreateOrderFAB(anim: _headerAnim),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// APP BAR
// ════════════════════════════════════════════════════════

class _OrdersAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AnimationController headerAnim;
  const _OrdersAppBar({required this.headerAnim});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 0.5);

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    return FadeTransition(
      opacity: headerAnim,
      child: AppBar(
        backgroundColor: AppColors.card,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: canPop
            ? Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Center(
                  child: _AppBarIconButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                ),
              )
            : null,
        titleSpacing: canPop ? 6 : 16,
        title: Flexible(
          child: _AppBarSearchField(),
        ),
        actions: [
          _AppBarIconButton(
            icon: Icons.wb_sunny_outlined,
            iconColor: AppColors.amber,
            onTap: () {},
          ),
          const SizedBox(width: 8),
          _NotificationButton(),
          const SizedBox(width: 8),
          _AvatarButton(),
          const SizedBox(width: 12),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: AppColors.border),
        ),
      ),
    );
  }
}

class _AppBarSearchField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: AppColors.panelBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const SizedBox(width: 10),
          const Icon(Icons.search_rounded, size: 15, color: AppColors.textMuted),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              'Quick search...',
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodySM.copyWith(color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;

  const _AppBarIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor = AppColors.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1)),
          ],
        ),
        child: Icon(icon, size: 16, color: iconColor),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _AppBarIconButton(icon: Icons.notifications_outlined, onTap: () {}),
        Positioned(
          top: 1,
          right: 1,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: AppColors.red,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.card, width: 1.5),
            ),
            child: const Text(
              '14',
              style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

class _AvatarButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: AppColors.panelBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: const Icon(Icons.person_outline_rounded, color: AppColors.textMuted, size: 18),
    );
  }
}

// ════════════════════════════════════════════════════════
// DASHBOARD CONTENT
// ════════════════════════════════════════════════════════

class _DashboardContent extends StatelessWidget {
  final OrdersViewModel vm;
  final AnimationController cardsAnim;
  final AnimationController listAnim;
  final TextEditingController searchController;

  const _DashboardContent({
    required this.vm,
    required this.cardsAnim,
    required this.listAnim,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => vm.refresh(),
      color: AppColors.blue,
      backgroundColor: AppColors.card,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: _PageHeader(anim: cardsAnim)),
          SliverToBoxAdapter(child: _StatsGrid(vm: vm, anim: cardsAnim)),
          SliverToBoxAdapter(
            child: _OrderHistorySection(
              vm: vm,
              listAnim: listAnim,
              searchController: searchController,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 110)),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// PAGE HEADER
// ════════════════════════════════════════════════════════

class _PageHeader extends StatelessWidget {
  final AnimationController anim;
  const _PageHeader({required this.anim});

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: anim,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 22, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Breadcrumb tag — mirrors other screens
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.blueSoft,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.blue.withOpacity(0.2)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.shopping_bag_outlined, color: AppColors.blue, size: 10),
                  const SizedBox(width: 5),
                  Text('ORDERS', style: AppTextStyles.labelXS.copyWith(color: AppColors.blue)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(text: 'Orders ', style: AppTextStyles.heading),
                  TextSpan(
                    text: 'Dashboard',
                    style: AppTextStyles.heading.copyWith(color: AppColors.blue),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 3),
            Text(
              'Manage store orders and monitor revenue streams',
              style: AppTextStyles.bodySM,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// STATS GRID
// ════════════════════════════════════════════════════════

class _StatsGrid extends StatelessWidget {
  final OrdersViewModel vm;
  final AnimationController anim;
  const _StatsGrid({required this.vm, required this.anim});

  @override
  Widget build(BuildContext context) {
    final stats = vm.stats!;
    final screenWidth = MediaQuery.of(context).size.width;

    final cards = [
      _StatCardData(
        label: 'TOTAL REVENUE',
        value: vm.formatCurrency(stats.totalRevenue),
        icon: Icons.currency_rupee_rounded,
        accent: AppColors.blue,
        softColor: AppColors.blueSoft,
        delay: 0.0,
      ),
      _StatCardData(
        label: 'TOTAL ORDERS',
        value: stats.totalOrders.toString(),
        icon: Icons.shopping_bag_outlined,
        accent: AppColors.purple,
        softColor: AppColors.purpleSoft,
        delay: 0.1,
      ),
      _StatCardData(
        label: 'PENDING',
        value: stats.totalPending.toString(),
        icon: Icons.pending_outlined,
        accent: AppColors.amber,
        softColor: AppColors.amberSoft,
        delay: 0.2,
      ),
      _StatCardData(
        label: 'COMPLETED',
        value: stats.totalCompleted.toString(),
        icon: Icons.check_circle_outline,
        accent: AppColors.green,
        softColor: AppColors.greenSoft,
        delay: 0.3,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: screenWidth < 350 ? 1.7 : 1.55,
        children: cards.map((c) => _AnimatedStatCard(data: c, anim: anim)).toList(),
      ),
    );
  }
}

class _StatCardData {
  final String label, value;
  final IconData icon;
  final Color accent;
  final Color softColor;
  final double delay;

  const _StatCardData({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
    required this.softColor,
    required this.delay,
  });
}

class _AnimatedStatCard extends StatelessWidget {
  final _StatCardData data;
  final AnimationController anim;
  const _AnimatedStatCard({required this.data, required this.anim});

  @override
  Widget build(BuildContext context) {
    final delayed = CurvedAnimation(
      parent: anim,
      curve: Interval(data.delay, data.delay + 0.6, curve: Curves.easeOut),
    );
    return FadeTransition(
      opacity: delayed,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
            .animate(delayed),
        child: _StatCard(data: data),
      ),
    );
  }
}

class _StatCard extends StatefulWidget {
  final _StatCardData data;
  const _StatCard({required this.data});

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final d = widget.data;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp:   (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              const BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 2)),
              BoxShadow(color: d.accent.withOpacity(0.06), blurRadius: 16, spreadRadius: -4),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: screenWidth < 350 ? 28 : 32,
                height: screenWidth < 350 ? 28 : 32,
                decoration: BoxDecoration(
                  color: d.softColor,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: d.accent.withOpacity(0.2)),
                ),
                child: Icon(d.icon, size: screenWidth < 350 ? 14 : 16, color: d.accent),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.label,
                    style: AppTextStyles.labelXS.copyWith(
                      fontSize: screenWidth < 350 ? 8 : 9,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    d.value,
                    style: AppTextStyles.heading.copyWith(
                      fontSize: screenWidth < 350 ? 15 : 19,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// ORDER HISTORY SECTION
// ════════════════════════════════════════════════════════

class _OrderHistorySection extends StatelessWidget {
  final OrdersViewModel vm;
  final AnimationController listAnim;
  final TextEditingController searchController;

  const _OrderHistorySection({
    required this.vm,
    required this.listAnim,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: listAnim,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section title row
            Row(
              children: [
                Text('Order History', style: AppTextStyles.heading.copyWith(fontSize: 17)),
                const Spacer(),
                _ExportButton(),
              ],
            ),
            const SizedBox(height: 14),

            // Search bar
            Container(
              height: 44,
              decoration: _cardDecoration(radius: 12),
              child: TextField(
                controller: searchController,
                onChanged: vm.setSearch,
                style: AppTextStyles.bodyMD,
                decoration: InputDecoration(
                  hintText: 'Search orders...',
                  hintStyle: AppTextStyles.bodySM.copyWith(color: AppColors.textMuted),
                  prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.textMuted),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 13),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Filter chips
            _OrderFilterRow(vm: vm),
            const SizedBox(height: 16),

            // Order cards or empty state
            if (vm.filteredOrders.isEmpty)
              const _EmptyState()
            else
              ...vm.filteredOrders.asMap().entries.map(
                (e) => _AnimatedOrderCard(
                  order: e.value,
                  index: e.key,
                  anim: listAnim,
                  vm: vm,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─── Export Button ────────────────────────────────────────────

class _ExportButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: _cardDecoration(radius: 8),
        child: const Row(
          children: [
            Icon(Icons.file_download_outlined, size: 14, color: AppColors.textMuted),
            SizedBox(width: 5),
            Text('Export', style: AppTextStyles.bodySM),
            SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}

// ─── Filter Row ───────────────────────────────────────────────

class _OrderFilterRow extends StatelessWidget {
  final OrdersViewModel vm;
  const _OrderFilterRow({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        OrderFilterChip(
          label: 'All',
          icon: Icons.grid_view_rounded,
          isActive: vm.activeFilter == FilterType.all,
          onTap: () => vm.setFilter(FilterType.all),
        ),
        const SizedBox(width: 8),
        OrderFilterChip(
          label: 'Pending',
          icon: Icons.schedule_rounded,
          isActive: vm.activeFilter == FilterType.pending,
          onTap: () => vm.setFilter(FilterType.pending),
        ),
        const SizedBox(width: 8),
        OrderFilterChip(
          label: 'Completed',
          icon: Icons.check_circle_outline_rounded,
          isActive: vm.activeFilter == FilterType.completed,
          onTap: () => vm.setFilter(FilterType.completed),
        ),
      ],
    );
  }
}

/// Reusable filter chip — consistent with VisitFilterChip & TaskFilterChip.
class OrderFilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const OrderFilterChip({
    super.key,
    required this.label,
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isActive ? AppColors.blue.withOpacity(0.08) : AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? AppColors.blue.withOpacity(0.35) : AppColors.border,
          ),
          boxShadow: isActive
              ? []
              : const [BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1))],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13,
              color: isActive ? AppColors.blue : AppColors.textMuted,
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColors.blue : AppColors.textSecondary,
                fontSize: 12,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// ORDER CARD
// ════════════════════════════════════════════════════════

class _AnimatedOrderCard extends StatelessWidget {
  final OrderModel order;
  final int index;
  final AnimationController anim;
  final OrdersViewModel vm;

  const _AnimatedOrderCard({
    required this.order,
    required this.index,
    required this.anim,
    required this.vm,
  });

  @override
  Widget build(BuildContext context) {
    final delay = (index * 0.1).clamp(0.0, 0.6);
    final delayed = CurvedAnimation(
      parent: anim,
      curve: Interval(delay, (delay + 0.5).clamp(0.0, 1.0), curve: Curves.easeOut),
    );
    return FadeTransition(
      opacity: delayed,
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0.05, 0), end: Offset.zero)
            .animate(delayed),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: OrderCard(order: order, vm: vm),
        ),
      ),
    );
  }
}

/// Public, reusable order card.
class OrderCard extends StatefulWidget {
  final OrderModel order;
  final OrdersViewModel vm;
  const OrderCard({super.key, required this.order, required this.vm});

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final isPending = order.status == OrderStatus.pending;
    final isToday   = order.createdAt.day == DateTime.now().day;

    return GestureDetector(
      onTapDown:   (_) => setState(() => _pressed = true),
      onTapUp:     (_) {
        setState(() => _pressed = false);
        _showDetail(context);
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: _cardDecoration(),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Store avatar
              _StoreAvatar(initial: order.storeInitial, color: order.storeColor),
              const SizedBox(width: 12),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Order ID + value
                    Row(
                      children: [
                        Text(
                          order.id,
                          style: AppTextStyles.titleSM.copyWith(color: AppColors.blue),
                        ),
                        const Spacer(),
                        Text(
                          widget.vm.formatCurrency(order.value),
                          style: AppTextStyles.heading.copyWith(fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Store name + status badge
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            order.store,
                            style: AppTextStyles.bodyMD,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        OrderStatusBadge(isPending: isPending),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Meta row
                    Row(
                      children: [
                        const Icon(Icons.inventory_2_outlined, size: 12, color: AppColors.textMuted),
                        const SizedBox(width: 4),
                        Text('${order.items} items', style: AppTextStyles.bodySM),
                        const SizedBox(width: 12),
                        const Icon(Icons.access_time_outlined, size: 12, color: AppColors.textMuted),
                        const SizedBox(width: 4),
                        Text(isToday ? 'Today' : 'Yesterday', style: AppTextStyles.bodySM),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => OrderDetailSheet(order: widget.order, vm: widget.vm),
    );
  }
}

class _StoreAvatar extends StatelessWidget {
  final String initial;
  final Color color;
  const _StoreAvatar({required this.initial, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Center(
        child: Text(
          initial,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

/// Reusable status badge — exportable.
class OrderStatusBadge extends StatelessWidget {
  final bool isPending;
  const OrderStatusBadge({super.key, required this.isPending});

  @override
  Widget build(BuildContext context) {
    final color = isPending ? AppColors.amber : AppColors.green;
    final soft  = isPending ? AppColors.amberSoft : AppColors.greenSoft;
    final label = isPending ? 'Pending' : 'Completed';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// ORDER DETAIL BOTTOM SHEET  — public & reusable
// ════════════════════════════════════════════════════════

class OrderDetailSheet extends StatelessWidget {
  final OrderModel order;
  final OrdersViewModel vm;
  const OrderDetailSheet({super.key, required this.order, required this.vm});

  @override
  Widget build(BuildContext context) {
    final isPending = order.status == OrderStatus.pending;
    final isToday   = order.createdAt.day == DateTime.now().day;

    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: const BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Header
            Row(
              children: [
                _StoreAvatar(initial: order.storeInitial, color: order.storeColor),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.id,
                        style: AppTextStyles.titleSM.copyWith(color: AppColors.blue),
                      ),
                      const SizedBox(height: 2),
                      Text(order.store, style: AppTextStyles.heading.copyWith(fontSize: 17)),
                    ],
                  ),
                ),
                OrderStatusBadge(isPending: isPending),
              ],
            ),
            const SizedBox(height: 20),

            // Detail rows
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.panelBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  _DetailRow(label: 'Items',       value: '${order.items} items'),
                  const SizedBox(height: 12),
                  _DetailRow(label: 'Order Value', value: vm.formatCurrency(order.value)),
                  const SizedBox(height: 12),
                  _DetailRow(label: 'Date',        value: isToday ? 'Today' : 'Yesterday'),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.border),
                      foregroundColor: AppColors.textSecondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Close'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'View Order',
                      style: TextStyle(fontWeight: FontWeight.w700),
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

class _DetailRow extends StatelessWidget {
  final String label, value;
  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodySM),
        Text(value,  style: AppTextStyles.titleSM),
      ],
    );
  }
}

// ════════════════════════════════════════════════════════
// FAB
// ════════════════════════════════════════════════════════

class _CreateOrderFAB extends StatelessWidget {
  final AnimationController anim;
  const _CreateOrderFAB({required this.anim});

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: CurvedAnimation(parent: anim, curve: Curves.elasticOut),
      child: SizedBox(
        height: 44,
        child: ElevatedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Create Order tapped'),
                backgroundColor: AppColors.blue,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blue,
            foregroundColor: Colors.white,
            elevation: 4,
            shadowColor: AppColors.blue.withOpacity(0.35),
            padding: const EdgeInsets.symmetric(horizontal: 22),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          icon: const Icon(Icons.add_rounded, size: 20, color: Colors.white),
          label: const Text(
            'Create Order',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, letterSpacing: 0.3),
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// LOADING / ERROR / EMPTY STATES
// ════════════════════════════════════════════════════════

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.blue),
          ),
          SizedBox(height: 16),
          Text('Loading orders...', style: AppTextStyles.bodySM),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorState({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.redSoft,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.red.withOpacity(0.2)),
            ),
            child: const Icon(Icons.error_outline_rounded, size: 26, color: AppColors.red),
          ),
          const SizedBox(height: 12),
          Text('Something went wrong', style: AppTextStyles.titleMD.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.panelBg,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(Icons.inbox_outlined, size: 24, color: AppColors.textMuted),
            ),
            const SizedBox(height: 12),
            Text('No orders found', style: AppTextStyles.bodyMD.copyWith(color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}