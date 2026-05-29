import 'package:flutter/material.dart';
import 'package:flutter_application_1/shared/ui/common/const.dart';
import 'package:flutter_application_1/shared/ui/common/elements/chip.dart';
import 'package:flutter_application_1/shared/ui/layout/gap.dart';

class DemoCard extends StatelessWidget {
  final String? image;
  final String title;
  final String subtitle;
  final List<String> chips;
  final VoidCallback? onTap;
  final String? description;
  final double borderRadius;
  final double rating;

  const DemoCard({
    super.key,
    this.image,
    required this.title,
    required this.subtitle,
    required this.chips,
    required this.onTap,
    this.description,
    this.borderRadius = BORDER_RADIUS,
    this.rating = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final height = 240.0;
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            image != null && image!.isNotEmpty
                ? Image.network(
                    image!,
                    width: double.infinity,
                    height: height,
                    fit: BoxFit.cover,
                  )
                : Container(),
            Container(
              height: height,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withAlpha(230),
                  Colors.black.withAlpha(90),
                  Colors.black.withAlpha(45),
                  Colors.black.withAlpha(8),
                ],
                stops: [
                  0.0,
                  0.5,
                  0.7,
                  1.0,
                ],
              )),
            ),
            Container(
              padding:
                  const EdgeInsets.only(left: 16, right: 16, bottom: 8, top: 8),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(
                        BORDER_RADIUS)), // set your desired radius here
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: gap([
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  if (description != null && description!.isNotEmpty)
                    Text(
                      description!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                ], gap: 8),
              ),
            ),
            Positioned(
              bottom: 16,
              right: 16,
              child: Wrap(
                spacing: 8,
                runSpacing: 4,
                children: chips.map((chip) {
                  return DemoChip(
                    label: chip,
                  );
                }).toList(),
              ),
            ),
            // Positioned(
            //   top: 16,
            //   right: 16,
            //   child: Text(
            //     rating.toString(),
            //     style: const TextStyle(
            //       fontSize: 14,
            //       color: Colors.white,
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
