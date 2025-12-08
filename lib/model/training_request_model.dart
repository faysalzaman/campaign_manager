import 'package:campaign_manager/model/login_model.dart';

class TrainingRequestModel {
  String? id;
  String? trainingName;
  String? trainingDate;
  String? trainingType;
  String? startDate;
  String? endDate;
  String? benefits;
  String? status;
  String? reviewedBy;
  String? ticketNumber;
  String? rejectionReason;
  String? requestedSlot;
  String? employeeId;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  TrainingRequestModel({
    this.id,
    this.trainingName,
    this.trainingDate,
    this.trainingType,
    this.startDate,
    this.endDate,
    this.benefits,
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

  TrainingRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    trainingName = json['trainingName'];
    trainingDate = json['trainingDate'];
    trainingType = json['trainingType'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    benefits = json['benefits'];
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
    data['trainingName'] = this.trainingName;
    data['trainingDate'] = this.trainingDate;
    data['trainingType'] = this.trainingType;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['benefits'] = this.benefits;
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
