import 'package:delivery/core/api_config.dart';
import 'package:delivery/features/components/svg_icon.dart';
import 'package:delivery/features/components/tracking_status_indicator.dart';
import 'package:delivery/features/providers/router_provider.dart';
import 'package:delivery/utils/assets.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key, required this.child});

  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.scheme.primary,
        centerTitle: false,
        title: SvgPicture.asset(
          APIConfig.logoName,
          height: kToolbarHeight - 16,
        ),
        actions: [
          IconButton(
            color: context.scheme.onPrimary,
            onPressed: () async {
              context.push('/account');
            },
            icon: const Icon(
              Icons.account_circle_outlined,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          child,
          const Positioned(
            top: 0,
            right: 0,
            child: TrackingStatusIndicator(),
          ),
        ],
      ),
      bottomNavigationBar: const BottomView(),
    );
  }
}

class BottomView extends HookConsumerWidget {
  const BottomView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = useState(0);

    final routeToIndex = [
      "/",
      "/subscription",
    ];

    useEffect(() {
      final router = ref.read(routerProvider);
      final listener = () {
        final path = router.routerDelegate.currentConfiguration.uri.path;
        final newIndex = routeToIndex.indexOf(path);
      };

      router.routerDelegate.addListener(listener);
      return () => router.routerDelegate.removeListener(listener);
    }, []);

    return BottomNavigationBar(
      currentIndex: currentIndex.value,
      onTap: (value) {
        currentIndex.value = value;
        context.push(routeToIndex[value]);
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: context.scheme.primary,
      unselectedItemColor: context.scheme.outlineVariant,
      items: [
        BottomNavigationBarItem(
          icon: SvgIcon(
            IconAssets.home,
            color: currentIndex.value == 0
                ? context.scheme.primary
                : context.scheme.outlineVariant,
          ),
          label: "Instant",
        ),
        BottomNavigationBarItem(
          icon: SvgIcon(
            IconAssets.subscription,
            color: currentIndex.value == 1
                ? context.scheme.primary
                : context.scheme.outlineVariant,
          ),
          label: "Subscription",
        ),
      ],
    );
  }
}
