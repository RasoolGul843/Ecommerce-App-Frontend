class UserModel {
  String? sId;
  String? fullname;
  String? email;
  String? phonenumber;
  String? address;
  String? city;
  String? state;
  int? profileprogress;
  String? id;
  String? updatedOn;
  String? createdOn;

  UserModel({
    this.sId,
    this.fullname,
    this.email,
    this.phonenumber,
    this.address,
    this.city,
    this.state,
    this.profileprogress,
    this.id,
    this.updatedOn,
    this.createdOn,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      sId: json['_id'],
      fullname: json['fullname'],
      email: json['email'],
      phonenumber: json['phonenumber'],
      address: json['address'],
      city: json['city'],
      state: json['state'],
      profileprogress: json['profileprogress'],
      id: json['id'],
      updatedOn: json['updatedOn'],
      createdOn: json['createdOn'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': sId,
      'fullname': fullname,
      'email': email,
      'phonenumber': phonenumber,
      'address': address,
      'city': city,
      'state': state,
      'profileprogress': profileprogress,
      'id': id,
      'updatedOn': updatedOn,
      'createdOn': createdOn,
    };
  }
}
