sealed class FetchStrategy {
  const FetchStrategy();

  factory FetchStrategy.init() => const FetchStrategyInit();

  factory FetchStrategy.more() => const FetchStrategyMore();
}

final class FetchStrategyInit extends FetchStrategy {
  const FetchStrategyInit();
}

final class FetchStrategyMore extends FetchStrategy {
  const FetchStrategyMore();
}
