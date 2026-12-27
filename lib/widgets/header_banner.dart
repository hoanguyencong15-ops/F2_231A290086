import 'package:flutter/material.dart';

/// Ảnh bìa của màn hình: nền chuyển màu kết hợp ảnh nền thật (assets),
/// bo tròn hai góc dưới, bên trong có dòng giới thiệu, tiêu đề và nút đổi
/// chế độ sáng/tối. Ảnh đại diện tròn được đặt chồng lên mép dưới bằng
/// [Stack] + [Positioned].
class HeaderBanner extends StatelessWidget {
  const HeaderBanner({
    super.key,
    this.kicker = 'INT4211 – LẬP TRÌNH DI ĐỘNG',
    this.tieuDe = 'Cổng thực hành LTDD',
    this.anhDaiDien = 'LT',
    this.onDoiGiaoDien,
  });

  final String kicker;
  final String tieuDe;
  final String anhDaiDien;
  final VoidCallback? onDoiGiaoDien;

  static const String _duongDanAnhNen = 'assets/images/banner_bg.png';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dangToi = theme.brightness == Brightness.dark;

    return SizedBox(
      height: 196,
      width: double.infinity,
      child: Stack(
        children: [
          // Khối nền cao 150: gradient + ảnh nền + lớp phủ màu để chữ nổi rõ.
          Container(
            height: 150,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [scheme.primary, scheme.tertiary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  _duongDanAnhNen,
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        scheme.primary.withValues(alpha: dangToi ? 0.84 : 0.88),
                        scheme.tertiary.withValues(alpha: dangToi ? 0.50 : 0.58),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 64, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kicker,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: scheme.onPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            tieuDe,
                            maxLines: 1,
                            style: TextStyle(
                              color: scheme.onPrimary,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Nút chuyển đổi chế độ sáng/tối đặt ở góc trên bên phải ảnh bìa.
          if (onDoiGiaoDien != null)
            Positioned(
              top: 4,
              right: 8,
              child: IconButton(
                key: const Key('nut_doi_giao_dien'),
                tooltip: dangToi
                    ? 'Chuyển sang chế độ sáng'
                    : 'Chuyển sang chế độ tối',
                onPressed: onDoiGiaoDien,
                style: IconButton.styleFrom(
                  foregroundColor: scheme.onPrimary,
                  backgroundColor: scheme.onPrimary.withValues(alpha: 0.16),
                ),
                icon: Icon(
                  dangToi ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                ),
              ),
            ),

          // Ảnh đại diện tròn chồng lên mép dưới của ảnh bìa.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Center(
              child: CircleAvatar(
                radius: 46,
                backgroundColor: scheme.surface,
                child: CircleAvatar(
                  radius: 42,
                  backgroundColor: scheme.primaryContainer,
                  child: Text(
                    anhDaiDien,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
