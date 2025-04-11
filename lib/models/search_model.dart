class SearchModel implements Comparable<SearchModel> {
  int? id;
  String? name;
  String? region;
  String? country;
  double? lat;
  double? lon;
  String? url;

  SearchModel({
    this.id,
    this.name,
    this.region,
    this.country,
    this.lat,
    this.lon,
    this.url});

  SearchModel.fromJSON(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    region = json['region'];
    country = json['country'];
    lat = json['lat'];
    lon = json['lon'];
    url = json['url'];
  }

  @override
  int compareTo(SearchModel other) {
    return id!.compareTo(other.id!);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true; // Check for reference equality
    return other is SearchModel && other.id == id; // Compare ids
  }

  // Override hashCode to ensure consistency with the equality operator
  @override
  int get hashCode => id.hashCode;



}
