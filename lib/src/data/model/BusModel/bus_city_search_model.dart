class BusSearchCityModel {
  String? sId;
  String? cityId;
  String? cityName;

  BusSearchCityModel({this.sId, this.cityId, this.cityName});

  BusSearchCityModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    cityId = json['city_id'];
    cityName = json['city_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['city_id'] = cityId;
    data['city_name'] = cityName;
    return data;
  }
}
