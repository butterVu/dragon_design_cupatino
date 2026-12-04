import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';

/// Gallery section for badge, segmented tabs, info rows, divider, bottom sheet
/// and bottom navigation.
class NewComponentsSection extends StatefulWidget {
  const NewComponentsSection({super.key});

  @override
  State<NewComponentsSection> createState() => _NewComponentsSectionState();
}

class _NewComponentsSectionState extends State<NewComponentsSection> {
  int _tab = 0;
  int _nav = 0;
  int _picked = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DragonSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DragonText('Thành phần mới', style: DragonTextStyles.title),
          const SizedBox(height: DragonSpacing.md),
          const Wrap(
            spacing: DragonSpacing.sm,
            runSpacing: DragonSpacing.sm,
            children: [
              DragonBadge(label: 'Trung tính'),
              DragonBadge(label: 'Đang giao', tone: DragonBadgeTone.info),
              DragonBadge(
                label: 'Đã giao',
                tone: DragonBadgeTone.success,
                icon: CupertinoIcons.check_mark_circled,
              ),
              DragonBadge(label: 'Chờ 6 phút', tone: DragonBadgeTone.warning),
              DragonBadge(label: 'Đã huỷ', tone: DragonBadgeTone.error),
            ],
          ),
          const SizedBox(height: DragonSpacing.md),
          DragonSegmentedTabs(
            tabs: const [
              DragonSegmentedTab(label: 'Đơn mới', badgeCount: 7),
              DragonSegmentedTab(label: 'Đã xử lý'),
            ],
            selectedIndex: _tab,
            onChanged: (value) => setState(() => _tab = value),
          ),
          const SizedBox(height: DragonSpacing.md),
          const DragonCard(
            child: Column(
              children: [
                DragonInfoRow(label: 'Tạm tính', value: '105.000 ₫'),
                DragonInfoRow(label: 'Phí giao', value: '15.000 ₫'),
                DragonDivider(),
                DragonInfoRow(
                  label: 'Tổng',
                  value: '120.000 ₫',
                  emphasize: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: DragonSpacing.md),
          const DragonBanner(
            tone: DragonBannerTone.warning,
            title: 'Tên chủ tài khoản khác tên tài xế',
            message: 'Hãy kiểm tra kỹ trước khi chuyển khoản.',
          ),
          const SizedBox(height: DragonSpacing.md),
          for (final (i, amount) in ['150.000 ₫', '200.000 ₫'].indexed) ...[
            DragonSelectableCard(
              selected: _picked == i,
              onTap: () => setState(() => _picked = i),
              child: DragonText('Giao dịch $amount'),
            ),
            const SizedBox(height: DragonSpacing.sm),
          ],
          DragonSecondaryButton(
            label: 'Mở bottom sheet',
            onPressed: () => DragonBottomSheet.show<void>(
              context,
              title: 'Lý do từ chối',
              builder: (sheetContext) => Column(
                children: [
                  const DragonTextField(
                    placeholder: 'Nhập lý do (5-200 ký tự)',
                    maxLines: 3,
                    minLines: 3,
                    maxLength: 200,
                  ),
                  const SizedBox(height: DragonSpacing.md),
                  DragonPrimaryButton(
                    label: 'Gửi',
                    onPressed: () => Navigator.of(sheetContext).pop(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: DragonSpacing.md),
          ClipRRect(
            borderRadius: DragonRadius.borderMd,
            child: DragonBottomNavBar(
              currentIndex: _nav,
              onTap: (value) => setState(() => _nav = value),
              items: const [
                DragonBottomNavItem(
                  icon: CupertinoIcons.list_bullet,
                  label: 'Đơn hàng',
                  badgeCount: 3,
                ),
                DragonBottomNavItem(
                  icon: CupertinoIcons.person,
                  activeIcon: CupertinoIcons.person_fill,
                  label: 'Hồ sơ',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
