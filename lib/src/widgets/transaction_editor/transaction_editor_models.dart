part of '../mo_transaction_editor.dart';

enum MoTransactionEditAction { save, delete }

class MoTransactionEditResult {
  final MoTransactionEditAction action;
  final MoEditableTransactionValue? value;

  const MoTransactionEditResult._({required this.action, this.value});

  const MoTransactionEditResult.delete()
    : this._(action: MoTransactionEditAction.delete);

  const MoTransactionEditResult.save(MoEditableTransactionValue value)
    : this._(action: MoTransactionEditAction.save, value: value);
}

class MoEditableTransactionValue {
  final String iconKey;
  final String title;
  final String note;
  final String category;
  final double amount;
  final String currency;
  final DateTime occurredAt;
  final String kind;

  const MoEditableTransactionValue({
    required this.iconKey,
    required this.title,
    required this.note,
    required this.category,
    required this.amount,
    required this.currency,
    required this.occurredAt,
    required this.kind,
  });

  MoEditableTransactionValue copyWith({
    String? iconKey,
    String? title,
    String? note,
    String? category,
    double? amount,
    String? currency,
    DateTime? occurredAt,
    String? kind,
  }) {
    return MoEditableTransactionValue(
      iconKey: iconKey ?? this.iconKey,
      title: title ?? this.title,
      note: note ?? this.note,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      occurredAt: occurredAt ?? this.occurredAt,
      kind: kind ?? this.kind,
    );
  }
}

class MoTransactionIconOption {
  final String iconKey;
  final String label;
  final IconData icon;
  final String? groupKey;
  final String? groupLabel;
  final IconData? groupIcon;

  const MoTransactionIconOption({
    required this.iconKey,
    required this.label,
    required this.icon,
    this.groupKey,
    this.groupLabel,
    this.groupIcon,
  });
}

const moTransactionIconOptions = [
  MoTransactionIconOption(
    iconKey: 'transaction',
    label: 'Transaction',
    icon: Icons.receipt_long_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'food',
    label: 'Food',
    icon: Icons.restaurant_menu_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'drink',
    label: 'Drinks',
    icon: Icons.local_drink_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'cafe',
    label: 'Cafe',
    icon: Icons.local_cafe_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'daily_goods',
    label: 'Daily goods',
    icon: Icons.shopping_basket_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'transport',
    label: 'Transport',
    icon: Icons.directions_car_filled_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'fuel',
    label: 'Fuel',
    icon: Icons.local_gas_station_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'taxi',
    label: 'Taxi / ride',
    icon: Icons.local_taxi_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'travel',
    label: 'Travel',
    icon: Icons.flight_takeoff_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'hotel',
    label: 'Hotel',
    icon: Icons.hotel_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'health',
    label: 'Health',
    icon: Icons.local_hospital_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'medicine',
    label: 'Medicine',
    icon: Icons.medication_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'insurance',
    label: 'Insurance',
    icon: Icons.health_and_safety_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'shopping',
    label: 'Shopping',
    icon: Icons.shopping_bag_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'clothing',
    label: 'Clothing',
    icon: Icons.checkroom_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'beauty',
    label: 'Beauty',
    icon: Icons.spa_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'home',
    label: 'Home',
    icon: Icons.home_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'rent_home',
    label: 'Rent',
    icon: Icons.apartment_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'home_repair',
    label: 'Home repair',
    icon: Icons.handyman_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'bill',
    label: 'Bill',
    icon: Icons.receipt_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'water',
    label: 'Water',
    icon: Icons.water_drop_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'electricity',
    label: 'Electricity',
    icon: Icons.bolt_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'internet',
    label: 'Internet',
    icon: Icons.wifi_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'phone',
    label: 'Phone',
    icon: Icons.phone_iphone_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'education',
    label: 'Education',
    icon: Icons.school_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'entertainment',
    label: 'Entertainment',
    icon: Icons.movie_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'sports',
    label: 'Sports',
    icon: Icons.fitness_center_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'gift',
    label: 'Gift',
    icon: Icons.card_giftcard_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'donation',
    label: 'Donation',
    icon: Icons.volunteer_activism_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'family_support',
    label: 'Family support',
    icon: Icons.family_restroom_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'childcare',
    label: 'Childcare',
    icon: Icons.child_care_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'bank_transfer',
    label: 'Bank / transfer',
    icon: Icons.account_balance_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'tax_fee',
    label: 'Tax / fee',
    icon: Icons.request_quote_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'investment_purchase',
    label: 'Investment / assets',
    icon: Icons.trending_up_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'income',
    label: 'Income',
    icon: Icons.payments_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'salary',
    label: 'Salary',
    icon: Icons.work_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'transfer_in',
    label: 'Transfer in',
    icon: Icons.call_received_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'side_income',
    label: 'Side income',
    icon: Icons.add_business_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'wage',
    label: 'Wage',
    icon: Icons.badge_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'bonus',
    label: 'Bonus',
    icon: Icons.celebration_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'commission',
    label: 'Commission',
    icon: Icons.percent_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'sales',
    label: 'Sales',
    icon: Icons.storefront_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'freelance',
    label: 'Freelance',
    icon: Icons.laptop_mac_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'refund',
    label: 'Refund',
    icon: Icons.replay_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'interest',
    label: 'Interest',
    icon: Icons.savings_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'dividend',
    label: 'Dividend',
    icon: Icons.pie_chart_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'rental_income',
    label: 'Rent',
    icon: Icons.real_estate_agent_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'support_received',
    label: 'Support',
    icon: Icons.handshake_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'investment_profit',
    label: 'Investment profit',
    icon: Icons.show_chart_rounded,
  ),
  MoTransactionIconOption(
    iconKey: 'other',
    label: 'Other',
    icon: Icons.more_horiz_rounded,
  ),
];
