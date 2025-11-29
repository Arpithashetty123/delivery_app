import 'package:delivery/core/models/order_group.dart';
import 'package:delivery/core/models/order_group_params.dart';
import 'package:delivery/core/models/otp_response.dart';
import 'package:delivery/core/models/pickup_responce.dart';
import 'package:delivery/core/models/subscription_product_data.dart';
import 'package:delivery/core/providers/cache_provider.dart';
import 'package:delivery/features/account/account_page.dart';
import 'package:delivery/features/auth/customer_verify.dart';
import 'package:delivery/features/auth/email_page.dart';
import 'package:delivery/features/auth/enter_personal_details_page.dart';
import 'package:delivery/features/auth/forgot_password_page.dart';
import 'package:delivery/features/auth/login_page.dart';
import 'package:delivery/features/auth/providers/auth_notifier_provider.dart';
import 'package:delivery/features/auth/providers/session_provider.dart';
import 'package:delivery/features/auth/reset_password_page.dart';
import 'package:delivery/features/auth/reset_password_successful_page.dart';
import 'package:delivery/features/auth/verity_page.dart';
import 'package:delivery/features/dashboard/dashboard.dart';
import 'package:delivery/features/dashboard/providers/store_id_provider.dart';
import 'package:delivery/features/dashboard/select_store_page.dart';
import 'package:delivery/features/dashboard/widgets/instants_view.dart';
import 'package:delivery/features/dashboard/widgets/subscription_schedule_view.dart';
import 'package:delivery/features/members/providers/members_provider.dart';
import 'package:delivery/features/orders/order_page.dart';
import 'package:delivery/features/orders/orders_page.dart';
import 'package:delivery/features/subscription/pickup_screen.dart';
import 'package:delivery/features/subscription/proceed_to_delivery_screen.dart';
import 'package:delivery/features/subscription/subscription_delivery_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final routerProvider = Provider(
  (ref) {
    return GoRouter(
      redirect: (context, state) async {
        final params = state.uri.queryParameters;
        if (params['token'] != null) {
          await ref
              .read(authNotifierProvider.notifier)
              .verifyEmail(params['token']!);
        }

        final session = ref.read(sessionProvider);
        final cache = await ref.read(cacheProvider.future);

            if ([
          "/login",
          "/register",
          "/verify",
          "/verify-email",
          "/forgot-password",
        ].contains(state.matchedLocation)) {
          if (session == null) {
            return null;
          } else {
            return '/';
          }
        } else if (session == null) {
          await cache.remove('reset');

          return '/register';
        } else {
          if (state.matchedLocation == '/reset-password') {
            cache.setBool('reset', true);
            return null;
          }
          final reset = cache.getBool('reset') ?? false;

          if (reset) {
            await ref.read(authNotifierProvider.notifier).logout();
           return '/login';
          }

          if (!session.isProfileExist) {
            return '/enter-personal-details';
          } else if (state.matchedLocation == "/enter-personal-details") {
            return null;
          }

          final members = await ref
              .read(membersProvider.future)
              .then((v) => v.where((e) => e.uid != null));

          if (members.isEmpty && state.matchedLocation != "/select-store") {
            if (state.matchedLocation == '/reset-password') {
              return '/reset-password';
            } else {
              return '/select-store';
            }
          }

          if (ref.read(selectedProvider) == null) {
            return '/select-store';
          }

          // if (members.isNotEmpty) {
          //   await ref.read(getStoreProvider.future);
          // }
          return null;
        }

        // if (!["/login", "/register", "/verify", "/verify-email"]
        //         .contains(state.matchedLocation) &&
        //      == null) {
        //   return '/register';
        // }

        // if (!["/login", "/register", "/verify", "/enter-business-details", "/verify-email"]
        //     .contains(state.matchedLocation)) {

        //   if (members.isEmpty) {
        //     return '/enter-business-details';
        //   }

        //   await ref.read(getStoreProvider.future);
        // }
      },
      initialLocation: '/',
      routes: <RouteBase>[
        ShellRoute(
          builder: (context, state, child) => Dashboard(
            child: child,
          ),
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const InstantsView(),
            ),
            GoRoute(
              path: '/subscription',
              builder: (context, state) => const SubscriptionScheduleView(),
            ),
            // js
          ],
        ),
        GoRoute(
          path: '/account',
          builder: (context, state) => const AccountPage(),
        ),
        GoRoute(
          path: '/orders',
          builder: (context, state) => OrdersPage(
            args: state.extra as OrdersPageArgs,
          ),
        ),
        GoRoute(
          path: '/order',
          builder: (context, state) => OrderPage(
            params: state.extra as OrderGroupParams,
          ),
        ),
        GoRoute(
          path: '/pickup',
          builder: (BuildContext context, GoRouterState state) {
            return PickupScreen(
              productData: state.extra as SubscriptionProductData,
            );
          },
        ),
        GoRoute(
          path: '/pickup',
          builder: (BuildContext context, GoRouterState state) {
            return PickupScreen(
              productData: state.extra as SubscriptionProductData,
            );
          },
        ),
        GoRoute(
          path: '/delivery',
          builder: (BuildContext context, GoRouterState state) {
            return ConfirmPickupScreen(
              confirmPickupArguments: state.extra as ConfirmPickupArguments,
            );
          },
        ),

        GoRoute(
          path: '/deliveryScreen',
          builder: (BuildContext context, GoRouterState state) {
            return DeliveryScreen(
              deliveryRouteId: state.extra as String,
            );
          },
        ),

        // GoRoute(
        //   path: '/select-store',
        //   builder: (BuildContext context, GoRouterState state) {
        //     return const SelectStorePage();
        //   },
        // ),
        GoRoute(
          path: '/login',
          builder: (BuildContext context, GoRouterState state) {
            return const LoginPage();
          },
          routes: const [],
        ),
        GoRoute(
          path: '/register',
          builder: (BuildContext context, GoRouterState state) {
            return const LoginPage();
          },
          routes: const [],
        ),
        GoRoute(
          path: '/verify',
          builder: (BuildContext context, GoRouterState state) {
            return VerifyPage(
              reset: state.extra as bool? ?? false,
            );
          },
        ),
        GoRoute(
          path: '/verify-email',
          builder: (BuildContext context, GoRouterState state) {
            return const EmailPage();
          },
        ),
        GoRoute(
          path: '/forgot-password',
          builder: (BuildContext context, GoRouterState state) {
            return const ForgotPasswordPage();
          },
        ),
        GoRoute(
          path: '/reset-password',
          builder: (BuildContext context, GoRouterState state) {
            return const ResetPasswordPage();
          },
        ),
        GoRoute(
          path: '/reset-password-successful',
          builder: (BuildContext context, GoRouterState state) {
            return const ResetPasswordSuccessfulPage();
          },
        ),
        GoRoute(
            path: '/select-store',
            builder: (context, state) {
              return const SelectStorePage();
            }),

        GoRoute(
          path: '/enter-personal-details',
          builder: (BuildContext context, GoRouterState state) {
            return const EnterPersonalDetailsPage();
          },
          routes: const [],
        ),

        GoRoute(
          path: '/CustomerVerify',
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;

            final otpResponse = extra?['otpResponse'] as OtpResponse?;
            final otpSentAtRaw = extra?['otpSentAt'];
            final orderGroup = extra?['orderGroup'] as OrderGroup;

            final otpSentAt = otpSentAtRaw is DateTime
                ? otpSentAtRaw
                : DateTime.tryParse(otpSentAtRaw.toString()) ?? DateTime.now();

            return CustomerVerify(
              otpResponse: otpResponse,
              otpSentAt: otpSentAt,
              orderGroup: orderGroup,
            );
          },
        ),
      ],
    );
  },
);

// /// A codec that can serialize both [ComplexData1] and [ComplexData2].
// class MyExtraCodec extends Codec<Object?, Object?> {
//   /// Create a codec.
//   const MyExtraCodec();
//   @override
//   Converter<Object?, Object?> get decoder => const _MyExtraDecoder();

//   @override
//   Converter<Object?, Object?> get encoder => const _MyExtraEncoder();
// }

// class _MyExtraDecoder extends Converter<Object?, Object?> {
//   const _MyExtraDecoder();
//   @override
//   Object? convert(Object? input) {
//     if (input == null) {
//       return null;
//     }
//     final List<Object?> inputAsList = input as List<Object?>;
//     if (inputAsList[0] == 'ComplexData1') {
//       return ComplexData1(inputAsList[1]! as String);
//     }
//     if (inputAsList[0] == 'ComplexData2') {
//       return ComplexData2(inputAsList[1]! as String);
//     }
//     throw FormatException('Unable to parse input: $input');
//   }
// }

// class _MyExtraEncoder extends Converter<Object?, Object?> {
//   const _MyExtraEncoder();
//   @override
//   Object? convert(Object? input) {
//     if (input == null) {
//       return null;
//     }
//     switch (input) {
//       case ComplexData1 _:
//         return <Object?>['ComplexData1', input.data];
//       case ComplexData2 _:
//         return <Object?>['ComplexData2', input.data];
//       default:
//         throw FormatException('Cannot encode type ${input.runtimeType}');
//     }
//   }
// }
