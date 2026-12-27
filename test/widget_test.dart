import 'package:f2_layout/main.dart';
import 'package:f2_layout/pages/login_page.dart';
import 'package:f2_layout/pages/register_page.dart';
import 'package:f2_layout/widgets/header_banner.dart';
import 'package:f2_layout/widgets/profile_card.dart';
import 'package:f2_layout/widgets/stat_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Đặt kích thước logic của màn hình thử nghiệm.
void _datKichThuoc(WidgetTester tester, Size kichThuoc) {
  tester.view.physicalSize = kichThuoc;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('Hiển thị đủ các khối của màn hình Đăng nhập', (tester) async {
    _datKichThuoc(tester, const Size(412, 915));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Ảnh bìa, tiêu đề và phụ đề.
    expect(find.byType(HeaderBanner), findsOneWidget);
    expect(find.text('INT4211 – LẬP TRÌNH DI ĐỘNG'), findsOneWidget);
    expect(find.text('Cổng thực hành LTDD'), findsOneWidget);
    expect(find.text('Đăng nhập hệ thống'), findsOneWidget);
    expect(find.text('Nhập MSSV và mật khẩu để tiếp tục'), findsOneWidget);

    // Hai ô nhập, hàng ghi nhớ, nút đăng nhập, dải phân cách và nút trường.
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('Mã số sinh viên'), findsOneWidget);
    expect(find.text('Mật khẩu'), findsOneWidget);
    expect(find.text('Ghi nhớ đăng nhập'), findsOneWidget);
    expect(find.text('Quên mật khẩu?'), findsOneWidget);
    expect(find.text('ĐĂNG NHẬP'), findsOneWidget);
    expect(find.text('hoặc'), findsOneWidget);
    // 2 Divider của dải phân cách "hoặc" + 1 Divider trong thẻ hồ sơ.
    expect(find.byType(Divider), findsNWidgets(3));
    expect(find.text('Đăng nhập bằng tài khoản trường'), findsOneWidget);
    expect(find.text('Chưa có tài khoản?'), findsOneWidget);
    expect(find.text('Đăng ký'), findsOneWidget);

    // Thẻ hồ sơ: 3 ListTile + 2 ô thống kê.
    expect(find.byType(ProfileCard), findsOneWidget);
    expect(find.byType(StatBox), findsNWidgets(2));
    expect(find.text('Nguyễn Công Hòa'), findsOneWidget);
    expect(find.text('MSSV: 231A290086'), findsOneWidget);
    expect(find.text('CNTT – LTDD'), findsOneWidget);
    expect(find.text('231A290086@vhu.edu.vn'), findsOneWidget);
    expect(find.text('Lab đã nộp'), findsOneWidget);
    expect(find.text('Điểm TB lab'), findsOneWidget);

    // Có dùng Stack/Positioned cho ảnh bìa và Expanded cho các ô thống kê.
    expect(find.byType(Stack), findsWidgets);
    expect(find.byType(Positioned), findsWidgets);
    expect(find.byType(Expanded), findsWidgets);
  });

  testWidgets('Bấm ĐĂNG NHẬP hiện SnackBar và nút con mắt ẩn/hiện mật khẩu',
      (tester) async {
    _datKichThuoc(tester, const Size(412, 915));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    TextField layOMatKhau() =>
        tester.widgetList<TextField>(find.byType(TextField)).elementAt(1);

    expect(layOMatKhau().obscureText, isTrue);

    await tester.tap(find.byKey(const Key('nut_hien_mat_khau')));
    await tester.pump();
    expect(layOMatKhau().obscureText, isFalse);
    expect(find.byIcon(Icons.visibility), findsOneWidget);

    await tester.tap(find.byKey(const Key('nut_hien_mat_khau')));
    await tester.pump();
    expect(layOMatKhau().obscureText, isTrue);
    expect(find.byIcon(Icons.visibility_off), findsOneWidget);

    await tester.tap(find.byKey(const Key('nut_dang_nhap')));
    await tester.pump();
    expect(find.text('Đăng nhập (mô phỏng) thành công'), findsOneWidget);

    // Checkbox Ghi nhớ đăng nhập bật/tắt được.
    Checkbox layCheckbox() =>
        tester.widget<Checkbox>(find.byType(Checkbox));
    expect(layCheckbox().value, isFalse);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(layCheckbox().value, isTrue);
  });

  testWidgets('Màn hình hẹp 412: bố cục một cột (thẻ hồ sơ nằm dưới form)',
      (tester) async {
    _datKichThuoc(tester, const Size(412, 915));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final formRect = tester.getRect(find.byKey(const Key('nut_dang_nhap')));
    final cardRect = tester.getRect(find.byType(ProfileCard));
    expect(cardRect.top, greaterThan(formRect.bottom));
    expect(cardRect.left, closeTo(20, 0.01));
    expect(cardRect.right, closeTo(412 - 20, 0.01));
  });

  testWidgets('Màn hình rộng 1000 và ngưỡng 700: bố cục hai cột',
      (tester) async {
    _datKichThuoc(tester, const Size(1000, 800));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final formRect = tester.getRect(find.byKey(const Key('nut_dang_nhap')));
    final cardRect = tester.getRect(find.byType(ProfileCard));
    // Hai cột nằm cạnh nhau: thẻ hồ sơ bắt đầu bên phải nút ĐĂNG NHẬP.
    expect(cardRect.left, greaterThan(formRect.right));
    expect(cardRect.top, lessThan(formRect.bottom));

    // Đúng ngưỡng 700 vẫn là hai cột.
    _datKichThuoc(tester, const Size(700, 900));
    await tester.pumpAndSettle();
    final formRect700 = tester.getRect(find.byKey(const Key('nut_dang_nhap')));
    final cardRect700 = tester.getRect(find.byType(ProfileCard));
    expect(cardRect700.left, greaterThan(formRect700.right));

    // Nhỏ hơn ngưỡng (699) quay về một cột.
    _datKichThuoc(tester, const Size(699, 900));
    await tester.pumpAndSettle();
    final formRect699 = tester.getRect(find.byKey(const Key('nut_dang_nhap')));
    final cardRect699 = tester.getRect(find.byType(ProfileCard));
    expect(cardRect699.top, greaterThan(formRect699.bottom));
  });

  testWidgets('Màn hình rất nhỏ 320x568 không bị lỗi tràn bố cục',
      (tester) async {
    _datKichThuoc(tester, const Size(320, 568));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Cuộn xuống cuối để vẽ thẻ hồ sơ và kiểm tra vẫn không tràn.
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -700),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ProfileCard), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Nút trên ảnh bìa đổi chế độ sáng/tối', (tester) async {
    _datKichThuoc(tester, const Size(412, 915));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    Brightness doDoiGiaoDien() =>
        Theme.of(tester.element(find.byType(LoginPage))).brightness;

    expect(doDoiGiaoDien(), Brightness.light);

    await tester.tap(find.byKey(const Key('nut_doi_giao_dien')));
    await tester.pumpAndSettle();
    expect(doDoiGiaoDien(), Brightness.dark);
    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);

    await tester.tap(find.byKey(const Key('nut_doi_giao_dien')));
    await tester.pumpAndSettle();
    expect(doDoiGiaoDien(), Brightness.light);
  });

  testWidgets('Mở màn hình Đăng ký và kiểm tra form đăng ký', (tester) async {
    _datKichThuoc(tester, const Size(412, 915));
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Đăng ký'));
    await tester.tap(find.text('Đăng ký'));
    await tester.pumpAndSettle();

    expect(find.byType(RegisterPage), findsOneWidget);
    expect(find.text('Tạo tài khoản sinh viên'), findsOneWidget);
    expect(find.text('Xác nhận mật khẩu'), findsOneWidget);
    expect(find.byType(ProfileCard), findsOneWidget);

    // Bấm ĐĂNG KÝ khi để trống → các ô báo lỗi.
    await tester.ensureVisible(find.byKey(const Key('nut_dang_ky')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('nut_dang_ky')));
    await tester.pumpAndSettle();
    expect(find.text('Vui lòng nhập họ và tên'), findsOneWidget);
    expect(find.text('Vui lòng nhập MSSV'), findsOneWidget);
    expect(find.text('Vui lòng nhập email'), findsOneWidget);

    // Quay lại màn hình đăng nhập.
    await tester.ensureVisible(find.text('Quay lại đăng nhập'));
    await tester.tap(find.text('Quay lại đăng nhập'));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterPage), findsNothing);
    expect(find.text('Đăng nhập hệ thống'), findsOneWidget);
  });
}
