import 'package:campaign_manager/model/login_model.dart';

class ShiftChangeRequestModel {
  String? id;
  String? shiftDate;
  String? currentShift;
  String? requestedShift;
  String? effectedDate;
  String? reasonForChange;
  String? status;
  String? reviewedBy;
  String? ticketNumber;
  String? rejectionReason;
  String? requestedSlot;
  String? employeeId;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  ShiftChangeRequestModel({
    this.id,
    this.shiftDate,
    this.currentShift,
    this.requestedShift,
    this.effectedDate,
    this.reasonForChange,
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

  ShiftChangeRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shiftDate = json['shiftDate'];
    currentShift = json['currentShift'];
    requestedShift = json['requestedShift'];
    effectedDate = json['effectedDate'];
    reasonForChange = json['reasonForChange'];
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
    data['shiftDate'] = this.shiftDate;
    data['currentShift'] = this.currentShift;
    data['requestedShift'] = this.requestedShift;
    data['effectedDate'] = this.effectedDate;
    data['reasonForChange'] = this.reasonForChange;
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
