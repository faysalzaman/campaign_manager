class LoginResponse {
  int? statusCode;
  bool? success;
  String? message;
  Data? data;

  LoginResponse({this.statusCode, this.success, this.message, this.data});

  LoginResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['statusCode'] = this.statusCode;
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  Employee? employee;
  String? token;

  Data({this.employee, this.token});

  Data.fromJson(Map<String, dynamic> json) {
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    data['token'] = this.token;
    return data;
  }
}

class Employee {
  String? id;
  String? firstName;
  String? lastName;
  String? imageUrl;
  String? email;
  String? phone;
  String? extensions;
  String? position;
  String? employeeType;
  String? employeeId;
  String? designation;
  String? department;
  String? status;
  String? priority;
  String? bio;
  String? location;
  String? hiredAt;
  String? education;
  String? certifications;
  String? specializations;
  String? departmentId;
  String? createdAt;
  String? updatedAt;
  bool? isNfcEnabled;
  String? nfcTagId;
  String? iqamaNumber;

  Employee({
    this.id,
    this.firstName,
    this.lastName,
    this.imageUrl,
    this.email,
    this.phone,
    this.extensions,
    this.position,
    this.employeeType,
    this.employeeId,
    this.designation,
    this.department,
    this.status,
    this.priority,
    this.bio,
    this.location,
    this.hiredAt,
    this.education,
    this.certifications,
    this.specializations,
    this.departmentId,
    this.createdAt,
    this.updatedAt,
    this.isNfcEnabled,
    this.nfcTagId,
    this.iqamaNumber,
  });

  Employee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    imageUrl = json['imageUrl'];
    email = json['email'];
    phone = json['phone'];
    extensions = json['extension'];
    position = json['position'];
    employeeType = json['employeeType'];
    employeeId = json['employeeId'];
    designation = json['designation'];
    department = json['department'];
    status = json['status'];
    priority = json['priority'];
    bio = json['bio'];
    location = json['location'];
    hiredAt = json['hiredAt'];
    education = json['education'];
    certifications = json['certifications'];
    specializations = json['specializations'];
    departmentId = json['departmentId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    isNfcEnabled = json['isNfcEnabled'];
    nfcTagId = json['nfcTagId'];
    iqamaNumber = json['iqamaNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['imageUrl'] = this.imageUrl;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['extension'] = this.extensions;
    data['position'] = this.position;
    data['employeeType'] = this.employeeType;
    data['employeeId'] = this.employeeId;
    data['designation'] = this.designation;
    data['department'] = this.department;
    data['status'] = this.status;
    data['priority'] = this.priority;
    data['bio'] = this.bio;
    data['location'] = this.location;
    data['hiredAt'] = this.hiredAt;
    data['education'] = this.education;
    data['certifications'] = this.certifications;
    data['specializations'] = this.specializations;
    data['departmentId'] = this.departmentId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['isNfcEnabled'] = this.isNfcEnabled;
    data['nfcTagId'] = this.nfcTagId;
    data['iqamaNumber'] = this.iqamaNumber;
    return data;
  }
}
