import 'package:flutter/material.dart';

import '../widgets/header_banner.dart';
import '../widgets/profile_card.dart';
import 'register_page.dart';

/// Màn hình Đăng nhập của "Cổng thực hành LTDD".
///
/// Bố cục gồm ba lớp vỏ: Scaffold → SafeArea → SingleChildScrollView.
/// Bên trong dùng [LayoutBuilder] để chọn bố cục 1 cột (màn hình hẹp)
/// hoặc 2 cột (bề rộng từ 700 trở lên): form bên trái, thẻ hồ sơ bên phải.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key, this.onDoiGiaoDien});

  /// Callback xin [MyApp] đổi giữa chế độ sáng và tối.
  final VoidCallback? onDoiGiaoDien;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _ghiNho = false;
  bool _anMatKhau = true;

  void _hienThongBao(String noiDung) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(content: Text(noiDung), behavior: SnackBarBehavior.floating),
    );
  }

  void _dangNhap() {
    _hienThongBao('Đăng nhập (mô phỏng) thành công');
  }

  void _quenMatKhau() {
    _hienThongBao('Vui lòng liên hệ phòng Đào tạo để khôi phục mật khẩu.');
  }

  void _dangNhapTaiKhoanTruong() {
    _hienThongBao('Chuyển sang cổng đăng nhập tài khoản trường (mô phỏng)');
  }

  void _moTrangDangKy() {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            RegisterPage(onDoiGiaoDien: widget.onDoiGiaoDien),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // SingleChildScrollView: tránh lỗi tràn khi bàn phím hiện lên.
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderBanner(onDoiGiaoDien: widget.onDoiGiaoDien),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  // Ngưỡng 700 tính trên bề rộng thực tế của màn hình.
                  final manHinhRong = constraints.maxWidth >= 700;
                  if (!manHinhRong) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          _buildForm(context),
                          const SizedBox(height: 24),
                          const ProfileCard(),
                        ],
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 8,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _buildForm(context)),
                        const SizedBox(width: 24),
                        const Expanded(flex: 2, child: ProfileCard()),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Đăng nhập hệ thống',
          style: textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          'Nhập MSSV và mật khẩu để tiếp tục',
          style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),

        // Ô nhập MSSV: có nhãn và biểu tượng bên trái.
        const TextField(
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: 'Mã số sinh viên',
            prefixIcon: Icon(Icons.badge_outlined),
          ),
        ),
        const SizedBox(height: 12),

        // Ô nhập mật khẩu: ẩn ký tự, có nút con mắt bật/tắt hiển thị.
        TextField(
          obscureText: _anMatKhau,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: 'Mật khẩu',
            prefixIcon: const Icon(Icons.lock_outline),
            suffixIcon: IconButton(
              key: const Key('nut_hien_mat_khau'),
              tooltip: _anMatKhau ? 'Hiện mật khẩu' : 'Ẩn mật khẩu',
              icon: Icon(
                _anMatKhau ? Icons.visibility_off : Icons.visibility,
              ),
              onPressed: () => setState(() => _anMatKhau = !_anMatKhau),
            ),
          ),
        ),
        const SizedBox(height: 4),

        // Hàng Ghi nhớ / Quên mật khẩu: nhãn co giãn (Expanded) đẩy nút
        // "Quên mật khẩu?" sang phải mà không bao giờ tràn ở màn hình hẹp.
        Row(
          children: [
            Checkbox(
              value: _ghiNho,
              visualDensity: VisualDensity.compact,
              onChanged: (v) => setState(() => _ghiNho = v ?? false),
            ),
            const Expanded(
              child: Text(
                'Ghi nhớ đăng nhập',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            TextButton(
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: const Size(0, 40),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: _quenMatKhau,
              child: const Text('Quên mật khẩu?'),
            ),
          ],
        ),
        const SizedBox(height: 8),

        FilledButton(
          key: const Key('nut_dang_nhap'),
          onPressed: _dangNhap,
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('ĐĂNG NHẬP'),
          ),
        ),
        const SizedBox(height: 16),

        // Dải phân cách: đường kẻ — chữ "hoặc" — đường kẻ.
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'hoặc',
                style: TextStyle(color: scheme.onSurfaceVariant),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 16),

        OutlinedButton.icon(
          onPressed: _dangNhapTaiKhoanTruong,
          icon: const Icon(Icons.school_outlined),
          label: const Text('Đăng nhập bằng tài khoản trường'),
        ),
        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Flexible(child: Text('Chưa có tài khoản?')),
            TextButton(onPressed: _moTrangDangKy, child: const Text('Đăng ký')),
          ],
        ),
      ],
    );
  }
}
