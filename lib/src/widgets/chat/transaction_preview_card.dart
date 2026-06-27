part of '../mo_chat.dart';

class MoTransactionPreviewCard extends StatelessWidget {
  final MoTransactionPreviewItem preview;
  final VoidCallback? onTap;

  const MoTransactionPreviewCard({
    super.key,
    required this.preview,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final tone = _toneFor(theme, preview);

    final card = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.card,
        borderRadius: BorderRadius.circular(18),
        border: theme.subtleBorder,
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: tone.background,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  preview.icon ?? _iconFor(preview.iconKey),
                  color: tone.foreground,
                  size: 21,
                ),
              ),
              if (onTap != null)
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: Container(
                    width: 17,
                    height: 17,
                    decoration: BoxDecoration(
                      color: theme.card,
                      shape: BoxShape.circle,
                      border: theme.subtleBorder,
                    ),
                    child: Icon(
                      Icons.edit_rounded,
                      color: tone.foreground,
                      size: 10,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  preview.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: tone.background,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          preview.category,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: tone.foreground,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        preview.timeLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.textSecondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                preview.amountLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: tone.foreground,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                preview.currency,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (onTap == null) {
      return card;
    }

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: card,
      ),
    );
  }

  ({Color foreground, Color background}) _toneFor(
    MoThemeColors theme,
    MoTransactionPreviewItem preview,
  ) {
    final amountLabel = preview.amountLabel.trimLeft();
    final isIncome = amountLabel.startsWith('+') || preview.iconKey == 'income';
    if (isIncome) {
      return (foreground: theme.income, background: theme.incomeBackground);
    }

    return (foreground: theme.expense, background: theme.expenseBackground);
  }

  IconData _iconFor(String iconKey) {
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
      case 'gift_received':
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
      case 'interest_fine':
        return Icons.warning_rounded;
      case 'investment_purchase':
        return Icons.trending_up_rounded;
      case 'games':
        return Icons.sports_esports_rounded;
      case 'books':
        return Icons.menu_book_rounded;
      case 'work_equipment':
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
}
