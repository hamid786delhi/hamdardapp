class PayoutSlabRequestModel {
  String? token;
  String? slabId;

  PayoutSlabRequestModel({this.token, this.slabId});

  PayoutSlabRequestModel.fromJson(Map<String, dynamic> json) {
    token = json['Token'];
    slabId = json['SlabId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Token'] = token;
    data['SlabId'] = slabId;
    return data;
  }
}