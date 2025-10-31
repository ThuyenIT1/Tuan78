class Article {
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? author;
  final String? sourceName;
  final String? content;

  Article({
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.author,
    this.sourceName,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] as String?,
      description: json['description'] as String?,
      url: json['url'] as String?,
      urlToImage: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] as String?,
      author: json['author'] as String?,
      sourceName: json['source']?['name'] as String?,
      content: json['content'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt,
      'author': author,
      'sourceName': sourceName,
      'content': content,
    };
  }

  // Helper to get formatted published date
  DateTime? get publishedDate {
    if (publishedAt == null) return null;
    try {
      return DateTime.parse(publishedAt!);
    } catch (e) {
      return null;
    }
  }

  // Check if article has valid image
  bool get hasValidImage {
    return urlToImage != null &&
        urlToImage!.isNotEmpty &&
        (urlToImage!.startsWith('http://') ||
            urlToImage!.startsWith('https://'));
  }

  @override
  String toString() {
    return 'Article(title: $title, source: $sourceName)';
  }
}
