class ApplicationModel {
  final String id;
  final String userId;
  final String offerId;
  final String status;

  ApplicationModel({
    required this.id,
    required this.userId,
    required this.offerId,
    required this.status,
  });

  factory ApplicationModel.fromJson(Map<String, dynamic> json) {
    return ApplicationModel(
      id: json['id'],
      userId: json['userId'],
      offerId: json['offerId'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'offerId': offerId,
      'status': status,
    };
  }
}
