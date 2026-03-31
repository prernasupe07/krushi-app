// User Model
class User {
  final String id;
  final String name;
  final String phone;
  final String role; // 'farmer', 'worker', 'equipment_owner'

  User({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
  });
}

// Job Model
class Job {
  final String id;
  final String title;
  final String location;
  final double wage;
  final String farmerId;
  final String farmerName;
  final String description;
  final String jobType; // 'plowing', 'sowing', 'harvesting', 'maintenance'
  final DateTime postedDate;
  final bool isActive;

  Job({
    required this.id,
    required this.title,
    required this.location,
    required this.wage,
    required this.farmerId,
    required this.farmerName,
    required this.description,
    required this.jobType,
    required this.postedDate,
    this.isActive = true,
  });
}

// Equipment Model
class Equipment {
  final String id;
  final String name;
  final double pricePerDay;
  final String type; // 'tractor', 'plow', 'thresher', etc.
  final String ownerId;
  final String ownerName;
  final String location;
  final bool isAvailable;
  final String description;
  final String imageUrl;

  Equipment({
    required this.id,
    required this.name,
    required this.pricePerDay,
    required this.type,
    required this.ownerId,
    required this.ownerName,
    required this.location,
    required this.isAvailable,
    required this.description,
    required this.imageUrl,
  });
}

// Job Application Model
class JobApplication {
  final String id;
  final String jobId;
  final String workerId;
  final String workerName;
  final String workerPhone;
  final String status; // 'pending', 'accepted', 'rejected'
  final DateTime appliedDate;

  JobApplication({
    required this.id,
    required this.jobId,
    required this.workerId,
    required this.workerName,
    required this.workerPhone,
    required this.status,
    required this.appliedDate,
  });
}

// Equipment Rental Request Model
class RentalRequest {
  final String id;
  final String equipmentId;
  final String renterId;
  final String renterName;
  final String renterPhone;
  final DateTime startDate;
  final DateTime endDate;
  final String status; // 'pending', 'approved', 'rejected'
  final DateTime requestedDate;

  RentalRequest({
    required this.id,
    required this.equipmentId,
    required this.renterId,
    required this.renterName,
    required this.renterPhone,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.requestedDate,
  });
}
