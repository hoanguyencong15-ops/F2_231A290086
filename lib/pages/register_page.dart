import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/header_banner.dart';
import '../widgets/profile_card.dart';

/// Màn hình Đăng ký tài khoản (bài nâng cao NC4) – dùng lại [HeaderBanner],
/// [ProfileCard] và cùng quy tắc bố cục thích ứng của màn hình Đăng nhập.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key, this.onDoiGiaoDien});

  final VoidCallback? onDoiGiaoDien;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _hoTenCtrl = TextEditingController();
  final _mssvCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _matKhauCtrl = TextEditingController();
  final _xacNhanCtrl = TextEditingController();

  bool _anMatKhau = true;
  bool _anXacNhan = true;

  @override
  void dispose() {
    _hoTenCtrl.dispose();
    _mssvCtrl.dispose();
    _emailCtrl.dispose();
    _matKhauCtrl.dispose();
    _xacNhanCtrl.dispose();
    super.dispose();
  }

  String? _kiemTraHoTen(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'Vui lòng nhập họ và tên';
    if (s.length < 3) return 'Họ tên phải có ít nhất 3 ký tự';
    return null;
  }

  String? _kiemTraMssv(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'Vui lòng nhập MSSV';
    if (!RegExp(r'^\d{10}$').hasMatch(s)) {
      return 'MSSV phải gồm đúng 10 chữ số';
    }
    return null;
  }

  String? _kiemTraEmail(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'Vui lòng nhập email';
    if (!RegExp(r'^[\w.\-]+@[\w\-]+\.[\w.\-]+$').hasMatch(s)) {
      return 'Email không đúng định dạng';
    }
    return null;
  }

  String? _kiemTraMatKhau(String? v) {
    final s = v ?? '';
    if (s.isEmpty) return 'Vui lòng nhập mật khẩu';
    if (s.length < 6) return 'Mật khẩu phải có ít nhất 6 ký tự';
    return null;
  }

  String? _kiemTraXacNhan(String? v) {
    if ((v ?? '').isEmpty) return 'Vui lòng nhập lại mật khẩu';
    if (v != _matKhauCtrl.text) return 'Mật khẩu xác nhận không khớp';
    return null;
  }

  void _dangKy() {
    final hopLe = _formKey.currentState!.validate();
    if (!hopLe) return;
    FocusScope.of(context).unfocus();
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Đăng ký (mô phỏng) thành công cho ${_hoTenCtrl.text.trim()}',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderBanner(
                tieuDe: 'Đăng ký tài khoản',
                anhDaiDien: 'ĐK',
                onDoiGiaoDien: widget.onDoiGiaoDien,
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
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

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Tạo tài khoản sinh viên',
            style: textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            'Điền thông tin bên dưới để đăng ký cổng thực hành',
            style: textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _hoTenCtrl,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Họ và tên',
              prefixIcon: Icon(Icons.person_outline),
            ),
            validator: _kiemTraHoTen,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _mssvCtrl,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            decoration: const InputDecoration(
              labelText: 'Mã số sinh viên',
              prefixIcon: Icon(Icons.badge_outlined),
              helperText: 'Gồm đúng 10 chữ số',
            ),
            validator: _kiemTraMssv,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.mail_outline),
            ),
            validator: _kiemTraEmail,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _matKhauCtrl,
            obscureText: _anMatKhau,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: 'Mật khẩu',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                tooltip: _anMatKhau ? 'Hiện mật khẩu' : 'Ẩn mật khẩu',
                icon: Icon(
                  _anMatKhau ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () => setState(() => _anMatKhau = !_anMatKhau),
              ),
            ),
            validator: _kiemTraMatKhau,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _xacNhanCtrl,
            obscureText: _anXacNhan,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: 'Xác nhận mật khẩu',
              prefixIcon: const Icon(Icons.lock_reset_outlined),
              suffixIcon: IconButton(
                tooltip: _anXacNhan ? 'Hiện mật khẩu' : 'Ẩn mật khẩu',
                icon: Icon(
                  _anXacNhan ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () => setState(() => _anXacNhan = !_anXacNhan),
              ),
            ),
            validator: _kiemTraXacNhan,
          ),
          const SizedBox(height: 20),
          FilledButton(
            key: const Key('nut_dang_ky'),
            onPressed: _dangKy,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text('ĐĂNG KÝ'),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Quay lại đăng nhập'),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Flexible(child: Text('Đã có tài khoản?')),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Đăng nhập'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
