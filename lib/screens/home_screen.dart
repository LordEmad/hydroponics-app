import 'package:flutter/material.dart';
import '../widgets/sensor_card.dart';
import '../widgets/control_card.dart';
import '../services/blynk_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final BlynkService _blynkService = BlynkService();

  // Sample data - Replace with actual Blynk data
  double temperature = 24.5;
  double humidity = 65.0;
  double phLevel = 6.8;
  double waterLevel = 80.0;
  bool pumpStatus = false;
  bool lightStatus = true;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
    // Auto-refresh every 5 seconds
    Future.delayed(Duration.zero, () {
      _startAutoRefresh();
    });
  }

  void _startAutoRefresh() {
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        _loadData();
        _startAutoRefresh();
      }
    });
  }

  Future<void> _loadData() async {
    setState(() {
      isLoading = true;
    });

    // TODO: Fetch actual data from Blynk
    // Example:
    // temperature = await _blynkService.getVirtualPin('V0');
    // humidity = await _blynkService.getVirtualPin('V1');
    // phLevel = await _blynkService.getVirtualPin('V2');
    // waterLevel = await _blynkService.getVirtualPin('V3');
    // pumpStatus = await _blynkService.getVirtualPin('V4') == 1;
    // lightStatus = await _blynkService.getVirtualPin('V5') == 1;

    // Simulate data loading
    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      isLoading = false;
    });
  }

  Future<void> _toggleControl(String controlName, bool value) async {
    // TODO: Send control command to Blynk
    // Example:
    // if (controlName == 'pump') {
    //   await _blynkService.setVirtualPin('V4', value ? 1 : 0);
    // } else if (controlName == 'light') {
    //   await _blynkService.setVirtualPin('V5', value ? 1 : 0);
    // }

    setState(() {
      if (controlName == 'pump') {
        pumpStatus = value;
      } else if (controlName == 'light') {
        lightStatus = value;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${controlName.toUpperCase()} turned ${value ? "ON" : "OFF"}'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFF2ECC71),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Hydroponic Farm'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Navigate to notifications
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications feature coming soon')),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              // TODO: Navigate to settings
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings feature coming soon')),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadData,
        color: const Color(0xFF2ECC71),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF2ECC71), Color(0xFF27AE60)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF2ECC71).withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Welcome Back! 👋',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Your farm is looking healthy',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.eco,
                        size: 50,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Sensor Readings Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Sensor Readings',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _loadData,
                      icon: const Icon(Icons.refresh, size: 18),
                      label: const Text('Refresh'),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF2ECC71),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                if (isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: CircularProgressIndicator(
                        color: Color(0xFF2ECC71),
                      ),
                    ),
                  )
                else
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: SensorCard(
                              title: 'Temperature',
                              value: '${temperature.toStringAsFixed(1)}°C',
                              icon: Icons.thermostat_outlined,
                              color: Colors.orange,
                              isNormal: temperature >= 20 && temperature <= 28,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SensorCard(
                              title: 'Humidity',
                              value: '${humidity.toStringAsFixed(0)}%',
                              icon: Icons.water_drop_outlined,
                              color: Colors.blue,
                              isNormal: humidity >= 60 && humidity <= 80,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: SensorCard(
                              title: 'pH Level',
                              value: phLevel.toStringAsFixed(1),
                              icon: Icons.science_outlined,
                              color: Colors.purple,
                              isNormal: phLevel >= 5.5 && phLevel <= 7.0,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SensorCard(
                              title: 'Water Level',
                              value: '${waterLevel.toStringAsFixed(0)}%',
                              icon: Icons.waves_outlined,
                              color: Colors.cyan,
                              isNormal: waterLevel >= 50,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                const SizedBox(height: 24),

                // Controls Section
                const Text(
                  'Controls',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),

                ControlCard(
                  title: 'Water Pump',
                  icon: Icons.water,
                  isOn: pumpStatus,
                  onChanged: (value) => _toggleControl('pump', value),
                ),
                const SizedBox(height: 12),

                ControlCard(
                  title: 'Grow Lights',
                  icon: Icons.lightbulb_outline,
                  isOn: lightStatus,
                  onChanged: (value) => _toggleControl('light', value),
                ),

                const SizedBox(height: 24),

                // Quick Stats
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Quick Stats',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildStatRow('System Status', 'Online', Colors.green),
                      const Divider(height: 24),
                      _buildStatRow('Last Updated', 'Just now', Colors.grey),
                      const Divider(height: 24),
                      _buildStatRow('Active Alerts', '0', Colors.green),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF2ECC71),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'Analytics',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          if (index != 0) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Feature coming soon')),
            );
          }
        },
      ),
    );
  }

  Widget _buildStatRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
