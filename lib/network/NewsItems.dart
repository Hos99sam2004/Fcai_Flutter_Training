// "articles": [
// -{
// -"source": {
// "id": null,
// "name": "CNBC"
// },
// "author": "Sean Conlon, Liz Napolitano",
// "title": "Stock futures tick higher as traders await delayed January jobs report: Live updates - CNBC",
// "description": "Investors are looking ahead to the January jobs report, due Wednesday morning. The results could be a key catalyst for the market.",
// "url": "https://www.cnbc.com/2026/02/10/stock-market-today-live-updates.html",
// "urlToImage": "https://image.cnbcfm.com/api/v1/image/108263313-1770651843663-108263313-1770651374789-gettyimages-2260713731-anotherday180750631_k38tlz1c.jpg?v=1770651860&w=1920&h=1080",
// "publishedAt": "2026-02-11T12:35:00Z",
// "content": "Stock futures inched higher on Wednesday as traders looked ahead to the release of the delayed January jobs report.\r\nS&amp;P 500 futures rose 0.1% as did Nasdaq 100 futures. Futures tied to the Dow J… [+2128 chars]"
// },
class Newsitems {
  final String? sourceName;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? imgUrl;
  final String? publishedAt;
  final String? content;

  Newsitems({
    this.author,
    this.title,
    this.description,
    this.url,
    this.publishedAt,
    this.content,
    this.imgUrl,
    this.sourceName,
  });

  /*named constructor*/
  factory Newsitems.fromJson(Map<String, dynamic> json) {
    return Newsitems(
      sourceName: json['source']['name'],
      author: json['author'],
      title: json['title'],
      description: json['description'],
      url: json['url'],
      imgUrl: json['urlToImage'],
      publishedAt: json['publishedAt'],
      content: json['content'],
    );
  }
}
