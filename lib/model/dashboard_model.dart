class DashboardModel {
  Employees? employees;
  Employees? departments;
  Requests? requests;
  RequestTypes? requestTypes;

  DashboardModel({
    this.employees,
    this.departments,
    this.requests,
    this.requestTypes,
  });

  DashboardModel.fromJson(Map<String, dynamic> json) {
    employees = json['employees'] != null
        ? new Employees.fromJson(json['employees'])
        : null;
    departments = json['departments'] != null
        ? new Employees.fromJson(json['departments'])
        : null;
    requests = json['requests'] != null
        ? new Requests.fromJson(json['requests'])
        : null;
    requestTypes = json['requestTypes'] != null
        ? new RequestTypes.fromJson(json['requestTypes'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.employees != null) {
      data['employees'] = this.employees!.toJson();
    }
    if (this.departments != null) {
      data['departments'] = this.departments!.toJson();
    }
    if (this.requests != null) {
      data['requests'] = this.requests!.toJson();
    }
    if (this.requestTypes != null) {
      data['requestTypes'] = this.requestTypes!.toJson();
    }
    return data;
  }
}

class Employees {
  int? total;
  int? active;
  int? inactive;

  Employees({this.total, this.active, this.inactive});

  Employees.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    active = json['active'];
    inactive = json['inactive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    data['active'] = this.active;
    data['inactive'] = this.inactive;
    return data;
  }
}

class Requests {
  int? total;
  int? pendingApprovals;

  Requests({this.total, this.pendingApprovals});

  Requests.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    pendingApprovals = json['pendingApprovals'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    data['pendingApprovals'] = this.pendingApprovals;
    return data;
  }
}

class RequestTypes {
  int? leave;
  int? complaints;
  int? documents;
  int? hrServices;
  int? overtime;
  int? payroll;
  int? salaryCertificates;
  int? shiftChanges;
  int? training;

  RequestTypes({
    this.leave,
    this.complaints,
    this.documents,
    this.hrServices,
    this.overtime,
    this.payroll,
    this.salaryCertificates,
    this.shiftChanges,
    this.training,
  });

  RequestTypes.fromJson(Map<String, dynamic> json) {
    leave = json['leave'];
    complaints = json['complaints'];
    documents = json['documents'];
    hrServices = json['hrServices'];
    overtime = json['overtime'];
    payroll = json['payroll'];
    salaryCertificates = json['salaryCertificates'];
    shiftChanges = json['shiftChanges'];
    training = json['training'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['leave'] = this.leave;
    data['complaints'] = this.complaints;
    data['documents'] = this.documents;
    data['hrServices'] = this.hrServices;
    data['overtime'] = this.overtime;
    data['payroll'] = this.payroll;
    data['salaryCertificates'] = this.salaryCertificates;
    data['shiftChanges'] = this.shiftChanges;
    data['training'] = this.training;
    return data;
  }
}
