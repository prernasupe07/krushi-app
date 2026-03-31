import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../models/app_state.dart';
import '../localization/locale_provider.dart';
import 'login_screen.dart';
import 'equipment_rental_screen.dart';

class WorkerDashboard extends StatefulWidget {
  const WorkerDashboard({super.key});

  @override
  State<WorkerDashboard> createState() => _WorkerDashboardState();
}

class _WorkerDashboardState extends State<WorkerDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String selectedFilter = 'All';
  final List<String> filters = ['All', 'Plowing', 'Sowing', 'Harvesting', 'Maintenance'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Job> getFilteredJobs() {
    if (selectedFilter == 'All') {
      return AppState().jobs;
    }
    return AppState().jobs.where((job) => job.jobType == selectedFilter.toLowerCase()).toList();
  }

  void _applyForJob(Job job) {
    final application = JobApplication(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      jobId: job.id,
      workerId: AppState().currentUser!.id,
      workerName: AppState().currentUser!.name,
      workerPhone: AppState().currentUser!.phone,
      status: 'pending',
      appliedDate: DateTime.now(),
    );

    setState(() {
      AppState().jobApplications.add(application);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Applied successfully!'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
  }

  bool hasApplied(String jobId) {
    return AppState().jobApplications.any(
          (app) =>
              app.jobId == jobId &&
              app.workerId == AppState().currentUser!.id,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Worker Dashboard'),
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
          // Available Jobs Tab
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                Container(
                  padding: const EdgeInsets.all(16),
                  color: AppTheme.primaryGreen.withOpacity(0.05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome, ${AppState().currentUser!.name}',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: AppTheme.primaryGreen,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Browse available jobs and apply to work',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

                // Filter Section
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Filter by Job Type',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: filters.map((filter) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                label: Text(filter),
                                selected: selectedFilter == filter,
                                onSelected: (selected) {
                                  setState(() {
                                    selectedFilter = filter;
                                  });
                                },
                                selectedColor: AppTheme.primaryGreen,
                                labelStyle: TextStyle(
                                  color: selectedFilter == filter
                                      ? Colors.white
                                      : AppTheme.textDark,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),

                // Jobs List
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      if (getFilteredJobs().isEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Center(
                            child: Column(
                              children: [
                                Icon(
                                  Icons.work_outline,
                                  size: 64,
                                  color: AppTheme.textLight.withOpacity(0.5),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No jobs available',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        ...getFilteredJobs()
                            .map((job) => AvailableJobCard(
                                  job: job,
                                  isApplied: hasApplied(job.id),
                                  onApply: () => _applyForJob(job),
                                ))
                            .toList(),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),

          // Equipment Tab
          const EquipmentRentalScreen(),
        ],
      ),
      bottomNavigationBar: TabBar(
        controller: _tabController,
        tabs: const [
          Tab(text: 'Jobs', icon: Icon(Icons.work)),
          Tab(text: 'Equipment', icon: Icon(Icons.agriculture)),
        ],
      ),
    );
  }
}

class AvailableJobCard extends StatefulWidget {
  final Job job;
  final bool isApplied;
  final VoidCallback onApply;

  const AvailableJobCard({
    super.key,
    required this.job,
    required this.isApplied,
    required this.onApply,
  });

  @override
  State<AvailableJobCard> createState() => _AvailableJobCardState();
}

class _AvailableJobCardState extends State<AvailableJobCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _elevationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _elevationAnimation = Tween<double>(begin: 2, end: 8).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _animationController.forward(),
      onExit: (_) => _animationController.reverse(),
      child: AnimatedBuilder(
        animation: _elevationAnimation,
        builder: (context, child) {
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: _elevationAnimation.value,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.lightGreen.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.work,
                          color: AppTheme.primaryGreen,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.job.title,
                              style: Theme.of(context).textTheme.titleLarge,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'by ${widget.job.farmerName}',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppTheme.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Location
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 18,
                        color: AppTheme.textLight,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.job.location,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Wage
                  Row(
                    children: [
                      Icon(
                        Icons.currency_rupee,
                        size: 18,
                        color: AppTheme.successGreen,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '₹${widget.job.wage} per day',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.successGreen,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Job Type Badge
                  Wrap(
                    spacing: 8,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.lightGreen.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          widget.job.jobType.replaceFirst(
                            widget.job.jobType[0],
                            widget.job.jobType[0].toUpperCase(),
                          ),
                          style: const TextStyle(
                            color: AppTheme.primaryGreen,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Description
                  Text(
                    widget.job.description,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),

                  // Apply Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: widget.isApplied ? null : widget.onApply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.isApplied
                            ? AppTheme.textLight
                            : AppTheme.accentYellow,
                        foregroundColor: widget.isApplied
                            ? Colors.white
                            : AppTheme.primaryGreen,
                        disabledBackgroundColor: AppTheme.textLight,
                      ),
                      child: Text(
                        widget.isApplied ? 'Already Applied' : 'Apply Now',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
