// // ignore_for_file: use_build_context_synchronously

// import 'package:delivery/utils/extensions.dart';
// import 'package:flutter/material.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';

// class LargeAuthViewWrapper extends ConsumerWidget {
//   const LargeAuthViewWrapper(
//       {super.key, required this.page, this.hideImage = false});

//   final Widget page;
//   final bool hideImage;

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final labels = context.labels;
//     return Scaffold(
//       // color: context.scheme.background,
//       body: Stack(
//         children: [
//           const GradientBackground(),
//           Center(
//             child: SizedBox(
//               height: context.large ? (hideImage? 500: 574) : null,
//               width: context.large ? (947 / (hideImage ? 2 : 1)) : null,
//               child: Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     children: [
//                       if (context.large && !hideImage) ...[
//                         Expanded(
//                           child: Card(
//                             color: context.scheme.primaryContainer,
//                             child: Stack(
//                               children: [
//                                 Padding(
//                                   padding: const EdgeInsets.all(24.0),
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.stretch,
//                                     children: [
//                                       Text(
//                                         "Welcome to the Ordrio!",
//                                         style: context.style.headlineMedium,
//                                       ),
//                                       const SizedBox(height: 8),
//                                       Text(
//                                         labels.logInNowToEnjoy,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Positioned(
//                                   bottom: 0,
//                                   right: 40,
//                                   left: 0,
//                                   child:
//                                       Image.asset(Assets.welcomeToOrdrio),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                       ],
//                       Expanded(child: page),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


// // class AuthCarouselView extends HookWidget {
// //   const AuthCarouselView({
// //     super.key,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final index = useState(0);
// //     return Stack(
// //       children: [
// //         CarouselSlider(
// //           items: [
// //             ...[Assets.onboard1, Assets.onboard2].map(
// //               (e) => ClipRRect(
// //                 borderRadius: BorderRadius.circular(8),
// //                 child: SvgPicture.asset(
// //                   e,
// //                   fit: BoxFit.cover,
// //                 ),
// //               ),
// //             ),
// //           ],
// //           options: CarouselOptions(
// //               height: 574,
// //               viewportFraction: 1,
// //               autoPlay: true,
// //               autoPlayInterval: const Duration(seconds: 5),
// //               autoPlayAnimationDuration: const Duration(milliseconds: 800),
// //               autoPlayCurve: Curves.easeInOut,
// //               enlargeCenterPage: true,
// //               scrollDirection: Axis.horizontal,
// //               onPageChanged: (i, r) {
// //                 index.value = i;
// //               }),
// //         ),
// //         Positioned(
// //           bottom: 16,
// //           right: 0,
// //           left: 0,
// //           child: Row(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [0, 1]
// //                 .map(
// //                   (e) => Padding(
// //                     padding: const EdgeInsets.all(4.0),
// //                     child: CircleAvatar(
// //                       radius: 6,
// //                       backgroundColor: e == index.value
// //                           ? context.scheme.primary
// //                           : context.scheme.surface,
// //                     ),
// //                   ),
// //                 )
// //                 .toList(),
// //           ),
// //         )
// //       ],
// //     );
// //   }
// // }
