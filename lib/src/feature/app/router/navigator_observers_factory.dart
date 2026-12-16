import 'package:flutter/material.dart';
import 'package:sartoria/src/feature/app/router/router_observer.dart';

class NavigatorObserversFactory {
  const NavigatorObserversFactory();

  List<NavigatorObserver> call() => [RouterObserver()];
}
