
class DateFormatter {
  const DateFormatter._();

  static String timeAgo(DateTime? publishedAt) {
    if (publishedAt == null) return '';

    final difference = DateTime.now().difference(publishedAt);

    if (difference.isNegative || difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else if (difference.inDays < 30) {
      return '${difference.inDays ~/ 7}w ago';
    } else if (difference.inDays < 365) {
      return '${difference.inDays ~/ 30}mo ago';
    } else {
      return '${difference.inDays ~/ 365}y ago';
    }
  }
}