import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

mixin Controller<T extends Object> on StatelessWidget {
  T get store => GetIt.I<T>();
}

mixin StateController<T extends Object, W extends StatefulWidget> on State<W> {
  T get store => GetIt.I<T>();
}
