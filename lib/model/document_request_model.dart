import 'package:campaign_manager/model/login_model.dart';

class DocumentRequestModel {
  String? id;
  String? documentType;
  String? purpose;
  String? urgencyLevel;
  String? additionalDetails;
  String? status;
  String? reviewedBy;
  String? ticketNumber;
  String? rejectionReason;
  String? requestedSlot;
  String? employeeId;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  DocumentRequestModel({
    this.id,
    this.documentType,
    this.purpose,
    this.urgencyLevel,
    this.additionalDetails,
    this.status,
    this.reviewedBy,
    this.ticketNumber,
    this.rejectionReason,
    this.requestedSlot,
    this.employeeId,
    this.createdAt,
    this.updatedAt,
    this.employee,
  });

  DocumentRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    documentType = json['documentType'];
    purpose = json['purpose'];
    urgencyLevel = json['urgencyLevel'];
    additionalDetails = json['additionalDetails'];
    status = json['status'];
    reviewedBy = json['reviewedBy'];
    ticketNumber = json['ticketNumber'];
    rejectionReason = json['rejectionReason'];
    requestedSlot = json['requestedSlot'];
    employeeId = json['employeeId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['documentType'] = this.documentType;
    data['purpose'] = this.purpose;
    data['urgencyLevel'] = this.urgencyLevel;
    data['additionalDetails'] = this.additionalDetails;
    data['status'] = this.status;
    data['reviewedBy'] = this.reviewedBy;
    data['ticketNumber'] = this.ticketNumber;
    data['rejectionReason'] = this.rejectionReason;
    data['requestedSlot'] = this.requestedSlot;
    data['employeeId'] = this.employeeId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}
