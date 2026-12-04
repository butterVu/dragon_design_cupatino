import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';

import 'new_components.dart';

void main() {
  runApp(const GalleryApp());
}

enum _ThemeChoice { system, light, dark }

/// Gallery of every Dragon component with light/dark and large-text toggles.
class GalleryApp extends StatefulWidget {
  const GalleryApp({super.key});

  @override
  State<GalleryApp> createState() => _GalleryAppState();
}

class _GalleryAppState extends State<GalleryApp> {
  _ThemeChoice _theme = _ThemeChoice.system;
  double _textScale = 1;

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Dragon Design',
      debugShowCheckedModeBanner: false,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(_textScale)),
        child: DragonTheme(
          data: DragonTokens.light,
          darkData: DragonTokens.dark,
          brightness: switch (_theme) {
            _ThemeChoice.system => null,
            _ThemeChoice.light => Brightness.light,
            _ThemeChoice.dark => Brightness.dark,
          },
          child: child ?? const SizedBox(),
        ),
      ),
      home: _GalleryPage(
        theme: _theme,
        textScale: _textScale,
        onThemeChanged: (value) => setState(() => _theme = value),
        onTextScaleChanged: (value) => setState(() => _textScale = value),
      ),
    );
  }
}

class _GalleryPage extends StatelessWidget {
  const _GalleryPage({
    required this.theme,
    required this.textScale,
    required this.onThemeChanged,
    required this.onTextScaleChanged,
  });

  final _ThemeChoice theme;
  final double textScale;
  final ValueChanged<_ThemeChoice> onThemeChanged;
  final ValueChanged<double> onTextScaleChanged;

  @override
  Widget build(BuildContext context) {
    return DragonScaffold(
      appBar: DragonAppBar(
        title: 'Dragon Design',
        trailing: DragonIconButton(
          icon: CupertinoIcons.info,
          semanticLabel: 'Giới thiệu',
          onPressed: () => DragonDialog.alert(
            context,
            title: 'dragon_cupertino_design',
            message: 'Bộ widget và theme dùng chung.',
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(DragonSpacing.md),
        children: [
          _Section(
            title: 'Hiển thị',
            children: [
              CupertinoSlidingSegmentedControl<_ThemeChoice>(
                groupValue: theme,
                onValueChanged: (v) => v == null ? null : onThemeChanged(v),
                children: const {
                  _ThemeChoice.system: Text('Hệ thống'),
                  _ThemeChoice.light: Text('Sáng'),
                  _ThemeChoice.dark: Text('Tối'),
                },
              ),
              CupertinoSlidingSegmentedControl<double>(
                groupValue: textScale,
                onValueChanged: (v) => v == null ? null : onTextScaleChanged(v),
                children: {
                  1.0: const Text('Chữ 1x'),
                  1.5: const Text('1.5x'),
                  2.0: const Text('2x'),
                },
              ),
            ],
          ),
          const _TypographySection(),
          const _ButtonsSection(),
          const _InputsSection(),
          const _LayoutSection(),
          const _FeedbackSection(),
          const NewComponentsSection(),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DragonSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DragonText(title, style: DragonTextStyles.title),
          const SizedBox(height: DragonSpacing.md),
          for (final child in children) ...[
            child,
            const SizedBox(height: DragonSpacing.sm),
          ],
        ],
      ),
    );
  }
}

class _TypographySection extends StatelessWidget {
  const _TypographySection();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Kiểu chữ',
      children: [
        for (final MapEntry(key: name, value: style)
            in DragonTextStyles.all.entries)
          DragonText(name, style: style),
        const DragonText(
          'Ghi chú (regular12 + textSecondary)',
          style: DragonTextStyles.regular12,
          color: DragonColors.textSecondary,
        ),
      ],
    );
  }
}

class _ButtonsSection extends StatefulWidget {
  const _ButtonsSection();

  @override
  State<_ButtonsSection> createState() => _ButtonsSectionState();
}

class _ButtonsSectionState extends State<_ButtonsSection> {
  int _count = 0;

  void _increment() => setState(() => _count++);

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Nút bấm',
      children: [
        DragonText('Đã bấm: $_count lần'),
        DragonPrimaryButton(
          label: 'Primary',
          icon: CupertinoIcons.checkmark,
          onPressed: _increment,
        ),
        const DragonPrimaryButton(label: 'Primary disabled', onPressed: null),
        DragonPrimaryButton(
          label: 'Primary loading',
          isLoading: true,
          onPressed: _increment,
        ),
        DragonSecondaryButton(label: 'Secondary', onPressed: _increment),
        const DragonSecondaryButton(
          label: 'Secondary disabled',
          onPressed: null,
        ),
        DragonTextButton(label: 'Text button', onPressed: _increment),
        DragonLoadingButton(
          label: 'Loading button (2 giây)',
          onPressed: () async {
            await Future<void>.delayed(const Duration(seconds: 2));
            _increment();
          },
        ),
        Row(
          children: [
            DragonIconButton(
              icon: CupertinoIcons.heart,
              semanticLabel: 'Yêu thích',
              onPressed: _increment,
            ),
            const DragonIconButton(
              icon: CupertinoIcons.trash,
              semanticLabel: 'Xoá',
              onPressed: null,
            ),
            const DragonIcon(
              CupertinoIcons.bell,
              color: DragonColors.warning,
              semanticLabel: 'Thông báo',
            ),
          ],
        ),
      ],
    );
  }
}

class _InputsSection extends StatefulWidget {
  const _InputsSection();

  @override
  State<_InputsSection> createState() => _InputsSectionState();
}

class _InputsSectionState extends State<_InputsSection> {
  String? _city;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Nhập liệu',
      children: [
        const DragonTextField(
          label: 'Email',
          placeholder: 'you@example.com',
          keyboardType: TextInputType.emailAddress,
          helperText: 'Dùng email công ty',
        ),
        const DragonTextField(
          label: 'Mật khẩu',
          obscureText: true,
          errorText: 'Tối thiểu 6 ký tự',
        ),
        const DragonTextField(label: 'Disabled', enabled: false),
        DragonSearchBar(
          onChanged: (v) => setState(() => _query = v),
          onClear: () => setState(() => _query = ''),
        ),
        DragonText('Từ khoá: "$_query"', style: DragonTextStyles.caption),
        DragonDropdown<String>(
          label: 'Thành phố',
          value: _city,
          items: const [
            DragonDropdownItem(value: 'hn', label: 'Hà Nội'),
            DragonDropdownItem(value: 'hcm', label: 'TP. Hồ Chí Minh'),
            DragonDropdownItem(value: 'dn', label: 'Đà Nẵng'),
          ],
          onChanged: (v) => setState(() => _city = v),
        ),
      ],
    );
  }
}

class _LayoutSection extends StatelessWidget {
  const _LayoutSection();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Bố cục',
      children: [
        DragonCard(
          onTap: () => DragonToast.show(context, 'Bấm vào thẻ'),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DragonText('Đơn #DH1000', style: DragonTextStyles.semibold16),
              SizedBox(height: DragonSpacing.xs),
              DragonText(
                'Tổng tiền 150.000 ₫',
                color: DragonColors.textSecondary,
              ),
            ],
          ),
        ),
        DragonCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              DragonListTile(
                title: 'Hồ sơ',
                subtitle: 'Thông tin cá nhân',
                leading: const DragonIcon(CupertinoIcons.person),
                onTap: () {},
              ),
              DragonListTile(
                title: 'Thông báo',
                leading: const DragonIcon(CupertinoIcons.bell),
                trailing: CupertinoSwitch(value: true, onChanged: (_) {}),
              ),
              const DragonListTile(
                title: 'Disabled',
                enabled: false,
                leading: DragonIcon(CupertinoIcons.lock),
              ),
            ],
          ),
        ),
        const Row(
          children: [
            DragonAvatar(size: 32),
            SizedBox(width: DragonSpacing.sm),
            DragonAvatar(initials: 'nguyen an'),
            SizedBox(width: DragonSpacing.sm),
            DragonAvatar(initials: 'rocket', size: 64),
          ],
        ),
        SizedBox(
          height: 220,
          child: DragonRefreshableList(
            itemCount: 5,
            padding: EdgeInsets.zero,
            separatorBuilder: (_, _) =>
                const SizedBox(height: DragonSpacing.sm),
            itemBuilder: (_, i) =>
                DragonCard(child: DragonText('Mục ${i + 1}')),
            onRefresh: () async {
              await Future<void>.delayed(const Duration(seconds: 1));
              if (context.mounted) {
                DragonToast.show(
                  context,
                  'Đã làm mới',
                  type: DragonToastType.success,
                );
              }
            },
          ),
        ),
      ],
    );
  }
}

class _FeedbackSection extends StatelessWidget {
  const _FeedbackSection();

  @override
  Widget build(BuildContext context) {
    return _Section(
      title: 'Phản hồi',
      children: [
        const SizedBox(height: 80, child: DragonLoading(message: 'Đang tải')),
        DragonCard(
          child: DragonEmptyState(
            title: 'Chưa có đơn hàng',
            message: 'Đơn mới sẽ hiển thị ở đây',
            actionLabel: 'Tạo đơn',
            onAction: () => DragonToast.show(
              context,
              'Đã tạo đơn',
              type: DragonToastType.success,
            ),
          ),
        ),
        DragonCard(
          child: DragonErrorState(
            message: 'Không kết nối được máy chủ',
            onRetry: () => DragonToast.show(
              context,
              'Đang thử lại…',
              type: DragonToastType.warning,
            ),
          ),
        ),
        DragonSecondaryButton(
          label: 'Hộp thoại xác nhận',
          onPressed: () async {
            final ok = await DragonDialog.confirm(
              context,
              title: 'Xoá đơn hàng?',
              message: 'Không thể hoàn tác.',
              confirmLabel: 'Xoá',
              isDestructive: true,
            );
            if (!context.mounted) return;
            DragonToast.show(
              context,
              ok ? 'Đã xoá' : 'Đã huỷ',
              type: ok ? DragonToastType.error : DragonToastType.info,
            );
          },
        ),
      ],
    );
  }
}
