
import 'package:employee_attendance_app/Features/home/data/model/user.dart';
import 'package:employee_attendance_app/Features/home/data/repositories/home_repository.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/home_bottom_navigation_bar.dart';
import 'package:employee_attendance_app/Features/home/presentation/views/widgets/home_screen_body.dart';
import 'package:employee_attendance_app/core/utils/location_service.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with WidgetsBindingObserver {
  int currentIndex = 0;
  bool isUserDataLoaded = false;

  final HomeRepository _homeRepository = HomeRepository();

 @override
void initState() {
  super.initState();

  WidgetsBinding.instance.addObserver(this);

  startLocationService(requestIfNeeded: true);
  loadUserData();
}

  Future<void> loadUserData() async {
  try {
    final employeeDocumentId = await _homeRepository.getEmployeeDocumentId(
      User.employeeId,
    );

    if (!mounted) return;

   if (employeeDocumentId == null || !mounted) return;

    User.id = employeeDocumentId;

    final data = await _homeRepository.getEmployeeData(employeeDocumentId);

    if (!mounted) return;
if (data == null) return;

    setState(() {
      User.canEdit = data['canEdit'] ?? true;
      User.firstName = data['firstName'] ?? '';
      User.lastName = data['lastName'] ?? '';
      User.birthDate = data['birthDate'] ?? '';
      User.address = data['address'] ?? '';
      User.profilePicLink = data['profilePic'] ?? '';

      isUserDataLoaded = true;
    });
  } catch (e) {
    debugPrint('Error loading user data: $e');
     if (!mounted) return;

  setState(() {
    isUserDataLoaded = true;
  });
  }
}

  Future<void> startLocationService({
  bool requestIfNeeded = false,
}) async {
  final locationService = LocationService();

  final isEnabled = await locationService.initialize(
    requestIfNeeded: requestIfNeeded,
  );

  if (!isEnabled) return;

  final latitude = await locationService.getLatitude();
  final longitude = await locationService.getLongitude();

  if (!mounted || latitude == null || longitude == null) return;

  setState(() {
    User.lat = latitude;
    User.long = longitude;
  });
}
  @override
void didChangeAppLifecycleState(AppLifecycleState state) {
  if (state == AppLifecycleState.resumed) {
    startLocationService();
  }
}
 @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isUserDataLoaded
    ? HomeScreenBody(currentIndex: currentIndex)
    : const Center(
        child: CircularProgressIndicator(),
      ),
      bottomNavigationBar: HomeBottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
