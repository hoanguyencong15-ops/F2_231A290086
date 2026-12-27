import 'package:flutter/material.dart';

import 'stat_box.dart';

/// Thẻ thông tin sinh viên: Card + 3 dòng ListTile + 2 ô thống kê chia đôi
/// chiều ngang bằng Expanded. Thẻ được đổ bóng bằng boxShadow (bài nâng cao NC3).
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dangToi = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: dangToi ? 0.45 : 0.14),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.7)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ListTile(
                leading: CircleAvatar(child: Text('H')),
                title: Text('Nguyễn Công Hòa'),
                subtitle: Text('MSSV: 231A290086'),
              ),
              const Divider(height: 1),
              const ListTile(
                leading: Icon(Icons.class_outlined),
                title: Text('Lớp'),
                subtitle: Text('CNTT – LTDD'),
              ),
              const ListTile(
                leading: Icon(Icons.mail_outline),
                title: Text('Email'),
                subtitle: Text('231A290086@vhu.edu.vn'),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Row(
                  children: [
                    Expanded(child: StatBox(label: 'Lab đã nộp', value: '5')),
                    SizedBox(width: 12),
                    Expanded(child: StatBox(label: 'Điểm TB lab', value: '8.5')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
