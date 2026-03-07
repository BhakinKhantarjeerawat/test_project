/// The 8 supported news endpoints — maps directly to GNews topic values.
/// [latest] uses the general top-headlines endpoint (no topic filter).
enum NewsEndpoint {
  latest('Latest', null),
  world('World', 'world'),
  nation('Nation', 'nation'),
  business('Business', 'business'),
  technology('Technology', 'technology'),
  entertainment('Entertainment', 'entertainment'),
  sports('Sports', 'sports'),
  science('Science', 'science');

  const NewsEndpoint(this.displayName, this.topicParam);

  /// Human-readable label shown in the endpoint selector.
  final String displayName;

  /// GNews `topic` query parameter value. Null means no topic filter (LATEST).
  final String? topicParam;
}
