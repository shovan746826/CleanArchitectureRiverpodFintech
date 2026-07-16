import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_colors.dart';

class PremiumShimmer extends StatelessWidget {
  final Widget child;

  const PremiumShimmer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      // baseColor: Colors.grey.shade300,
      // highlightColor: Colors.grey.shade100,
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,

      child: child,
    );
  }
}


class SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  final double radius;

  const SkeletonBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}



class ReceiverListSkeleton extends StatelessWidget {
  const ReceiverListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 120),
      itemCount: 8,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return const ReceiverCardSkeleton();
      },
    );
  }
}


// class ReceiverListSkeleton extends StatelessWidget {
//   const ReceiverListSkeleton({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       padding: const EdgeInsets.only(bottom: 120),
//       itemCount: 8,
//       itemBuilder: (context, index) {
//         return ReceiverCardSkeleton();
//         // return const Padding(
//         //   padding: EdgeInsets.symmetric(vertical: 8),
//         //   child: Row(
//         //     children: [
//         //       SkeletonBox(width: 48, height: 48, radius: 24),
//         //       SizedBox(width: 12),
//         //       SkeletonBox(width: 180, height: 16),
//         //     ],
//         //   ),
//         // );
//       },
//     );
//   }
// }

// class ReceiverCardSkeleton extends StatelessWidget {
//   const ReceiverCardSkeleton({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(
//         bottom: 10,
//         top: 10,
//         right: 2,
//         left: 2,
//       ),
//       child: Material(
//         elevation: 0.5,
//         // color: AppColors.white,
//         borderRadius: BorderRadius.circular(8),
//         child: Container(
//           width: MediaQuery.of(context).size.width,
//           decoration: BoxDecoration(
//             //color: AppColors.white,
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: const Padding(
//             padding: EdgeInsets.all(8),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     SkeletonBox(
//                       width: 48,
//                       height: 48,
//                       radius: 24,
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           SkeletonBox(
//                             width: 160,
//                             height: 18,
//                             radius: 6,
//                           ),
//                           SizedBox(height: 8),
//                           SkeletonBox(
//                             width: 130,
//                             height: 15,
//                             radius: 6,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 18),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: SkeletonBox(
//                         height: 14,
//                         radius: 6,
//                         width: 8,
//                       ),
//                     ),
//                     SizedBox(width: 7),
//                     SkeletonBox(
//                       width: 8,
//                       height: 8,
//                       radius: 4,
//                     ),
//                     SizedBox(width: 7),
//                     Expanded(
//                       child: SkeletonBox(
//                         height: 14,
//                         radius: 6,
//                         width: 30,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 10),
//                 SkeletonBox(
//                   width: 90,
//                   height: 15,
//                   radius: 6,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


class ReceiverCardSkeleton extends StatelessWidget {
  const ReceiverCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: CustomLileColor.cardBackground,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: CustomLileColor.cardBackground,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: CustomLileColor.cardBorder,
          ),
          boxShadow: const [
            BoxShadow(
              color: CustomLileColor.cardShadow,
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            /// Avatar
            Container(
              height: 52,
              width: 52,
              decoration: BoxDecoration(
                color: CustomLileColor.avatarBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: CustomLileColor.cardBorder,
                ),
              ),
              child: const Center(
                child: SkeletonBox(
                  width: 22,
                  height: 22,
                  radius: 6,
                ),
              ),
            ),

            const SizedBox(width: 12),

            /// Text
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(
                    width: 160,
                    height: 16,
                    radius: 6,
                  ),
                  SizedBox(height: 8),
                  SkeletonBox(
                    width: 120,
                    height: 13,
                    radius: 6,
                  ),
                  SizedBox(height: 8),
                  SkeletonBox(
                    width: 180,
                    height: 12,
                    radius: 6,
                  ),
                  SizedBox(height: 8),
                  SkeletonBox(
                    width: 90,
                    height: 12,
                    radius: 6,
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            /// Arrow
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: CustomLileColor.arrowBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: SkeletonBox(
                  width: 12,
                  height: 12,
                  radius: 4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}