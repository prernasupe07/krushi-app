import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../models/app_state.dart';
import '../localization/locale_provider.dart';
import 'login_screen.dart';

class EquipmentOwnerDashboard extends StatefulWidget {
  const EquipmentOwnerDashboard({super.key});

  @override
  State<EquipmentOwnerDashboard> createState() =>
      _EquipmentOwnerDashboardState();
}

class _EquipmentOwnerDashboardState extends State<EquipmentOwnerDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String selectedEquipmentType = 'Tractor';
  final equipmentTypes = ['Tractor', 'Thresher', 'Plow', 'Harrow'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    nameController.dispose();
    priceController.dispose();
    locationController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _addEquipment() {
    if (nameController.text.isEmpty ||
        priceController.text.isEmpty ||
        locationController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    final newEquipment = Equipment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text,
      pricePerDay: double.parse(priceController.text),
      type: selectedEquipmentType.toLowerCase(),
      ownerId: AppState().currentUser!.id,
      ownerName: AppState().currentUser!.name,
      location: locationController.text,
      isAvailable: true,
      description: descriptionController.text,
      imageUrl: '',
    );

    setState(() {
      AppState().equipment.add(newEquipment);
      nameController.clear();
      priceController.clear();
      locationController.clear();
      descriptionController.clear();
      selectedEquipmentType = 'Tractor';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Equipment added successfully!'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
  }

  void _acceptRequest(RentalRequest request) {
    setState(() {
      final index = AppState().rentalRequests.indexOf(request);
      AppState().rentalRequests[index] = RentalRequest(
        id: request.id,
        equipmentId: request.equipmentId,
        renterId: request.renterId,
        renterName: request.renterName,
        renterPhone: request.renterPhone,
        startDate: request.startDate,
        endDate: request.endDate,
        status: 'approved',
        requestedDate: request.requestedDate,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Request accepted!'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
  }

  void _rejectRequest(RentalRequest request) {
    setState(() {
      final index = AppState().rentalRequests.indexOf(request);
      AppState().rentalRequests[index] = RentalRequest(
        id: request.id,
        equipmentId: request.equipmentId,
        renterId: request.renterId,
        renterName: request.renterName,
        renterPhone: request.renterPhone,
        startDate: request.startDate,
        endDate: request.endDate,
        status: 'rejected',
        requestedDate: request.requestedDate,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Request rejected'),
        backgroundColor: AppTheme.warningOrange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipment Owner'),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              AppState().logout();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Add Equipment Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add Equipment',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),

                // Equipment Type Selection
                Text(
                  'Equipment Type',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: equipmentTypes.map((type) {
                    return FilterChip(
                      label: Text(type),
                      selected: selectedEquipmentType == type,
                      onSelected: (selected) {
                        setState(() {
                          selectedEquipmentType = type;
                        });
                      },
                      selectedColor: AppTheme.primaryGreen,
                      labelStyle: TextStyle(
                        color: selectedEquipmentType == type
                            ? Colors.white
                            : AppTheme.textDark,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                // Equipment Name
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    hintText: 'Equipment Name',
                    prefixIcon: Icon(Icons.info, color: AppTheme.primaryGreen),
                  ),
                ),
                const SizedBox(height: 16),

                // Price
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: 'Price per Day (₹)',
                    prefixIcon: Icon(
                      Icons.currency_rupee,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Location
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    hintText: 'Location',
                    prefixIcon: Icon(
                      Icons.location_on,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Description
                TextField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Equipment Description',
                  ),
                ),
                const SizedBox(height: 24),

                // Add Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _addEquipment,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Equipment'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accentYellow,
                      foregroundColor: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),

          // My Equipment & Requests Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // My Equipment Section
                Text(
                  'My Equipment',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                if (AppState().equipment
                    .where((eq) => eq.ownerId == AppState().currentUser!.id)
                    .isEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: Text(
                        'No equipment added yet',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  )
                else
                  ...AppState().equipment
                      .where((eq) => eq.ownerId == AppState().currentUser!.id)
                      .map((eq) => OwnerEquipmentCard(equipment: eq))
                      .toList(),
                const SizedBox(height: 32),

                // Rental Requests Section
                Text(
                  'Rental Requests',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                if (AppState().rentalRequests
                    .where(
                      (req) =>
                          AppState().equipment
                              .firstWhere(
                                (eq) => eq.id == req.equipmentId,
                                orElse: () => Equipment(
                                  id: '',
                                  name: '',
                                  pricePerDay: 0,
                                  type: '',
                                  ownerId: '',
                                  ownerName: '',
                                  location: '',
                                  isAvailable: false,
                                  description: '',
                                  imageUrl: '',
                                ),
                              )
                              .ownerId ==
                          AppState().currentUser!.id,
                    )
                    .isEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: Text(
                        'No rental requests',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  )
                else
                  ...AppState().rentalRequests
                      .where(
                        (req) =>
                            AppState().equipment
                                .firstWhere(
                                  (eq) => eq.id == req.equipmentId,
                                  orElse: () => Equipment(
                                    id: '',
                                    name: '',
                                    pricePerDay: 0,
                                    type: '',
                                    ownerId: '',
                                    ownerName: '',
                                    location: '',
                                    isAvailable: false,
                                    description: '',
                                    imageUrl: '',
                                  ),
                                )
                                .ownerId ==
                            AppState().currentUser!.id,
                      )
                      .map(
                        (request) => RentalRequestCard(
                          request: request,
                          onAccept: () => _acceptRequest(request),
                          onReject: () => _rejectRequest(request),
                        ),
                      )
                      .toList(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: TabBar(
        controller: _tabController,
        tabs: const [
          Tab(text: 'Add Equipment', icon: Icon(Icons.add_circle)),
          Tab(text: 'Requests', icon: Icon(Icons.assignment_ind)),
        ],
      ),
    );
  }
}

class OwnerEquipmentCard extends StatelessWidget {
  final Equipment equipment;

  const OwnerEquipmentCard({super.key, required this.equipment});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    equipment.name,
                    style: Theme.of(context).textTheme.titleLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: equipment.isAvailable
                        ? AppTheme.successGreen.withOpacity(0.2)
                        : AppTheme.warningOrange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    equipment.isAvailable ? 'Available' : 'Unavailable',
                    style: TextStyle(
                      color: equipment.isAvailable
                          ? AppTheme.successGreen
                          : AppTheme.warningOrange,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              equipment.type.replaceFirst(
                equipment.type[0],
                equipment.type[0].toUpperCase(),
              ),
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppTheme.textLight),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Price',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹${equipment.pricePerDay}/day',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.successGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Location',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      equipment.location,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
            if (equipment.description.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                equipment.description,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class RentalRequestCard extends StatelessWidget {
  final RentalRequest request;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const RentalRequestCard({
    super.key,
    required this.request,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    final equipment = AppState().equipment.firstWhere(
      (eq) => eq.id == request.equipmentId,
      orElse: () => Equipment(
        id: '',
        name: 'Unknown Equipment',
        pricePerDay: 0,
        type: '',
        ownerId: '',
        ownerName: '',
        location: '',
        isAvailable: false,
        description: '',
        imageUrl: '',
      ),
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        equipment.name,
                        style: Theme.of(context).textTheme.titleLarge,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'by ${request.renterName}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: request.status == 'pending'
                        ? Colors.amber.withOpacity(0.2)
                        : request.status == 'approved'
                        ? AppTheme.successGreen.withOpacity(0.2)
                        : Colors.red.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    request.status.replaceFirst(
                      request.status[0],
                      request.status[0].toUpperCase(),
                    ),
                    style: TextStyle(
                      color: request.status == 'pending'
                          ? Colors.amber[700]
                          : request.status == 'approved'
                          ? AppTheme.successGreen
                          : Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.phone, size: 16, color: AppTheme.textLight),
                const SizedBox(width: 8),
                Text(
                  request.renterPhone,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Dates: ${request.startDate.day}/${request.startDate.month} - ${request.endDate.day}/${request.endDate.month}',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppTheme.textLight),
            ),
            const SizedBox(height: 16),
            if (request.status == 'pending')
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onReject,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                      ),
                      child: const Text('Reject'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onAccept,
                      child: const Text('Accept'),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
