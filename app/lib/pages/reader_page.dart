import 'package:flutter/material.dart';
import '../core/layout.dart';

import '../core/json_utils.dart';
import '../core/theme.dart';
import '../core/utils.dart';
import '../models/book.dart';
import '../widgets/paper.dart';
import '../widgets/qzone_share_sheet.dart';

class ReaderPage extends StatelessWidget {
  const ReaderPage({super.key, required this.book});

  final Book book;

  String get _shareImageUrl {
    final String image = asString(
      book.meta['image'] ?? book.meta['cover'] ?? book.meta['imageUrl'],
    );
    return image;
  }

  String get _shareContent {
    final String body = book.content.isNotEmpty ? book.content : book.previewText;
    return '${book.title}\n\n${body.length > 600 ? body.substring(0, 600) : body}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: AppBar(
        title: Text(
          kTypeLabel(book.type),
          style: const TextStyle(fontSize: 15),
        ),
        actions: <Widget>[
          IconButton(
            tooltip: '分享到 QQ 动态',
            icon: const Icon(Icons.share_outlined, size: 20),
            onPressed: () => showQzoneShare(
              context,
              defaultContent: _shareContent,
              imageUrl: _shareImageUrl.isEmpty ? null : _shareImageUrl,
            ),
          ),
        ],
      ),
      body: PaperBackground(
        child: SingleChildScrollView(
        padding: pagePadding(context, top: 22, bottom: 40, side: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              book.title,
              style: serifStyle(size: 22, weight: FontWeight.w700, height: 1.45),
            ),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Text(
                  formatDateTime(book.displayDate),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.inkSoft,
                  ),
                ),
                const SizedBox(width: 10),
                if (book.locked)
                  const Text(
                    '已加密',
                    style: TextStyle(fontSize: 10, color: AppColors.rose),
                  ),
                if (book.words > 0) ...<Widget>[
                  const SizedBox(width: 10),
                  Text(
                    '${book.words} 字',
                    style: const TextStyle(fontSize: 10, color: AppColors.inkSoft),
                  ),
                ],
                if (book.chapter > 0) ...<Widget>[
                  const SizedBox(width: 10),
                  Text(
                    '第 ${book.chapter} 章',
                    style: const TextStyle(fontSize: 10, color: AppColors.inkSoft),
                  ),
                ],
                if (book.type == 'essay') ...<Widget>[
                  const SizedBox(width: 10),
                  const Text(
                    '独立成篇',
                    style: TextStyle(fontSize: 10, color: AppColors.rose),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            const InkDivider(height: 8),
            const SizedBox(height: 16),
            SelectableText(
              book.content.isEmpty ? '（还没有正文内容）' : book.content,
              style: const TextStyle(
                fontFamily: kSerifFamily,
                fontSize: 15.5,
                height: 2.0,
                color: AppColors.ink,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                '— ${kTypeLabel(book.type)} · Cocoa —',
                style: serifStyle(size: 10.5, weight: FontWeight.w400, color: AppColors.inkSoft, letterSpacing: 2),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }

  String kTypeLabel(String type) {
    switch (type) {
      case 'novel':
        return '小说';
      case 'essay':
        return '文集';
      case 'diary':
        return '日记';
      case 'news':
        return '浏览记录';
      case 'dream':
        return '梦境';
      default:
        return '阅读';
    }
  }
}
