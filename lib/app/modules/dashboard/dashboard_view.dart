import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scube_tech/app/core/const.dart';
import 'dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());

    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Obx(
          () => Text(
            controller.selectedTabIndex.value == 0 ? "1st Page" : "2nd Page",
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Stack(
              children: [
                const Icon(
                  Icons.notifications_outlined,
                  color: Colors.black,
                  size: 28,
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Obx(
        () => controller.selectedTabIndex.value == 0
            ? _buildFirstPage(controller)
            : _buildSecondPage(controller),
      ),
    );
  }

  Widget _buildFirstPage(DashboardController controller) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Navigation Button
        GestureDetector(
          onTap: () => controller.selectedTabIndex.value = 1,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.navCyan,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "2nd Page Navigate",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.chevron_right, color: Colors.white),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Stats Grid - 3x2
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.4,
          children: [
            _buildStatCard(
              "10000 kW",
              "Live AC Power",
              "assets/icons/plug.png",
              Colors.green,
            ),
            _buildStatCard(
              "82.58 %",
              "Plant Generation",
              "assets/icons/plant.png",
              const Color(0xFF00BCD4),
            ),
            _buildStatCard(
              "85.61 %",
              "Live PR",
              "assets/icons/percentage.png",
              const Color(0xFF9C27B0),
            ),
            _buildStatCard(
              "27.58 %",
              "Cumulative PR",
              "assets/icons/chart.png",
              const Color(0xFF2196F3),
            ),
            _buildStatCard(
              "10000 ₹",
              "Return PV\n(Till Today)",
              "assets/icons/taka.png",
              const Color(0xFFFF9800),
            ),
            _buildStatCard(
              "10000 kWh",
              "Total Energy",
              "assets/icons/energy.png",
              const Color(0xFF9C27B0),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Weather Card
        _buildWeatherCard(),
        const SizedBox(height: 16),

        // Data Comparison Table
        _buildDataTable(),
        const SizedBox(height: 16),

        // PV Module Info
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Image.asset(
                'assets/icons/solar_cell.png',
                width: 24,
                height: 24,
                color: AppColors.primaryBlue,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.solar_power,
                  size: 24,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  "Total Num of PV Module  :  6372 pcs. (585 Wp each)",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Capacity Cards Grid
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2.2,
          children: [
            _buildInfoCard(
              "Total AC Capacity",
              "3000 KW",
              "assets/images/acpower.png",
            ),
            _buildInfoCard(
              "Total DC Capacity",
              "3.727 MWp",
              "assets/icons/dc.png",
            ),
            _buildInfoCard(
              "Date of Commissioning",
              "17/07/2024",
              "assets/images/calender.png",
            ),
            _buildInfoCard(
              "Number of Inverter",
              "30",
              "assets/icons/inverter.png",
            ),
            _buildInfoCard(
              "Total AC Capacity",
              "3000 KW",
              "assets/images/acpower.png",
            ),
            _buildInfoCard(
              "Total DC Capacity",
              "3.727 MWp",
              "assets/icons/dc.png",
            ),
          ],
        ),
        const SizedBox(height: 16),

        // LT_01 Sections
        _buildLTSection("LT_01", "495.505 kWp / 440 kW"),
        const SizedBox(height: 12),
        _buildLTSection("LT_01", "495.505 kWp / 440 kW"),
      ],
    );
  }

  Widget _buildStatCard(
    String value,
    String label,
    String assetPath,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            assetPath,
            width: 24,
            height: 24,
            color: color,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.image_not_supported, size: 24, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 9, color: Colors.grey),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Left side - Temperature
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "17°C",
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Module\nTemperature",
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 20),
                  // Thermometer
                  CustomPaint(
                    size: const Size(30, 100),
                    painter: ThermometerPainter(),
                  ),
                ],
              ),
            ),
          ),
          // Right side - Wind & Irradiation
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B7FFF), Color(0xFFB67FFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "26 MPH / NW",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Wind Speed & Direction",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                      // Weather icon
                      Image.asset(
                        'assets/images/windsun.png',
                        width: 60,
                        height: 60,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.wb_sunny,
                              color: Colors.white,
                              size: 60,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "15.20 w/m²",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Effective Irradiation",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataTable() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Header
          const Row(
            children: [
              Expanded(flex: 2, child: Text("")),
              Expanded(
                child: Text(
                  "Yesterday's Data",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                child: Text(
                  "Today's Data",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          // Rows
          _buildTableRow("AC Max Power", "1636.50 kW", "2121.88 kW"),
          _buildTableRow("Net Energy", "6439.16 kWh", "4875.77 kWh"),
          _buildTableRow("Specific Yield", "1.25 kWh/kWp", "0.94 kWh/kWp"),
          _buildTableRow("Net Energy", "6439.16 kWh", "4875.77 kWh"),
          _buildTableRow("Specific Yield", "1.25 kWh/kWp", "0.94 kWh/kWp"),
        ],
      ),
    );
  }

  Widget _buildTableRow(String label, String yesterday, String today) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: const TextStyle(fontSize: 12)),
          ),
          Expanded(
            child: Text(
              yesterday,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              today,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String value, String assetPath) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(
            assetPath,
            width: 24,
            height: 24,
            color: AppColors.primaryBlue,
            errorBuilder: (context, error, stackTrace) => Icon(
              Icons.info_outline,
              size: 24,
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLTSection(String title, String capacity) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.energy_savings_leaf,
                    color: AppColors.primaryBlue,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    capacity,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildLTDataItem(
                  "assets/icons/energy.png",
                  "Lifetime Energy",
                  "352.96 MWh",
                  const Color(0xFF2196F3),
                ),
              ),
              Expanded(
                child: _buildLTDataItem(
                  "assets/images/sun.png",
                  "Today Energy",
                  "273.69 kWh",
                  const Color(0xFFFFC107),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildLTDataItem(
                  "assets/icons/posneg.png",
                  "Prev. Meter Energy",
                  "0.00 MWh",
                  const Color(0xFFFF9800),
                ),
              ),
              Expanded(
                child: _buildLTDataItem(
                  "assets/icons/plug.png",
                  "Live Power",
                  "352.96 MWh",
                  const Color(0xFF9C27B0),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLTDataItem(
    String assetPath,
    String label,
    String value,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(
              assetPath,
              width: 20,
              height: 20,
              color: color,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.analytics, size: 20, color: color),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecondPage(DashboardController controller) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Navigation Button
        GestureDetector(
          onTap: () => controller.selectedTabIndex.value = 0,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.navCyan,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "1st Page Navigate",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.chevron_right, color: Colors.white),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Tab Container
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // Tabs
              Container(
                decoration: BoxDecoration(
                  color: AppColors.bgGrey,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(child: _buildTab("Summery", 0, controller)),
                    Expanded(child: _buildTab("SLD", 1, controller)),
                    Expanded(child: _buildTab("Data", 2, controller)),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Content
              const Text(
                "Electricity",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),

              // Circular Progress
              SizedBox(
                width: 200,
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: CircularProgressIndicator(
                        value: 0.7,
                        strokeWidth: 24,
                        backgroundColor: const Color(0xFFD6EEFF),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primaryBlue,
                        ),
                      ),
                    ),
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Total Power",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "5.53 kw",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Source / Load Toggle
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildToggleButton("Source", true, controller),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildToggleButton("Load", false, controller),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Data Cards
              _buildDataCard(
                "Data View",
                "(Active)",
                "55505.63",
                "58805.63",
                Colors.lightBlue,
                "assets/icons/solar.png",
                true,
              ),
              _buildDataCard(
                "Data Type 2",
                "(Active)",
                "55505.63",
                "58805.63",
                Colors.orange,
                "assets/icons/energy.png",
                true,
              ),
              _buildDataCard(
                "Data Type 3",
                "(Inactive)",
                "55505.63",
                "58805.63",
                Colors.lightBlue,
                "assets/icons/tower.png",
                false,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Bottom Navigation Cards
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2.5,
          children: [
            _buildBottomNavCard(
              "Analysis Pro",
              "assets/icons/chart.png",
              const Color(0xFFE91E63),
            ),
            _buildBottomNavCard(
              "G. Generator",
              "assets/icons/generator.png",
              const Color(0xFFFF9800),
            ),
            _buildBottomNavCard(
              "Plant Summary",
              "assets/icons/plant.png",
              const Color(0xFFFFC107),
            ),
            _buildBottomNavCard(
              "Natural Gas",
              "assets/icons/fire.png",
              const Color(0xFFE91E63),
            ),
            _buildBottomNavCard(
              "D. Generator",
              "assets/icons/generator.png",
              const Color(0xFFFF9800),
            ),
            _buildBottomNavCard(
              "Water Process",
              "assets/icons/tap.png",
              const Color(0xFF2196F3),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTab(String title, int index, DashboardController controller) {
    return Obx(() {
      final isActive = controller.weatherIndex.value == index;
      return GestureDetector(
        onTap: () => controller.weatherIndex.value = index,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    });
  }

  Widget _buildToggleButton(
    String title,
    bool isSource,
    DashboardController controller,
  ) {
    return Obx(() {
      final isActive = controller.isSourceSelected.value == isSource;
      return GestureDetector(
        onTap: () => controller.isSourceSelected.value = isSource,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryBlue : const Color(0xFFE8E8E8),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.black54,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      );
    });
  }

  Widget _buildDataCard(
    String title,
    String status,
    String data1,
    String data2,
    Color color,
    String assetPath,
    bool isActive,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12, left: 16, right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(
              assetPath,
              width: 32,
              height: 32,
              color: color,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.dashboard, size: 32, color: color),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      status,
                      style: TextStyle(
                        fontSize: 12,
                        color: isActive ? Colors.cyan : Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  "Data 1    :  $data1",
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  "Data 2    :  $data2",
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildBottomNavCard(String title, String assetPath, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(
              assetPath,
              width: 24,
              height: 24,
              color: color,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.apps, size: 24, color: color),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for thermometer
class ThermometerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.fill;

    // Draw thermometer tube
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width / 2 - 5, 0, 10, size.height * 0.7),
        const Radius.circular(5),
      ),
      paint,
    );

    // Draw thermometer bulb
    canvas.drawCircle(Offset(size.width / 2, size.height * 0.85), 15, paint);

    // Draw red fill
    paint.color = Colors.red;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width / 2 - 4,
          size.height * 0.5,
          8,
          size.height * 0.2,
        ),
        const Radius.circular(4),
      ),
      paint,
    );
    canvas.drawCircle(Offset(size.width / 2, size.height * 0.85), 12, paint);

    // Draw temperature markings
    paint.color = Colors.grey.shade600;
    paint.strokeWidth = 1;
    for (int i = 0; i < 5; i++) {
      final y = size.height * 0.1 + (i * size.height * 0.12);
      canvas.drawLine(
        Offset(size.width / 2 + 5, y),
        Offset(size.width / 2 + 10, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
