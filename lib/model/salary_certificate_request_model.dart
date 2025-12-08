import 'package:campaign_manager/model/login_model.dart';

class SalaryRequestModel {
  String? id;
  String? purpose;
  String? documentType;
  String? recipientDetails;
  String? additionalNotes;
  String? status;
  String? reviewedBy;
  String? ticketNumber;
  String? rejectionReason;
  String? requestedSlot;
  String? employeeId;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  SalaryRequestModel({
    this.id,
    this.purpose,
    this.documentType,
    this.recipientDetails,
    this.additionalNotes,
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

  SalaryRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    purpose = json['purpose'];
    documentType = json['documentType'];
    recipientDetails = json['recipientDetails'];
    additionalNotes = json['additionalNotes'];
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
    data['purpose'] = this.purpose;
    data['documentType'] = this.documentType;
    data['recipientDetails'] = this.recipientDetails;
    data['additionalNotes'] = this.additionalNotes;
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
