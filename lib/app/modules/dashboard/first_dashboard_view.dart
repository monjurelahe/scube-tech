import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dashboard_controller.dart';

class FirstDashboardView extends StatelessWidget {
  const FirstDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());

    return Scaffold(
      backgroundColor: const Color(0xFFF3F7FA),
      appBar: _buildAppBar("1st Page"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildNavigateButton("2nd Page Navigate"),
            const SizedBox(height: 10),
            _buildTopStatsGrid(),
            const SizedBox(height: 10),
            _buildWeatherSlider(controller),
            const SizedBox(height: 10),
            _buildDataTable(),
            const SizedBox(height: 10),
            _buildModuleInfoBanner(),
            const SizedBox(height: 10),
            _buildCapacityGrid(),
            const SizedBox(height: 10),
            _buildLTSection("LT_01"),
            const SizedBox(height: 10),
            _buildLTSection("LT_01"),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(String title) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: const Icon(Icons.arrow_back, color: Color(0xFF1A237E)),
      title: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF1A237E),
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      actions: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none,
                color: Color(0xFF1A237E),
              ),
            ),
            const Positioned(
              right: 12,
              top: 12,
              child: CircleAvatar(radius: 4, backgroundColor: Colors.red),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNavigateButton(String text) {
    return Container(
      width: double.infinity,
      height: 35,
      decoration: BoxDecoration(
        color: const Color(0xFF00B8D4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildTopStatsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      childAspectRatio: 1.5,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      children: [
        _statCard(
          "10000 kW",
          "Live AC Power",
          "assets/icons/plug.png",
          Colors.pinkAccent,
        ),
        _statCard(
          "82.58 %",
          "Plant Generation",
          "assets/icons/plant.png",
          Colors.teal,
        ),
        _statCard(
          "85.61 %",
          "Live PR",
          "assets/icons/percentage.png",
          Colors.indigo,
        ),
        _statCard(
          "27.58 %",
          "Cumulative PR",
          "assets/icons/chart.png",
          Colors.blue,
        ),
        _statCard(
          "10000 ৳",
          "Return PV (Till Today)",
          "assets/icons/plug.png",
          Colors.orange,
        ),
        _statCard(
          "10000 kWh",
          "Total Energy",
          "assets/icons/energy.png",
          Colors.purple,
        ),
      ],
    );
  }

  Widget _statCard(String val, String label, String assetPath, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            assetPath,
            width: 24,
            height: 24,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.image_not_supported, color: color, size: 24),
          ),
          const SizedBox(height: 4),
          Text(
            val,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 8, color: Colors.grey),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherSlider(DashboardController controller) {
    return SizedBox(
      height: 110,
      child: PageView.builder(
        itemCount: controller.weatherData.length,
        onPageChanged: controller.updateWeatherIndex,
        itemBuilder: (context, index) {
          final data = controller.weatherData[index];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF64B5F6), Color(0xFFBA68C8)],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['temp'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      "Module\nTemperature",
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ],
                ),
                Image.asset(
                  'assets/images/scale.png',
                  height: 60,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.thermostat,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      data['wind'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const Text(
                      "Wind Speed & Direction",
                      style: TextStyle(color: Colors.white, fontSize: 8),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data['irr'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const Text(
                      "Effective Irradiation",
                      style: TextStyle(color: Colors.white, fontSize: 8),
                    ),
                  ],
                ),
                Image.asset(
                  data['icon'],
                  width: 40,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.wb_sunny, color: Colors.white, size: 40),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDataTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(flex: 3, child: SizedBox()),
              Expanded(
                child: Text(
                  "Yesterday's",
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ),
              Expanded(
                child: Text(
                  "Today's",
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ),
            ],
          ),
          const Divider(),
          _dataRow("AC Max Power", "1636.50 kW", "2121.88 kW"),
          _dataRow("Net Energy", "6439.16 kWh", "4875.77 kWh"),
          _dataRow("Specific Yield", "1.25 kWh/kWp", "0.94 kWh/kWp"),
          _dataRow("Net Energy", "6439.16 kWh", "4875.77 kWh"),
          _dataRow("Specific Yield", "1.25 kWh/kWp", "0.94 kWh/kWp"),
        ],
      ),
    );
  }

  Widget _dataRow(String title, String v1, String v2) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ),
          Expanded(
            child: Text(
              v1,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              v2,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleInfoBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/icons/solar_cell.png',
            width: 20,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.solar_power, color: Colors.blue, size: 20),
          ),
          const SizedBox(width: 8),
          const Text(
            "Total Num of PV Module : ",
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
          const Text(
            "6372 pcs. (585 Wp each)",
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildCapacityGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 3.2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        _capacityCard(
          "Total AC Capacity",
          "3000 KW",
          "assets/images/acpower.png",
        ),
        _capacityCard("Total DC Capacity", "3.727 MWp", "assets/icons/dc.png"),
        _capacityCard(
          "Date of Commissioning",
          "17/07/2024",
          "assets/images/calender.png",
        ),
        _capacityCard("Number of Inverter", "30", "assets/icons/inverter.png"),
        _capacityCard(
          "Total AC Capacity",
          "3000 KW",
          "assets/images/acpower.png",
        ),
        _capacityCard("Total DC Capacity", "3.727 MWp", "assets/icons/dc.png"),
      ],
    );
  }

  Widget _capacityCard(String label, String val, String assetPath) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Image.asset(
            assetPath,
            width: 24,
            height: 24,
            color: Colors.blue,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.image_not_supported,
              color: Colors.blue,
              size: 24,
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 8, color: Colors.grey),
              ),
              Text(
                val,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLTSection(String title) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const Row(
                children: [
                  Icon(Icons.bolt, color: Colors.blue, size: 14),
                  Text(
                    "495.505 kWp / 440 kW",
                    style: TextStyle(color: Colors.blue, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
          const Divider(),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 2.2,
            children: [
              _ltTile("Lifetime Energy", "352.96 MWh", Icons.flash_on),
              _ltTile("Today Energy", "273.69 kWh", Icons.hourglass_empty),
              _ltTile("Prev. Meter Energy", "0.00 MWh", Icons.speed),
              _ltTile("Live Power", "352.96 MWh", Icons.bolt),
            ],
          ),
        ],
      ),
    );
  }

  Widget _ltTile(String label, String val, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(icon, color: Colors.blue, size: 16),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 8, color: Colors.grey),
            ),
            Text(
              val,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}
