import 'package:campaign_manager/model/login_model.dart';

class LeaveRequestModel {
  String? id;
  String? startDate;
  String? endDate;
  String? leaveType;
  String? reason;
  String? status;
  String? reviewedBy;
  String? supportingDocument;
  String? requestedSlot;
  String? ticketNumber;
  String? rejectionReason;
  String? employeeId;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  LeaveRequestModel({
    this.id,
    this.startDate,
    this.endDate,
    this.leaveType,
    this.reason,
    this.status,
    this.reviewedBy,
    this.supportingDocument,
    this.requestedSlot,
    this.ticketNumber,
    this.rejectionReason,
    this.employeeId,
    this.createdAt,
    this.updatedAt,
    this.employee,
  });

  LeaveRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    leaveType = json['leaveType'];
    reason = json['reason'];
    status = json['status'];
    reviewedBy = json['reviewedBy'];
    supportingDocument = json['supportingDocument'];
    requestedSlot = json['requestedSlot'];
    ticketNumber = json['ticketNumber'];
    rejectionReason = json['rejectionReason'];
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
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['leaveType'] = this.leaveType;
    data['reason'] = this.reason;
    data['status'] = this.status;
    data['reviewedBy'] = this.reviewedBy;
    data['supportingDocument'] = this.supportingDocument;
    data['requestedSlot'] = this.requestedSlot;
    data['ticketNumber'] = this.ticketNumber;
    data['rejectionReason'] = this.rejectionReason;
    data['employeeId'] = this.employeeId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}
