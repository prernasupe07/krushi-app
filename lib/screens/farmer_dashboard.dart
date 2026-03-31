import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../models/app_state.dart';
import '../localization/app_localizations.dart';
import '../localization/locale_provider.dart';
import 'language_selection_screen.dart';
import 'login_screen.dart';
import 'equipment_rental_screen.dart';

class FarmerDashboard extends StatefulWidget {
  const FarmerDashboard({super.key});

  @override
  State<FarmerDashboard> createState() => _FarmerDashboardState();
}

class _FarmerDashboardState extends State<FarmerDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late LocaleProvider localeProvider;
  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController wageController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String selectedJobType = 'Plowing';
  final jobTypes = ['Plowing', 'Sowing', 'Harvesting', 'Maintenance'];
  bool isVoiceMode = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    localeProvider = LocaleProvider();
    localeProvider.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    localeProvider.removeListener(() {});
    _tabController.dispose();
    jobTitleController.dispose();
    locationController.dispose();
    wageController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _postJob() {
    if (jobTitleController.text.isEmpty ||
        locationController.text.isEmpty ||
        wageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    final newJob = Job(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: jobTitleController.text,
      location: locationController.text,
      wage: double.parse(wageController.text),
      farmerId: AppState().currentUser!.id,
      farmerName: AppState().currentUser!.name,
      description: descriptionController.text,
      jobType: selectedJobType.toLowerCase(),
      postedDate: DateTime.now(),
    );

    setState(() {
      AppState().jobs.add(newJob);
      jobTitleController.clear();
      locationController.clear();
      wageController.clear();
      descriptionController.clear();
      selectedJobType = 'Plowing';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Job posted successfully!'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = localeProvider.currentLanguage;
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.getText('post_job', lang)),
        elevation: 2,
        backgroundColor: AppTheme.primaryGreen,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: AppLocalizations.getText('post_job', lang)),
            Tab(text: AppLocalizations.getText('my_jobs', lang)),
            Tab(text: AppLocalizations.getText('equipment', lang)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LanguageSelectionScreen(
                        onLanguageChanged: () {
                          setState(() {});
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.accentYellow,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    AppLocalizations.languageNames[lang] ?? 'EN',
                    style: const TextStyle(
                      color: AppTheme.primaryGreen,
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
            ),
          ),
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
          // Post Job Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.getText('post_a_new_job', lang),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),

                // Job Type Selection
                Text(
                  AppLocalizations.getText('select_job_type', lang),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: jobTypes.map((type) {
                    return FilterChip(
                      label: Text(type),
                      selected: selectedJobType == type,
                      onSelected: (selected) {
                        setState(() {
                          selectedJobType = type;
                        });
                      },
                      selectedColor: AppTheme.primaryGreen,
                      labelStyle: TextStyle(
                        color: selectedJobType == type
                            ? Colors.white
                            : AppTheme.textDark,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                // Job Title
                TextField(
                  controller: jobTitleController,
                  decoration: InputDecoration(
                    hintText: AppLocalizations.getText('job_title', lang),
                    prefixIcon: const Icon(
                      Icons.title,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Location
                TextField(
                  controller: locationController,
                  decoration: InputDecoration(
                    hintText: AppLocalizations.getText('location', lang),
                    prefixIcon: const Icon(
                      Icons.location_on,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Wage
                TextField(
                  controller: wageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: AppLocalizations.getText('wage', lang),
                    prefixIcon: const Icon(
                      Icons.currency_rupee,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Description
                TextField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: AppLocalizations.getText('description', lang),
                  ),
                ),
                const SizedBox(height: 24),

                // Voice Input Button (Highlighted Feature)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.accentYellow, AppTheme.lightYellow],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.accentYellow.withOpacity(0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          isVoiceMode = !isVoiceMode;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              isVoiceMode
                                  ? 'Voice input active'
                                  : 'Voice input deactivated',
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.mic,
                              color: AppTheme.primaryGreen,
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              isVoiceMode
                                  ? 'Voice Input Active'
                                  : 'Use Voice Input',
                              style: TextStyle(
                                color: AppTheme.primaryGreen,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Post Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _postJob,
                    icon: const Icon(Icons.send),
                    label: const Text('Post Job'),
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

          // My Jobs Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Posted Jobs',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                if (AppState().jobs
                    .where((job) => job.farmerId == AppState().currentUser!.id)
                    .isEmpty)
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
                            'No jobs posted yet',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...AppState().jobs
                      .where(
                        (job) => job.farmerId == AppState().currentUser!.id,
                      )
                      .map((job) => JobCard(job: job))
                      .toList(),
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
          Tab(text: 'Post Job', icon: Icon(Icons.add_circle)),
          Tab(text: 'My Jobs', icon: Icon(Icons.assignment)),
          Tab(text: 'Equipment', icon: Icon(Icons.agriculture)),
        ],
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final Job job;

  const JobCard({super.key, required this.job});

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
                    job.title,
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
                    color: AppTheme.lightGreen.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    job.jobType.replaceFirst(
                      job.jobType[0],
                      job.jobType[0].toUpperCase(),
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
            Row(
              children: [
                Icon(Icons.location_on, size: 18, color: AppTheme.textLight),
                const SizedBox(width: 8),
                Text(
                  job.location,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.currency_rupee,
                  size: 18,
                  color: AppTheme.successGreen,
                ),
                const SizedBox(width: 4),
                Text(
                  '${job.wage} per day',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.successGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              job.description,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Posted ${_timeAgo(job.postedDate)}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppTheme.textLight),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: job.isActive
                        ? AppTheme.successGreen
                        : AppTheme.warningOrange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    job.isActive ? 'Active' : 'Inactive',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _timeAgo(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);
    if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inMinutes} minutes ago';
    }
  }
}
