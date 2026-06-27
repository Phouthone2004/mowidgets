import 'package:flutter/material.dart';

enum MoPageSlideDirection { leftToRight, rightToLeft }

const moHorizontalPageTransitionsTheme = PageTransitionsTheme(
  builders: {
    TargetPlatform.android: MoHorizontalPageTransitionsBuilder(),
    TargetPlatform.iOS: MoHorizontalPageTransitionsBuilder(),
    TargetPlatform.macOS: MoHorizontalPageTransitionsBuilder(),
    TargetPlatform.windows: MoHorizontalPageTransitionsBuilder(),
    TargetPlatform.linux: MoHorizontalPageTransitionsBuilder(),
    TargetPlatform.fuchsia: MoHorizontalPageTransitionsBuilder(),
  },
);

class MoHorizontalPageTransitionsBuilder extends PageTransitionsBuilder {
  final MoPageSlideDirection direction;

  const MoHorizontalPageTransitionsBuilder({
    this.direction = MoPageSlideDirection.rightToLeft,
  });

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return moHorizontalPageTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      direction: direction,
      child: child,
    );
  }
}

PageRoute<T> moSlidePageRoute<T>({
  required WidgetBuilder builder,
  MoPageSlideDirection direction = MoPageSlideDirection.rightToLeft,
  bool opaque = true,
  Duration transitionDuration = const Duration(milliseconds: 140),
  Duration reverseTransitionDuration = const Duration(milliseconds: 100),
}) {
  return PageRouteBuilder<T>(
    opaque: opaque,
    transitionDuration: transitionDuration,
    reverseTransitionDuration: reverseTransitionDuration,
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return moHorizontalPageTransition(
        animation: animation,
        secondaryAnimation: secondaryAnimation,
        direction: direction,
        child: child,
      );
    },
  );
}

Widget moHorizontalPageTransition({
  required Animation<double> animation,
  required Animation<double> secondaryAnimation,
  required Widget child,
  MoPageSlideDirection direction = MoPageSlideDirection.rightToLeft,
}) {
  final enteringBegin = switch (direction) {
    MoPageSlideDirection.leftToRight => const Offset(-0.10, 0),
    MoPageSlideDirection.rightToLeft => const Offset(0.10, 0),
  };
  final coveredEnd = switch (direction) {
    MoPageSlideDirection.leftToRight => const Offset(0.03, 0),
    MoPageSlideDirection.rightToLeft => const Offset(-0.03, 0),
  };

  final primary = CurvedAnimation(
    parent: animation,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );
  final covered = CurvedAnimation(
    parent: secondaryAnimation,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );

  return SlideTransition(
    position: Tween<Offset>(
      begin: Offset.zero,
      end: coveredEnd,
    ).animate(covered),
    child: SlideTransition(
      position: Tween<Offset>(
        begin: enteringBegin,
        end: Offset.zero,
      ).animate(primary),
      child: child,
    ),
  );
}
