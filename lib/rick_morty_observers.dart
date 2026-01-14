import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

base class RickMortyObservers extends ProviderObserver {
  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    debugPrint(
      'Provider added: ${context.provider.name ?? context.provider.runtimeType}',
    );
    debugPrint('Initial value: $value\n\n');
    super.didAddProvider(context, value);
  }

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    debugPrint(
      'Provider: ${context.provider.name ?? context.provider.runtimeType}',
    );
    debugPrint('Previous: $previousValue');
    debugPrint('New: $newValue\n\n');
    super.didUpdateProvider(context, previousValue, newValue);
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    debugPrint(
      'Provider disposed: ${context.provider.name ?? context.provider.runtimeType}\n\n',
    );
    super.didDisposeProvider(context);
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    debugPrint(
      'Provider error: ${context.provider.name ?? context.provider.runtimeType}',
    );
    debugPrint('Error: $error');
    debugPrint('StackTrace: $stackTrace\n\n');
    super.providerDidFail(context, error, stackTrace);
  }
}
