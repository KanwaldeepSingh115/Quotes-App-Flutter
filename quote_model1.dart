class QuotesModel1 {
    QuotesModel1({
        required this.next,
        required this.previous,
        required this.results,
    });

    final String? next;
    final String? previous;
    final List<Result> results;

    factory QuotesModel1.fromJson(Map<String, dynamic> json){ 
        return QuotesModel1(
            next: json["next"],
            previous: json["previous"],
            results: json["results"] == null ? [] : List<Result>.from(json["results"]!.map((x) => Result.fromJson(x))),
        );
    }

    Map<String, dynamic> toJson() => {
        "next": next,
        "previous": previous,
        "results": results.map((x) => x.toJson()).toList(),
    };

}

class Result {
    Result({
        required this.quote,
        required this.author,
        required this.likes,
        required this.tags,
        required this.pk,
        required this.image,
        required this.language,
    });

    final String quote;
    final String author;
    final int likes;
    final List<String> tags;
    final int? pk;
    final String? image;
    final String? language;

    factory Result.fromJson(Map<String, dynamic> json){ 
        return Result(
            quote: json["quote"],
            author: json["author"],
            likes: json["likes"],
            tags: json["tags"] == null ? [] : List<String>.from(json["tags"]!.map((x) => x)),
            pk: json["pk"],
            image: json["image"],
            language: json["language"],
        );
    }

    Map<String, dynamic> toJson() => {
        "quote": quote,
        "author": author,
        "likes": likes,
        "tags": tags.map((x) => x).toList(),
        "pk": pk,
        "image": image,
        "language": language,
    };

}




