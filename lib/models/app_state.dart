import 'models.dart';

class AppState {
  static final AppState _instance = AppState._internal();

  factory AppState() {
    return _instance;
  }

  AppState._internal();

  User? currentUser;
  List<Job> jobs = [];
  List<Equipment> equipment = [];
  List<JobApplication> jobApplications = [];
  List<RentalRequest> rentalRequests = [];

  void setCurrentUser(User user) {
    currentUser = user;
  }

  void logout() {
    currentUser = null;
    jobs.clear();
    equipment.clear();
    jobApplications.clear();
    rentalRequests.clear();
  }

  // Sample data for demonstration
  void initializeSampleData() {
    jobs = [
      Job(
        id: '1',
        title: 'Field Plowing Required',
        location: 'Pune, Maharashtra',
        wage: 500,
        farmerId: 'farmer1',
        farmerName: 'Rajesh Kumar',
        description: 'Need workers for plowing 5 acres of land',
        jobType: 'plowing',
        postedDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Job(
        id: '2',
        title: 'Harvesting Help Needed',
        location: 'Nashik, Maharashtra',
        wage: 600,
        farmerId: 'farmer2',
        farmerName: 'Sunita Devi',
        description: 'Harvesting wheat crop, 3 days work',
        jobType: 'harvesting',
        postedDate: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Job(
        id: '3',
        title: 'Sowing Workers Required',
        location: 'Aurangabad, Maharashtra',
        wage: 400,
        farmerId: 'farmer3',
        farmerName: 'Vikram Singh',
        description: 'Sowing maize seeds in 8 acres area',
        jobType: 'sowing',
        postedDate: DateTime.now(),
      ),
    ];

    equipment = [
      Equipment(
        id: 'eq1',
        name: 'Tractor - John Deere',
        pricePerDay: 1500,
        type: 'tractor',
        ownerId: 'owner1',
        ownerName: 'Merchant Agro Equipment',
        location: 'Pune',
        isAvailable: true,
        description: '75 HP tractor with plow attachment',
        imageUrl: 'assets/tractor1.jpg',
      ),
      Equipment(
        id: 'eq2',
        name: 'Thresher Machine',
        pricePerDay: 800,
        type: 'thresher',
        ownerId: 'owner2',
        ownerName: 'Farm Solutions Ltd',
        location: 'Nashik',
        isAvailable: true,
        description: 'High capacity thresher machine',
        imageUrl: 'assets/thresher.jpg',
      ),
      Equipment(
        id: 'eq3',
        name: 'Tractor - Mahindra',
        pricePerDay: 1200,
        type: 'tractor',
        ownerId: 'owner3',
        ownerName: 'Rural Equipment Hub',
        location: 'Aurangabad',
        isAvailable: false,
        description: '60 HP tractor with implements',
        imageUrl: 'assets/tractor2.jpg',
      ),
    ];
  }
}
