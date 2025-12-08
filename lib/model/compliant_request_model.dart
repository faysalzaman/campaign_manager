import 'package:campaign_manager/model/login_model.dart';

class CompliantRequestModel {
  String? id;
  String? complaintType;
  String? description;
  String? involvedParties;
  String? desiredResolution;
  String? status;
  String? reviewedBy;
  String? ticketNumber;
  String? rejectionReason;
  String? requestedSlot;
  String? employeeId;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  CompliantRequestModel({
    this.id,
    this.complaintType,
    this.description,
    this.involvedParties,
    this.desiredResolution,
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

  CompliantRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    complaintType = json['complaintType'];
    description = json['description'];
    involvedParties = json['involvedParties'];
    desiredResolution = json['desiredResolution'];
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
    data['complaintType'] = this.complaintType;
    data['description'] = this.description;
    data['involvedParties'] = this.involvedParties;
    data['desiredResolution'] = this.desiredResolution;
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
