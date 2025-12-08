import 'package:campaign_manager/model/login_model.dart';

class TimeSlotModel {
  String? id;
  String? date;
  String? startTime;
  String? endTime;
  bool? isBooked;
  String? bookingDetails;
  String? bookedBy;
  String? bookedAt;
  String? employeeId;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  TimeSlotModel({
    this.id,
    this.date,
    this.startTime,
    this.endTime,
    this.isBooked,
    this.bookingDetails,
    this.bookedBy,
    this.bookedAt,
    this.employeeId,
    this.createdAt,
    this.updatedAt,
    this.employee,
  });

  TimeSlotModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    startTime = json['startTime'];
    endTime = json['endTime'];
    isBooked = json['isBooked'];
    bookingDetails = json['bookingDetails'];
    bookedBy = json['bookedBy'];
    bookedAt = json['bookedAt'];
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
    data['date'] = this.date;
    data['startTime'] = this.startTime;
    data['endTime'] = this.endTime;
    data['isBooked'] = this.isBooked;
    data['bookingDetails'] = this.bookingDetails;
    data['bookedBy'] = this.bookedBy;
    data['bookedAt'] = this.bookedAt;
    data['employeeId'] = this.employeeId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}
