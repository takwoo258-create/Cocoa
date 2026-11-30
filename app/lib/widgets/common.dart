import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'paper.dart';

/// v2.1.0：空态改为印章式手绘感。
class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    required this.text,
    this.icon = Icons.bubble_chart_outlined,
    this.action,
  });

  final String text;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Transform.rotate(
              angle: -0.04,
              child: Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.inkFaint.withAlpha(140), width: 1.2),
                  color: AppColors.paperWhite.withAlpha(120),
                ),
                child: Icon(icon, size: 32, color: AppColors.latte),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              text,
              textAlign: TextAlign.center,
              style: serifStyle(size: 13, weight: FontWeight.w400, color: AppColors.inkSoft, height: 1.7),
            ),
            if (action != null) ...<Widget>[const SizedBox(height: 18), action!],
          ],
        ),
      ),
    );
  }
}

/// v2.1.0：加载改为纸面微光骨架屏。
class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.text = '加载中…'});

  final String text;

  @override
  Widget build(BuildContext context) => PaperLoading(text: text);
}

/// v2.1.0：手账纸片分节。衬线标题 + 墨色短笔触，替代旧圆角描边卡片。
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
    this.padding = const EdgeInsets.all(14),
  });

  final String title;
  final Widget child;
  final Widget? trailing;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return PaperSheet(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(title, style: serifStyle(size: 14.5, weight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Container(
                      width: 26,
                      height: 2.4,
                      decoration: BoxDecoration(
                        color: AppColors.cocoa.withAlpha(170),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// 简易包裹在爱心中间的数字（陪伴天数 Banner）。
class HeartNumber extends StatelessWidget {
  const HeartNumber({super.key, required this.number, this.size = 150});

  final String number;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.92,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Icon(
            Icons.favorite,
            size: size,
            color: Colors.white.withAlpha(90),
          ),
          Text(
            number,
            style: TextStyle(
              fontFamily: kSerifFamily,
              fontSize: size * 0.26,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}

/// v2.1.0：纸标签（小圆角，替代胶囊）。
class PillTag extends StatelessWidget {
  const PillTag({
    super.key,
    required this.text,
    this.color = AppColors.paperDeep,
    this.textColor = AppColors.cocoa,
    this.onTap,
    this.onDelete,
  });

  final String text;
  final Color color;
  final Color textColor;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8, bottom: 8),
        padding: EdgeInsets.only(left: 10, right: onDelete == null ? 10 : 4, top: 5, bottom: 5),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.sand),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(text, style: TextStyle(fontSize: 12, color: textColor)),
            if (onDelete != null)
              GestureDetector(
                onTap: onDelete,
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 3),
                  child: Icon(Icons.close, size: 13, color: AppColors.inkSoft),
                ),
              ),
          ],
        ),
      ),
    );
  }
}