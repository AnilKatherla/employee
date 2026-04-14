import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Subscription & Billing',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         fontFamily: 'SF Pro Display',
//         scaffoldBackgroundColor: const Color(0xFFF0F2F8),
//         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B4FE8)),
//         useMaterial3: true,
//       ),
//       home: const SubscriptionBillingScreen(),
//     );
//   }
// }

// ─── Data Models ────────────────────────────────────────────────────────────

class PlanFeature {
  final String label;
  const PlanFeature(this.label);
}

class SubscriptionPlan {
  final String name;
  final double price;
  final String priceUnit;
  final List<PlanFeature> features;
  final IconData icon;
  final bool isCurrent;

  const SubscriptionPlan({
    required this.name,
    required this.price,
    required this.priceUnit,
    required this.features,
    required this.icon,
    this.isCurrent = false,
  });
}

// ─── Mock Data ───────────────────────────────────────────────────────────────

const activePlan = (
  name: 'Enterprise',
  price: 499.00,
  trialEnds: 'April 4, 2026',
  employees: '0 / 1000',
  started: 'March 28, 2026',
  company: 'ReatchAll',
  features: [
    'Unlimited Employees',
    'White-labeling',
    'API Access',
    'Dedicated Manager',
    'Custom Integration',
  ],
);

const paymentMethod = (
  type: 'VISA',
  last4: '4242',
);

final List<SubscriptionPlan> plans = [
  const SubscriptionPlan(
    name: 'Basic',
    price: 49,
    priceUnit: '/mo',
    icon: Icons.flash_on_rounded,
    features: [
      PlanFeature('Up to 10 Employees'),
      PlanFeature('Basic GPS Tracking'),
      PlanFeature('Daily Reports'),
      PlanFeature('Email Support'),
    ],
  ),
  const SubscriptionPlan(
    name: 'Premium',
    price: 149,
    priceUnit: '/mo',
    icon: Icons.shield_outlined,
    features: [
      PlanFeature('Up to 50 Employees'),
      PlanFeature('Real-time Tracking'),
      PlanFeature('Advanced Analytics'),
      PlanFeature('Priority Support'),
      PlanFeature('Geo-fencing'),
    ],
  ),
  const SubscriptionPlan(
    name: 'Enterprise',
    price: 499,
    priceUnit: '/mo',
    icon: Icons.workspace_premium_rounded,
    isCurrent: true,
    features: [
      PlanFeature('Unlimited Employees'),
      PlanFeature('White-labeling'),
      PlanFeature('API Access'),
      PlanFeature('Dedicated Manager'),
      PlanFeature('Custom Integration'),
    ],
  ),
];

// ─── Colors & Gradients ──────────────────────────────────────────────────────

const kPrimary = Color(0xFF5B4FE8);
const kPrimaryLight = Color(0xFF7B72F0);
const kPrimaryDark = Color(0xFF4038C8);
const kAccent = Color(0xFFFFB347);
const kSurface = Color(0xFFFFFFFF);
const kBackground = Color(0xFFF0F2F8);
const kTextDark = Color(0xFF1A1A2E);
const kTextMuted = Color(0xFF8888AA);
const kSuccess = Color(0xFF4CAF50);
const kBorderLight = Color(0xFFE8E8F5);

// ─── Main Screen ─────────────────────────────────────────────────────────────

class SubscriptionBillingScreen extends StatelessWidget {
  const SubscriptionBillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _buildActivePlanCard(),
                    const SizedBox(height: 20),
                    _buildPaymentMethodCard(),
                    const SizedBox(height: 24),
                    _buildSectionLabel('Available Plans'),
                    const SizedBox(height: 12),
                    ...plans.map((plan) => _buildPlanCard(plan)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: kBackground,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: kSurface,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: kPrimary.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  size: 16, color: kTextDark),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Subscription & Billing',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: kTextDark,
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  'Manage your plan, billing info, and resource limits.',
                  style: TextStyle(
                    fontSize: 11,
                    color: kTextMuted,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: kPrimary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.notifications_none_rounded,
                size: 18, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // ── Active Plan Card ────────────────────────────────────────────────────────

  Widget _buildActivePlanCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5B4FE8), Color(0xFF3D35C8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: kPrimary.withOpacity(0.38),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles
          Positioned(
            top: -30,
            right: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -40,
            right: 40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.04),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Badges Row
                Row(
                  children: [
                    _badge('ACTIVE PLAN', Colors.white.withOpacity(0.22),
                        Colors.white),
                    const Spacer(),
                    _badge('TRIAL', kAccent.withOpacity(0.25), kAccent),
                  ],
                ),
                const SizedBox(height: 16),
                // Plan name & price
                const Text(
                  'Enterprise',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -1,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '\$499.00 / Month',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),
                Divider(color: Colors.white.withOpacity(0.18), height: 1),
                const SizedBox(height: 16),
                // Billing Info Rows
                _infoBillingRow('Next Billing', '—'),
                const SizedBox(height: 10),
                _infoBillingRow('Trial Ends', activePlan.trialEnds,
                    valueColor: kAccent),
                const SizedBox(height: 10),
                _infoBillingRow('Employees', activePlan.employees,
                    valueColor: Colors.white),
                const SizedBox(height: 6),
                // Progress bar for employees
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 0.0,
                    backgroundColor: Colors.white.withOpacity(0.18),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                    minHeight: 4,
                  ),
                ),
                const SizedBox(height: 20),
                Divider(color: Colors.white.withOpacity(0.18), height: 1),
                const SizedBox(height: 16),
                // Included features label
                Text(
                  'INCLUDED FEATURES',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white.withOpacity(0.55),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                ...activePlan.features.map(
                  (f) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check_rounded,
                              size: 11, color: Colors.white),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          f,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Divider(color: Colors.white.withOpacity(0.18), height: 1),
                const SizedBox(height: 12),
                // Started / Company
                Row(
                  children: [
                    Text(
                      'Started: ${activePlan.started}',
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.6),
                          fontWeight: FontWeight.w400),
                    ),
                    const Spacer(),
                    Text(
                      'Company: ${activePlan.company}',
                      style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.6),
                          fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoBillingRow(String label, String value,
      {Color valueColor = Colors.white70}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 13,
                color: Colors.white.withOpacity(0.65),
                fontWeight: FontWeight.w400)),
        Text(value,
            style: TextStyle(
                fontSize: 13,
                color: valueColor,
                fontWeight: FontWeight.w700)),
      ],
    );
  }

  Widget _badge(String text, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  // ── Payment Method Card ─────────────────────────────────────────────────────

  Widget _buildPaymentMethodCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.credit_card_rounded,
                  size: 18, color: kTextMuted),
              const SizedBox(width: 8),
              const Text(
                'Payment Method',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: kTextDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              // Visa chip
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: kPrimary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'VISA',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '•••• •••• •••• ${paymentMethod.last4}',
                style: const TextStyle(
                  fontSize: 14,
                  color: kTextDark,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Edit',
                  style: TextStyle(
                    fontSize: 13,
                    color: kPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Section Label ───────────────────────────────────────────────────────────

  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w800,
        color: kTextDark,
        letterSpacing: -0.3,
      ),
    );
  }

  // ── Plan Cards ──────────────────────────────────────────────────────────────

  Widget _buildPlanCard(SubscriptionPlan plan) {
    final isCurrent = plan.isCurrent;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(20),
        border: isCurrent
            ? Border.all(color: kPrimary, width: 2)
            : Border.all(color: kBorderLight, width: 1),
        boxShadow: [
          BoxShadow(
            color: isCurrent
                ? kPrimary.withOpacity(0.12)
                : Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plan header
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? kPrimary
                        : const Color(0xFFF3F3FA),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    plan.icon,
                    color: isCurrent ? Colors.white : kPrimary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: kTextDark,
                          letterSpacing: -0.3,
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '\$${plan.price.toInt()}',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: kPrimary,
                              letterSpacing: -0.5,
                            ),
                          ),
                          Text(
                            plan.priceUnit,
                            style: const TextStyle(
                              fontSize: 12,
                              color: kTextMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isCurrent)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: kPrimary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'CURRENT',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Divider(color: kBorderLight, height: 1),
            const SizedBox(height: 14),
            // Features
            ...plan.features.map(
              (f) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: kSuccess.withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check_rounded,
                          size: 11, color: kSuccess),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      f.label,
                      style: const TextStyle(
                        fontSize: 13,
                        color: kTextDark,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // CTA Button
            SizedBox(
              width: double.infinity,
              child: isCurrent
                  ? Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3FA),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          'Current Plan',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: kTextMuted,
                          ),
                        ),
                      ),
                    )
                  : ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'Switch to ${plan.name}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}