
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:nepstyles/app/constants/app_colors.dart';
// import 'package:nepstyles/app/constants/app_sizes.dart';
// import 'package:nepstyles/app/shared/widgets/custom_appbar_widget/custom_appbar_widget.dart';
// import 'package:nepstyles/app/theme/app_text_styles.dart';
// import 'package:nepstyles/app/theme/app_theme.dart';

// class CustomUpgradePaymentScreen extends StatefulWidget {
//   const CustomUpgradePaymentScreen({super.key});

//   @override
//   State<CustomUpgradePaymentScreen> createState() =>
//       _CustomUpgradePaymentScreenState();
// }

// class _CustomUpgradePaymentScreenState
//     extends State<CustomUpgradePaymentScreen> {
//   @override
//   void initState() {
//     super.initState();

//     // context.read<EsewaPaymentPlansCubit>().esewaPaymentPlans(context: context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppbarWidget(
//         borderColor: Colors.transparent,

//         leading: IconButton(
//           highlightColor: Colors.transparent,

//           onPressed: () {
//             context.pop();
//           },
//           icon: Icon(Icons.arrow_back_ios_new),
//         ),

//         appBarTitle: Text(
//           'Upgrade to Paid',
//           style: AppTextStyles.headlineSmall,
//         ),
//       ),

//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.symmetric(
//             horizontal: AppSizes.horizontalPadding,
//             vertical: AppSizes.verticalPadding,
//           ),

//           child: Column(
//             children: [
//               // Container(
//               //   padding: EdgeInsets.symmetric(
//               //     horizontal: AppSizes.horizontalPadding,
//               //     vertical: AppSizes.verticalPadding,
//               //   ),

//               //   decoration: BoxDecoration(
//               //     border: Border.all(color: AppColors.darkGoldContainer),
//               //     borderRadius: BorderRadius.circular(AppSizes.radius8),
//               //   ),

//               //   child: Column(
//               //     crossAxisAlignment: .start,

//               //     children: [
//               //       Text(
//               //         'UNLOCK EVERYTHING',
//               //         style: AppTextStyles.bodySmall.copyWith(
//               //           color: AppColors.darkGoldContainer,
//               //         ),
//               //       ),

//               //       Row(
//               //         crossAxisAlignment: .end,
//               //         children: [
//               //           Text(
//               //             'NPR 251',
//               //             style: AppTextStyles.headlineLarge.copyWith(
//               //               fontWeight: AppTextStyles.semiBold,

//               //               // height: 1.2.h,
//               //             ),
//               //           ),
//               //           Text(
//               //             '/monthly',
//               //             style: AppTextStyles.labelMedium.copyWith(
//               //               fontWeight: AppTextStyles.regular,
//               //               height: 2.h,
//               //             ),
//               //           ),
//               //         ],
//               //       ),

//               //       Text(
//               //         'Up to 20 birth profiles, topic insights, Dasha & Dosha analysis, the Nepali kundali detail view, the newborn naming assistant, and full AI Guru chat.',
//               //         style: AppTextStyles.labelMedium.copyWith(
//               //           fontWeight: AppTextStyles.regular,
//               //         ),
//               //       ),
//               //     ],
//               //   ),
//               // ),
//               BlocBuilder<EsewaPaymentPlansCubit, EsewaPaymentPlansState>(
//                 builder: (context, state) {
//                   if (state.status == EsewaPaymentPlansStatus.loading ||
//                       state.status == EsewaPaymentPlansStatus.initial) {
//                     return const Center(child: CustomLoadingWidget());
//                   }

//                   if (state.status == EsewaPaymentPlansStatus.error) {
//                     return Center(child: Text(state.error));
//                   }

//                   final paidPlans = state.plans
//                       .where((plan) => plan['slug'] == 'paid')
//                       .toList();

//                   if (paidPlans.isEmpty) {
//                     return const Center(
//                       child: Text('Paid plan is not available right now.'),
//                     );
//                   }

//                   final paidPlan = paidPlans.first;
//                   final features = Map<String, dynamic>.from(
//                     paidPlan['features'] ?? {},
//                   );

//                   final price = paidPlan['price_npr']?.toString() ?? '0';
//                   final billingCycle =
//                       paidPlan['billing_cycle']?.toString() ?? '';
//                   final profileLimit =
//                       paidPlan['profile_limit']?.toString() ?? '0';

//                   return Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: AppSizes.horizontalPadding,
//                       vertical: AppSizes.verticalPadding,
//                     ),
//                     decoration: BoxDecoration(
//                       border: Border.all(color: AppColors.darkGoldContainer),
//                       borderRadius: BorderRadius.circular(AppSizes.radius8),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'UNLOCK EVERYTHING',
//                           style: AppTextStyles.bodySmall.copyWith(
//                             color: AppColors.darkGoldContainer,
//                           ),
//                         ),
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             Text(
//                               'NPR $price',
//                               style: AppTextStyles.headlineLarge.copyWith(
//                                 fontWeight: AppTextStyles.semiBold,
//                               ),
//                             ),
//                             Text(
//                               '/$billingCycle',
//                               style: AppTextStyles.labelMedium.copyWith(
//                                 fontWeight: AppTextStyles.regular,
//                                 height: 2.h,
//                               ),
//                             ),
//                           ],
//                         ),
//                         Text(
//                           'Up to $profileLimit birth profiles',
//                           style: AppTextStyles.labelMedium,
//                         ),
//                         SizedBox(height: AppSizes.space12),

//                         // API ke feature map se list generate hoti hai.
//                         ...features.entries.map((entry) {
//                           final enabled = entry.value == true;

//                           return Padding(
//                             padding: EdgeInsets.only(bottom: AppSizes.space8),
//                             child: Row(
//                               children: [
//                                 Icon(
//                                   enabled
//                                       ? Icons.check_circle
//                                       : Icons.lock_outline,
//                                   size: AppSizes.icon16,
//                                   color: enabled
//                                       ? AppColors.darkGoldContainer
//                                       : Colors.grey,
//                                 ),
//                                 SizedBox(width: AppSizes.space8),
//                                 Expanded(
//                                   child: Text(
//                                     entry.key
//                                         .replaceAll('_', ' ')
//                                         .split(' ')
//                                         .map(
//                                           (word) => word.isEmpty
//                                               ? word
//                                               : '${word[0].toUpperCase()}${word.substring(1)}',
//                                         )
//                                         .join(' '),
//                                     style: AppTextStyles.labelMedium,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           );
//                         }),
//                       ],
//                     ),
//                   );
//                 },
//               ),

//               SizedBox(height: AppSizes.space12),

//               BlocBuilder<EsewaPaymentPlansCubit, EsewaPaymentPlansState>(
//                 builder: (context, plansState) {
//                   final paidPlans = plansState.plans
//                       .where((plan) => plan['slug'] == 'paid')
//                       .toList();

//                   final paidPlan = paidPlans.isEmpty ? null : paidPlans.first;
//                   final price = paidPlan?['price_npr']?.toString() ?? '';

//                   return BlocConsumer<
//                     EsewaPaymentInitiateCubit,
//                     EsewaPaymenInitiatetState
//                   >(
//                     listener: (context, state) {
//                       if (state.status == EsewaPaymentInitiateStatus.success) {
//                         final paymentData =
//                             state.response.data['data'] as Map<String, dynamic>;

//                         final payment =
//                             EsewaPaymentInitiateResponseModel.fromJson(
//                               paymentData,
//                             );

//                         context.pushNamed(
//                           AppRoutes.esewaPaymentScreen,
//                           extra: payment,
//                         );
//                       }

//                       if (state.status == EsewaPaymentInitiateStatus.error) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             content: Text('Payment initiate failed'),
//                           ),
//                         );
//                       }
//                     },
//                     builder: (context, state) {
//                       final loading =
//                           state.status == EsewaPaymentInitiateStatus.loading;

//                       return ElevatedButton(
//                         onPressed: loading || paidPlan == null
//                             ? null
//                             : () {
//                                 context
//                                     .read<EsewaPaymentInitiateCubit>()
//                                     .esewaPayment(context: context);
//                               },

//                         style: AppTheme.light.elevatedButtonTheme.style
//                             ?.copyWith(
//                               overlayColor: WidgetStatePropertyAll(
//                                 Colors.transparent,
//                               ),
//                               elevation: WidgetStatePropertyAll(0),

//                               shape: WidgetStatePropertyAll(
//                                 RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(
//                                     AppSizes.radius8,
//                                   ),
//                                 ),
//                               ),
//                             ),

//                         child:
//                             state.status == EsewaPaymentInitiateStatus.loading
//                             ? SizedBox(
//                                 height: AppSizes.icon20,
//                                 width: AppSizes.icon20,

//                                 child: CircularProgressIndicator(
//                                   color: AppColors.darkDivider.withValues(
//                                     alpha: 0.5,
//                                   ),
//                                 ),
//                               )
//                             : Text(
//                                 'PAY WITH ESEWA NPR $price',
//                                 style: AppTextStyles.buttonMedium,
//                               ),
//                       );
//                     },
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
