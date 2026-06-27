part of '../mo_transaction_editor.dart';

class _CurrencyPickerText extends StatelessWidget {
  final TextEditingController controller;
  final List<String> currencyCodes;
  final String editCurrencyTooltip;

  const _CurrencyPickerText({
    required this.controller,
    required this.currencyCodes,
    required this.editCurrencyTooltip,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final codes = currencyCodes
        .map((code) => code.trim().toUpperCase())
        .where((code) => code.isNotEmpty)
        .toList(growable: false);

    if (codes.length > 1) {
      return PopupMenuButton<String>(
        tooltip: editCurrencyTooltip,
        onSelected: (value) => controller.text = value,
        itemBuilder: (context) => [
          for (final code in codes)
            PopupMenuItem<String>(value: code, child: Text(code)),
        ],
        child: _CurrencyText(value: controller.text, theme: theme),
      );
    }

    return SizedBox(
      width: 68,
      child: _InlineTextField(
        controller: controller,
        hintText: 'CUR',
        textAlign: TextAlign.right,
        textCapitalization: TextCapitalization.characters,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp('[A-Za-z]')),
          LengthLimitingTextInputFormatter(6),
        ],
        style: TextStyle(
          color: theme.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _CurrencyText extends StatelessWidget {
  final String value;
  final MoThemeColors theme;

  const _CurrencyText({required this.value, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: theme.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 3),
        Icon(Icons.edit_rounded, color: theme.textSecondary, size: 10),
      ],
    );
  }
}

class _InlineTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextStyle style;
  final TextAlign textAlign;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;

  const _InlineTextField({
    required this.controller,
    required this.hintText,
    required this.style,
    this.textAlign = TextAlign.left,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      textAlign: textAlign,
      textCapitalization: textCapitalization,
      inputFormatters: inputFormatters,
      minLines: 1,
      maxLines: 1,
      cursorColor: theme.green,
      style: style,
      decoration: InputDecoration(
        isDense: true,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        contentPadding: EdgeInsets.zero,
        hintText: hintText,
        hintStyle: style.copyWith(
          color: theme.textSecondary.withValues(alpha: 0.54),
        ),
      ),
    );
  }
}

Color _accentForKind(MoThemeColors theme, String kind) {
  return kind == 'income' ? theme.income : theme.expense;
}

Color _accentBackgroundForKind(MoThemeColors theme, String kind) {
  return kind == 'income' ? theme.incomeBackground : theme.expenseBackground;
}

IconData _iconFor(String iconKey, List<MoTransactionIconOption> options) {
  for (final option in options) {
    if (option.iconKey == iconKey) {
      return option.icon;
    }
  }

  switch (iconKey) {
    case 'food':
      return Icons.restaurant_menu_rounded;
    case 'drink':
      return Icons.local_drink_rounded;
    case 'cafe':
      return Icons.local_cafe_rounded;
    case 'dessert':
      return Icons.icecream_rounded;
    case 'daily_goods':
      return Icons.shopping_basket_rounded;
    case 'transport':
      return Icons.directions_car_filled_rounded;
    case 'fuel':
      return Icons.local_gas_station_rounded;
    case 'taxi':
      return Icons.local_taxi_rounded;
    case 'travel':
      return Icons.flight_takeoff_rounded;
    case 'hotel':
      return Icons.hotel_rounded;
    case 'income':
      return Icons.payments_rounded;
    case 'health':
      return Icons.local_hospital_rounded;
    case 'medicine':
      return Icons.medication_rounded;
    case 'insurance':
      return Icons.health_and_safety_rounded;
    case 'shopping':
      return Icons.shopping_bag_rounded;
    case 'clothing':
      return Icons.checkroom_rounded;
    case 'beauty':
      return Icons.spa_rounded;
    case 'home':
      return Icons.home_rounded;
    case 'rent_home':
      return Icons.apartment_rounded;
    case 'home_repair':
      return Icons.handyman_rounded;
    case 'car_repair':
      return Icons.car_repair_rounded;
    case 'bill':
      return Icons.receipt_rounded;
    case 'water':
      return Icons.water_drop_rounded;
    case 'electricity':
      return Icons.bolt_rounded;
    case 'internet':
      return Icons.wifi_rounded;
    case 'phone':
      return Icons.phone_iphone_rounded;
    case 'education':
      return Icons.school_rounded;
    case 'entertainment':
      return Icons.movie_rounded;
    case 'sports':
      return Icons.fitness_center_rounded;
    case 'parking':
      return Icons.local_parking_rounded;
    case 'toll':
      return Icons.alt_route_rounded;
    case 'delivery':
      return Icons.local_shipping_rounded;
    case 'membership':
      return Icons.card_membership_rounded;
    case 'software':
      return Icons.apps_rounded;
    case 'gift':
      return Icons.card_giftcard_rounded;
    case 'donation':
      return Icons.volunteer_activism_rounded;
    case 'family_support':
      return Icons.family_restroom_rounded;
    case 'childcare':
      return Icons.child_care_rounded;
    case 'eldercare':
      return Icons.elderly_rounded;
    case 'laundry':
      return Icons.local_laundry_service_rounded;
    case 'cleaning':
      return Icons.cleaning_services_rounded;
    case 'furniture':
      return Icons.chair_rounded;
    case 'electronics':
      return Icons.devices_rounded;
    case 'bank_transfer':
      return Icons.account_balance_rounded;
    case 'tax_fee':
      return Icons.request_quote_rounded;
    case 'investment_purchase':
      return Icons.trending_up_rounded;
    case 'games':
      return Icons.sports_esports_rounded;
    case 'books':
      return Icons.menu_book_rounded;
    case 'work_equipment':
      return Icons.work_rounded;
    case 'salary':
      return Icons.work_rounded;
    case 'transfer_in':
      return Icons.call_received_rounded;
    case 'side_income':
      return Icons.add_business_rounded;
    case 'wage':
      return Icons.badge_rounded;
    case 'bonus':
      return Icons.celebration_rounded;
    case 'commission':
      return Icons.percent_rounded;
    case 'sales':
      return Icons.storefront_rounded;
    case 'freelance':
      return Icons.laptop_mac_rounded;
    case 'refund':
      return Icons.replay_rounded;
    case 'interest':
      return Icons.savings_rounded;
    case 'dividend':
      return Icons.pie_chart_rounded;
    case 'rental_income':
      return Icons.real_estate_agent_rounded;
    case 'gift_received':
      return Icons.card_giftcard_rounded;
    case 'support_received':
      return Icons.handshake_rounded;
    case 'investment_profit':
      return Icons.show_chart_rounded;
    case 'other':
      return Icons.more_horiz_rounded;
    default:
      return Icons.receipt_long_rounded;
  }
}

String _formatTime(DateTime value) {
  final local = value.toLocal();

  return '${local.hour.toString().padLeft(2, '0')}:'
      '${local.minute.toString().padLeft(2, '0')}';
}

TimeOfDay? _parseTime(String value) {
  final parts = value.trim().split(':');
  if (parts.length != 2) {
    return null;
  }

  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  if (hour == null || minute == null) {
    return null;
  }
  if (hour < 0 || hour > 23 || minute < 0 || minute > 59) {
    return null;
  }

  return TimeOfDay(hour: hour, minute: minute);
}

String _defaultAmountFormatter(double value) => value.toStringAsFixed(2);

double? _defaultAmountParser(String value) {
  return double.tryParse(value.trim().replaceAll(',', ''));
}

String _cleanText(String value) {
  return value.trim().replaceAll(RegExp(r'\s+'), ' ');
}
