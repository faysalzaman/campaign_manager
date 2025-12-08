import 'package:campaign_manager/model/login_model.dart';

class OvertimeRequestModel {
  String? id;
  int? hoursRequested;
  String? reasonForOverTime;
  String? status;
  String? startDate;
  String? endDate;
  String? reviewedBy;
  String? ticketNumber;
  String? rejectionReason;
  String? requestedSlot;
  String? employeeId;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  OvertimeRequestModel({
    this.id,
    this.hoursRequested,
    this.reasonForOverTime,
    this.status,
    this.startDate,
    this.endDate,
    this.reviewedBy,
    this.ticketNumber,
    this.rejectionReason,
    this.requestedSlot,
    this.employeeId,
    this.createdAt,
    this.updatedAt,
    this.employee,
  });

  OvertimeRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    hoursRequested = json['hoursRequested'];
    reasonForOverTime = json['reasonForOverTime'];
    status = json['status'];
    startDate = json['startDate'];
    endDate = json['endDate'];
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
    data['hoursRequested'] = this.hoursRequested;
    data['reasonForOverTime'] = this.reasonForOverTime;
    data['status'] = this.status;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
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
