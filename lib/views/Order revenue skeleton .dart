import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const OrderRevenueApp());
}

class OrderRevenueApp extends StatelessWidget {
  const OrderRevenueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Order Revenue',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF4F6FB)),
      home: const OrderRevenueScreen(),
    );
  }
}

// ── COLORS ────────────────────────────────────────────────
class C {
  static const bg        = Color(0xFFF4F6FB);
  static const surface   = Color(0xFFFFFFFF);
  static const card      = Color(0xFFFFFFFF);
  static const border    = Color(0xFFE8EAF6);
  static const shimBase  = Color(0xFFEEF0F8);
  static const shimHigh  = Color(0xFFDDE0F0);
  static const accent    = Color(0xFF4F46E5);
  static const accentB   = Color(0xFF10B981);
  static const accentC   = Color(0xFFEF4444);
  static const accentD   = Color(0xFFF59E0B);
  static const textDim   = Color(0xFFCBCEE0);
}

// ── MAIN SCREEN ───────────────────────────────────────────
class OrderRevenueScreen extends StatefulWidget {
  const OrderRevenueScreen({super.key});
  @override
  State<OrderRevenueScreen> createState() => _OrderRevenueScreenState();
}

class _OrderRevenueScreenState extends State<OrderRevenueScreen>
    with TickerProviderStateMixin {

  late AnimationController _shimmer;
  late AnimationController _pulse;
  late AnimationController _dots;
  late AnimationController _wave;
  late AnimationController _stagger;

  late Animation<double> _shimmerAnim;
  late Animation<double> _pulseAnim;
  late Animation<int>    _dotsAnim;
  late Animation<double> _waveAnim;
  late Animation<double> _staggerAnim;

  int _navIndex = 1;

  @override
  void initState() {
    super.initState();

    _shimmer = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))
      ..repeat();
    _shimmerAnim = Tween<double>(begin: -1.5, end: 2.5).animate(
      CurvedAnimation(parent: _shimmer, curve: Curves.easeInOut));

    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _pulse, curve: Curves.easeInOut));

    _dots = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat();
    _dotsAnim = IntTween(begin: 0, end: 3).animate(_dots);

    _wave = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))
      ..repeat();
    _waveAnim = Tween<double>(begin: 0, end: 2 * math.pi).animate(_wave);

    _stagger = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))
      ..repeat();
    _staggerAnim = Tween<double>(begin: 0, end: 1).animate(_stagger);
  }

  @override
  void dispose() {
    _shimmer.dispose();
    _pulse.dispose();
    _dots.dispose();
    _wave.dispose();
    _stagger.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTabBar(),
                    const SizedBox(height: 18),
                    _buildLoadingLabel(),
                    const SizedBox(height: 16),
                    _buildTopStatsRow(),
                    const SizedBox(height: 16),
                    _buildRevenueChartCard(),
                    const SizedBox(height: 14),
                    _buildOrderSummaryRow(),
                    const SizedBox(height: 14),
                    _buildOrderListCard(),
                    const SizedBox(height: 14),
                    _buildCategoryBreakdown(),
                    const SizedBox(height: 14),
                    _buildTopProductsSkeleton(),
                    const SizedBox(height: 14),
                    _buildRecentTransactionsSkeleton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ── HEADER ────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 16, 12),
      decoration: const BoxDecoration(
        color: C.surface,
        border: Border(bottom: BorderSide(color: C.border, width: 1)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Order Revenue',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800,
                      color: Color(0xFF1E1E2E), letterSpacing: -0.4)),
              const SizedBox(height: 3),
              AnimatedBuilder(
                animation: _dotsAnim,
                builder: (_, __) {
                  final n = _dotsAnim.value;
                  return Row(
                    children: [
                      const Text('Fetching data',
                          style: TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
                      const SizedBox(width: 4),
                      ...List.generate(3, (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 4, height: 4,
                        margin: const EdgeInsets.only(right: 3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i < n
                              ? C.accent
                              : C.border,
                        ),
                      )),
                    ],
                  );
                },
              ),
            ],
          ),
          const Spacer(),
          _shimBlock(38, 38, radius: 12),
          const SizedBox(width: 8),
          _shimBlock(38, 38, radius: 12),
        ],
      ),
    );
  }

  // ── TAB BAR ───────────────────────────────────────────────
  Widget _buildTabBar() {
    final tabs = ['Today', 'Weekly', 'Monthly', 'Yearly'];
    return Row(
      children: tabs.asMap().entries.map((e) {
        final active = e.key == 2;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: e.key < tabs.length - 1 ? 8 : 0),
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: BoxDecoration(
              color: active ? C.accent.withOpacity(0.15) : C.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: active ? C.accent.withOpacity(0.4) : C.border),
            ),
            alignment: Alignment.center,
            child: active
                ? ShimmerText(text: tabs[e.key], controller: _shimmer, shimAnim: _shimmerAnim)
                : Text(tabs[e.key],
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
                        color: Color(0xFF4B5263))),
          ),
        );
      }).toList(),
    );
  }

  // ── LOADING LABEL ─────────────────────────────────────────
  Widget _buildLoadingLabel() {
    return AnimatedBuilder(
      animation: _pulseAnim,
      builder: (_, __) => Opacity(
        opacity: _pulseAnim.value,
        child: Row(
          children: [
            Container(
              width: 6, height: 6,
              decoration: const BoxDecoration(shape: BoxShape.circle, color: C.accentB),
            ),
            const SizedBox(width: 8),
            const Text('Loading revenue data...',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: C.accentB,
                    letterSpacing: 0.3)),
          ],
        ),
      ),
    );
  }

  // ── TOP STATS ROW ─────────────────────────────────────────
  Widget _buildTopStatsRow() {
    return Row(
      children: [
        Expanded(child: _statCard(C.accent, Icons.monetization_on_outlined)),
        const SizedBox(width: 10),
        Expanded(child: _statCard(C.accentB, Icons.shopping_bag_outlined)),
        const SizedBox(width: 10),
        Expanded(child: _statCard(C.accentC, Icons.people_outline)),
      ],
    );
  }

  Widget _statCard(Color accent, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: C.border),
        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 28, height: 28,
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 14, color: accent),
              ),
              _WaveDotsLoader(color: accent, controller: _wave, waveAnim: _waveAnim),
            ],
          ),
          const SizedBox(height: 12),
          _shimBlock(50, 10, radius: 6),
          const SizedBox(height: 6),
          _shimBlock(36, 8, radius: 5),
        ],
      ),
    );
  }

  // ── REVENUE CHART CARD ────────────────────────────────────
  Widget _buildRevenueChartCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: C.border),
        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _shimBlock(100, 11, radius: 6),
                    const SizedBox(height: 6),
                    _shimBlock(70, 9, radius: 5),
                  ],
                ),
              ),
              _shimBlock(72, 28, radius: 8),
            ],
          ),
          const SizedBox(height: 20),
          // Chart skeleton with wave animation
          AnimatedBuilder(
            animation: _waveAnim,
            builder: (_, __) => _ChartSkeleton(
              waveValue: _waveAnim.value,
              shimController: _shimmer,
              shimAnim: _shimmerAnim,
            ),
          ),
          const SizedBox(height: 14),
          // X-axis labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (i) => _shimBlock(24, 7, radius: 4)),
          ),
          const SizedBox(height: 14),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 14),
          Row(
            children: [
              _legendItem(C.accent),
              const SizedBox(width: 16),
              _legendItem(C.accentB),
              const SizedBox(width: 16),
              _legendItem(C.accentC),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendItem(Color color) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        _shimBlock(40, 8, radius: 4),
      ],
    );
  }

  // ── ORDER SUMMARY ROW ────────────────────────────────────
  Widget _buildOrderSummaryRow() {
    return Row(
      children: [
        Expanded(child: _summaryCard(C.accentD, 'Pending')),
        const SizedBox(width: 10),
        Expanded(child: _summaryCard(C.accentB, 'Delivered')),
        const SizedBox(width: 10),
        Expanded(child: _summaryCard(C.accentC, 'Cancelled')),
      ],
    );
  }

  Widget _summaryCard(Color color, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
        boxShadow: [BoxShadow(color: color.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 6, height: 6, decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700,
                  color: color, letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 10),
          _shimBlock(44, 14, radius: 7),
          const SizedBox(height: 5),
          _shimBlock(30, 8, radius: 4),
        ],
      ),
    );
  }

  // ── ORDER LIST CARD ───────────────────────────────────────
  Widget _buildOrderListCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: C.border),
        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _shimBlock(110, 11, radius: 6),
              _shimBlock(56, 22, radius: 20),
            ],
          ),
          const SizedBox(height: 16),
          // Column headers
          Row(
            children: [
              _shimBlock(60, 8, radius: 4),
              const Spacer(),
              _shimBlock(40, 8, radius: 4),
              const SizedBox(width: 24),
              _shimBlock(40, 8, radius: 4),
              const SizedBox(width: 16),
              _shimBlock(36, 8, radius: 4),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: C.border, height: 1),
          const SizedBox(height: 4),
          ...List.generate(5, (i) => _orderRowSkeleton(i)),
        ],
      ),
    );
  }

  Widget _orderRowSkeleton(int index) {
    return AnimatedBuilder(
      animation: _staggerAnim,
      builder: (_, __) {
        final delay = index * 0.15;
        final t = (_staggerAnim.value - delay).clamp(0.0, 1.0);
        final shimOffset = (t * 3) - 1;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              // Avatar circle
              _StaggerShimBlock(
                width: 34, height: 34, radius: 10,
                shimOffset: shimOffset,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _StaggerShimBlock(width: double.infinity, height: 9, radius: 5, shimOffset: shimOffset),
                    const SizedBox(height: 5),
                    _StaggerShimBlock(width: 80, height: 8, radius: 4, shimOffset: shimOffset),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _StaggerShimBlock(width: 48, height: 9, radius: 5, shimOffset: shimOffset),
              const SizedBox(width: 16),
              _StaggerShimBlock(width: 44, height: 9, radius: 5, shimOffset: shimOffset),
              const SizedBox(width: 10),
              _StaggerShimBlock(width: 32, height: 22, radius: 6, shimOffset: shimOffset),
            ],
          ),
        );
      },
    );
  }

  // ── CATEGORY BREAKDOWN ────────────────────────────────────
  Widget _buildCategoryBreakdown() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: C.border),
        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _shimBlock(130, 11, radius: 6),
              _shimBlock(60, 9, radius: 5),
            ],
          ),
          const SizedBox(height: 16),
          // Donut placeholder
          Center(
            child: AnimatedBuilder(
              animation: _pulseAnim,
              builder: (_, __) => _DonutSkeleton(
                pulseValue: _pulseAnim.value,
                waveAnim: _waveAnim,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(4, (i) => _categoryRow(i)),
        ],
      ),
    );
  }

  Widget _categoryRow(int i) {
    final colors = [C.accent, C.accentB, C.accentC, C.accentD];
    final pcts   = [0.42, 0.28, 0.18, 0.12];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          Row(
            children: [
              Container(width: 8, height: 8,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: colors[i])),
              const SizedBox(width: 8),
              _shimBlock(80, 9, radius: 5),
              const Spacer(),
              _shimBlock(32, 9, radius: 5),
              const SizedBox(width: 10),
              _shimBlock(36, 9, radius: 5),
            ],
          ),
          const SizedBox(height: 7),
          AnimatedBuilder(
            animation: _shimmer,
            builder: (_, __) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  children: [
                    Container(height: 5, color: C.shimBase),
                    FractionallySizedBox(
                      widthFactor: pcts[i],
                      child: Container(
                        height: 5,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            colors[i].withOpacity(0.5),
                            colors[i],
                            colors[i].withOpacity(0.5),
                          ], stops: [
                            (_shimmerAnim.value - 0.5).clamp(0, 1),
                            _shimmerAnim.value.clamp(0, 1),
                            (_shimmerAnim.value + 0.5).clamp(0, 1),
                          ]),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ── TOP PRODUCTS SKELETON ─────────────────────────────────
  Widget _buildTopProductsSkeleton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: C.border),
        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _shimBlock(120, 11, radius: 6),
              _shimBlock(50, 9, radius: 5),
            ],
          ),
          const SizedBox(height: 16),
          ...List.generate(4, (i) {
            final colors = [C.accent, C.accentB, C.accentC, C.accentD];
            final widths = [0.78, 0.60, 0.45, 0.30];
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                children: [
                  // Rank badge
                  Container(
                    width: 26, height: 26,
                    decoration: BoxDecoration(
                      color: colors[i].withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text('${i + 1}',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800,
                            color: colors[i])),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _shimBlock(90, 9, radius: 5),
                            _shimBlock(44, 9, radius: 5),
                          ],
                        ),
                        const SizedBox(height: 6),
                        AnimatedBuilder(
                          animation: _shimmer,
                          builder: (_, __) => ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Stack(
                              children: [
                                Container(height: 5, color: C.shimBase),
                                FractionallySizedBox(
                                  widthFactor: widths[i],
                                  child: Container(
                                    height: 5,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(colors: [
                                        colors[i].withOpacity(0.4),
                                        colors[i],
                                        colors[i].withOpacity(0.4),
                                      ], stops: [
                                        (_shimmerAnim.value - 0.5).clamp(0, 1),
                                        _shimmerAnim.value.clamp(0, 1),
                                        (_shimmerAnim.value + 0.5).clamp(0, 1),
                                      ]),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ── RECENT TRANSACTIONS SKELETON ──────────────────────────
  Widget _buildRecentTransactionsSkeleton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: C.border),
        boxShadow: [BoxShadow(color: const Color(0xFF4F46E5).withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _shimBlock(150, 11, radius: 6),
              _shimBlock(60, 22, radius: 20),
            ],
          ),
          const SizedBox(height: 16),
          ...List.generate(5, (i) {
            final iconColors = [C.accentB, C.accent, C.accentD, C.accentC, C.accentB];
            final icons = [
              Icons.arrow_upward_rounded,
              Icons.arrow_downward_rounded,
              Icons.swap_horiz_rounded,
              Icons.arrow_upward_rounded,
              Icons.arrow_downward_rounded,
            ];
            final isCredit = i % 2 == 0;
            return AnimatedBuilder(
              animation: _staggerAnim,
              builder: (_, __) {
                final delay = i * 0.12;
                final t = (_staggerAnim.value - delay).clamp(0.0, 1.0);
                final shimOff = (t * 3) - 1;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      // Icon circle
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(
                          color: iconColors[i].withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icons[i], size: 16, color: iconColors[i].withOpacity(0.5)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _StaggerShimBlock(width: double.infinity, height: 9, radius: 5, shimOffset: shimOff),
                            const SizedBox(height: 5),
                            _StaggerShimBlock(width: 70, height: 8, radius: 4, shimOffset: shimOff),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _StaggerShimBlock(width: 52, height: 9, radius: 5, shimOffset: shimOff),
                          const SizedBox(height: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: isCredit
                                  ? C.accentB.withOpacity(0.1)
                                  : C.accentC.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isCredit ? 'Credit' : 'Debit',
                              style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  color: isCredit ? C.accentB : C.accentC),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          }),
          const SizedBox(height: 4),
          // View all button skeleton
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: C.shimBase,
              borderRadius: BorderRadius.circular(10),
            ),
            child: AnimatedBuilder(
              animation: _pulseAnim,
              builder: (_, __) => Center(
                child: Opacity(
                  opacity: _pulseAnim.value,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('View All Transactions',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                              color: C.accent)),
                      const SizedBox(width: 6),
                      const Icon(Icons.arrow_forward_rounded, size: 14, color: C.accent),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── BOTTOM NAV ────────────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      (Icons.grid_view_rounded, 'Dashboard'),
      (Icons.receipt_long_outlined, 'Orders'),
      (Icons.bar_chart_rounded, 'Revenue'),
      (Icons.settings_outlined, 'Settings'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: C.surface,
        border: Border(top: BorderSide(color: C.border)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items.asMap().entries.map((e) {
              final isActive = e.key == _navIndex;
              return GestureDetector(
                onTap: () => setState(() => _navIndex = e.key),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40, height: 32,
                      decoration: BoxDecoration(
                        color: isActive ? C.accent.withOpacity(0.15) : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(e.value.$1, size: 20,
                          color: isActive ? C.accent : const Color(0xFFB0B4CC)),
                    ),
                    const SizedBox(height: 3),
                    Text(e.value.$2,
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
                            color: isActive ? C.accent : const Color(0xFFB0B4CC))),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  // ── SHIMMER BLOCK HELPER ─────────────────────────────────
  Widget _shimBlock(double w, double h, {double radius = 6}) {
    return AnimatedBuilder(
      animation: _shimmerAnim,
      builder: (_, __) {
        return Container(
          width: w == double.infinity ? null : w,
          height: h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: const [C.shimBase, C.shimHigh, C.shimBase],
              stops: [
                (_shimmerAnim.value - 0.5).clamp(0.0, 1.0),
                _shimmerAnim.value.clamp(0.0, 1.0),
                (_shimmerAnim.value + 0.5).clamp(0.0, 1.0),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── SHIMMER TEXT ──────────────────────────────────────────
class ShimmerText extends StatelessWidget {
  final String text;
  final AnimationController controller;
  final Animation<double> shimAnim;

  const ShimmerText({super.key, required this.text, required this.controller, required this.shimAnim});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: shimAnim,
      builder: (_, __) => ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          colors: [C.accent, const Color(0xFF1E1E2E), C.accentB],
          stops: [
            (shimAnim.value - 0.5).clamp(0.0, 1.0),
            shimAnim.value.clamp(0.0, 1.0),
            (shimAnim.value + 0.5).clamp(0.0, 1.0),
          ],
        ).createShader(bounds),
        child: Text(text,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black)),
      ),
    );
  }
}

// ── WAVE DOTS LOADER ──────────────────────────────────────
class _WaveDotsLoader extends StatelessWidget {
  final Color color;
  final AnimationController controller;
  final Animation<double> waveAnim;

  const _WaveDotsLoader({required this.color, required this.controller, required this.waveAnim});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: waveAnim,
      builder: (_, __) => Row(
        children: List.generate(3, (i) {
          final offset = math.sin(waveAnim.value + i * 1.2);
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 1.5),
            width: 4,
            height: 4 + (offset + 1) * 2.5,
            decoration: BoxDecoration(
              color: color.withOpacity(0.5 + (offset + 1) * 0.25),
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }
}

// ── STAGGER SHIM BLOCK ────────────────────────────────────
class _StaggerShimBlock extends StatelessWidget {
  final double width, height, radius, shimOffset;
  const _StaggerShimBlock({required this.width, required this.height, required this.radius, required this.shimOffset});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width == double.infinity ? null : width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          colors: const [C.shimBase, C.shimHigh, C.shimBase],
          stops: [
            (shimOffset - 0.5).clamp(0.0, 1.0),
            shimOffset.clamp(0.0, 1.0),
            (shimOffset + 0.5).clamp(0.0, 1.0),
          ],
        ),
      ),
    );
  }
}

// ── CHART SKELETON ────────────────────────────────────────
class _ChartSkeleton extends StatelessWidget {
  final double waveValue;
  final AnimationController shimController;
  final Animation<double> shimAnim;

  const _ChartSkeleton({required this.waveValue, required this.shimController, required this.shimAnim});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: CustomPaint(painter: _ChartSkeletonPainter(waveValue: waveValue, shimValue: shimAnim.value)),
    );
  }
}

class _ChartSkeletonPainter extends CustomPainter {
  final double waveValue;
  final double shimValue;

  _ChartSkeletonPainter({required this.waveValue, required this.shimValue});

  @override
  void paint(Canvas canvas, Size size) {
    // Grid lines
    final gridPaint = Paint()..color = C.border..strokeWidth = 0.8;
    for (int i = 0; i <= 3; i++) {
      final y = size.height * i / 3;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Animated bar skeletons
    const bars = 8;
    final barW = (size.width - (bars - 1) * 6) / bars;
    final barColors = [C.accent, C.accentB, C.accentC];

    for (int i = 0; i < bars; i++) {
      final x = i * (barW + 6);
      final baseH = 40.0 + 50.0 * math.sin(i * 0.8 + waveValue * 0.5);
      final shimOffset = shimValue * size.width;

      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(x, size.height - baseH, barW, baseH),
        const Radius.circular(6),
      );

      final color = barColors[i % 3];
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.centerLeft, end: Alignment.centerRight,
          colors: [C.shimBase, color.withOpacity(0.25), C.shimBase],
          stops: [
            ((shimOffset - 40) / size.width).clamp(0.0, 1.0),
            (shimOffset / size.width).clamp(0.0, 1.0),
            ((shimOffset + 40) / size.width).clamp(0.0, 1.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

      canvas.drawRRect(rect, paint);
    }

    // Overlay wave line
    final linePaint = Paint()
      ..color = C.accent.withOpacity(0.3)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();
    for (double x = 0; x <= size.width; x += 2) {
      final y = size.height * 0.45 +
          math.sin(x * 0.04 + waveValue) * 18 +
          math.sin(x * 0.02 + waveValue * 0.7) * 10;
      x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(_ChartSkeletonPainter old) =>
      old.waveValue != waveValue || old.shimValue != shimValue;
}

// ── DONUT SKELETON ────────────────────────────────────────
class _DonutSkeleton extends StatelessWidget {
  final double pulseValue;
  final Animation<double> waveAnim;

  const _DonutSkeleton({required this.pulseValue, required this.waveAnim});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: waveAnim,
      builder: (_, __) => SizedBox(
        width: 130, height: 130,
        child: CustomPaint(
          painter: _DonutPainter(pulse: pulseValue, wave: waveAnim.value),
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final double pulse, wave;
  _DonutPainter({required this.pulse, required this.wave});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2, cy = size.height / 2;
    final outerR = size.width * 0.48, innerR = size.width * 0.3;

    final segments = [
      (C.accent,  0.42),
      (C.accentB, 0.28),
      (C.accentC, 0.18),
      (C.accentD, 0.12),
    ];

    double startAngle = -math.pi / 2;
    for (final seg in segments) {
      final sweep = 2 * math.pi * seg.$2;
      final shimPulse = (math.sin(wave + startAngle) + 1) / 2;

      final paint = Paint()
        ..color = seg.$1.withOpacity(0.35 + shimPulse * 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = outerR - innerR
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: (outerR + innerR) / 2),
        startAngle + 0.05, sweep - 0.1, false, paint,
      );
      startAngle += sweep;
    }

    // Center pulse circle
    canvas.drawCircle(
      Offset(cx, cy), innerR - 4,
      Paint()..color = C.shimBase,
    );
    canvas.drawCircle(
      Offset(cx, cy), 12 * pulse,
      Paint()..color = C.accent.withOpacity(0.15 * pulse),
    );
  }

  @override
  bool shouldRepaint(_DonutPainter old) => old.pulse != pulse || old.wave != wave;
}