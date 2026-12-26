import 'package:samjho_client/samjho_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../main.dart';

/// One bar per spoken line; red height = how many students tapped "I'm lost".
class ConfusionTimeline extends StatelessWidget {
  const ConfusionTimeline({super.key, required this.captions, this.onTapLine});
  final List<CaptionView> captions;
  final void Function(CaptionView)? onTapLine;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final maxLost = captions.fold<int>(1, (m, c) => c.lost > m ? c.lost : m);
    if (captions.isEmpty) {
      return Text('The timeline fills in as you speak.', style: t.bodyMedium);
    }
    return SizedBox(
      height: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        reverse: true,
        children: [
          for (final c in captions.reversed)
            Tooltip(
              message: '${c.lost} lost · ${c.source}',
              child: InkWell(
                onTap: onTapLine == null ? null : () => onTapLine!(c),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (c.lost > 0)
                        Text(
                          '${c.lost}',
                          style: t.labelSmall!.copyWith(
                            color: lostRed,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 18,
                        height: 6 + 80 * c.lost / maxLost,
                        decoration: BoxDecoration(
                          color: c.lost == 0
                              ? brand.withValues(alpha: 0.35)
                              : lostRed,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('${c.seq}', style: t.labelSmall),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
