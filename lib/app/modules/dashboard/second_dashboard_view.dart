import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dashboard_controller.dart';

class SecondDashboardView extends StatelessWidget {
  const SecondDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());

    return Scaffold(
      backgroundColor: const Color(0xFFF3F7FA),
      appBar: _buildAppBar("2nd Page"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildNavigateButton("1st Page Navigate"),
            const SizedBox(height: 16),
            _buildMainCard(controller),
            const SizedBox(height: 16),
            _buildBottomGrid(),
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
      height: 45,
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

  Widget _buildMainCard(DashboardController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildTabBar(controller),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0),
            child: Text(
              "Electricity",
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
          const Divider(indent: 20, endIndent: 20),
          _buildCircularGauge(),
          const SizedBox(height: 16),
          _buildSourceToggle(controller),
          const SizedBox(height: 20),
          _buildDataList(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildTabBar(DashboardController controller) {
    final tabs = ["Summery", "SLD", "Data"];
    return Obx(
      () => Row(
        children: List.generate(tabs.length, (index) {
          bool isSelected = controller.selectedTabIndex.value == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => controller.updateTab(index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF0091EA)
                      : Colors.transparent,
                  borderRadius: index == 0
                      ? const BorderRadius.only(topLeft: Radius.circular(16))
                      : (index == 2
                            ? const BorderRadius.only(
                                topRight: Radius.circular(16),
                              )
                            : null),
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                child: Center(
                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCircularGauge() {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 180,
          height: 180,
          child: CircularProgressIndicator(
            value: 0.75,
            strokeWidth: 20,
            backgroundColor: const Color(0xFFE1F5FE),
            color: const Color(0xFF0091EA),
            strokeCap: StrokeCap.round,
          ),
        ),
        const Column(
          children: [
            Text(
              "Total Power",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            Text(
              "5.53 kw",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A237E),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSourceToggle(DashboardController controller) {
    return Obx(
      () => Container(
        width: 260,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFE1F5FE),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            _toggleBtn(
              "Source",
              controller.isSourceSelected.value,
              () => controller.toggleSource(true),
            ),
            _toggleBtn(
              "Load",
              !controller.isSourceSelected.value,
              () => controller.toggleSource(false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toggleBtn(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF0091EA) : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: active ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDataList() {
    return Column(
      children: [
        _dataCard(
          "Data View",
          "(Active)",
          Colors.blue,
          "Assets/Icons/solar_panel.png",
        ),
        _dataCard(
          "Data Type 2",
          "(Active)",
          Colors.orange,
          "Assets/Icons/battery.png",
        ),
        _dataCard(
          "Data Type 3",
          "(Inactive)",
          Colors.blue,
          "Assets/Icons/grid_icon.png",
        ),
      ],
    );
  }

  Widget _dataCard(String title, String status, Color color, String iconPath) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F8FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade100),
      ),
      child: Row(
        children: [
          Image.asset(iconPath, width: 40),
          const SizedBox(width: 12),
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
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      status,
                      style: TextStyle(
                        color: status.contains("Active")
                            ? Colors.cyan
                            : Colors.red,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Text(
                  "Data 1   : 55505.63",
                  style: TextStyle(fontSize: 12),
                ),
                const Text(
                  "Data 2   : 58805.63",
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildBottomGrid() {
    final List<Map<String, dynamic>> items = [
      {"label": "Analysis Pro", "icon": "Assets/Icons/analysis.png"},
      {"label": "G. Generator", "icon": "Assets/Icons/gen.png"},
      {"label": "Plant Summery", "icon": "Assets/Icons/plant.png"},
      {"label": "Natural Gas", "icon": "Assets/Icons/gas.png"},
      {"label": "D. Generator", "icon": "Assets/Icons/gen.png"},
      {"label": "Water Process", "icon": "Assets/Icons/water.png"},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.8,
      ),
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              Image.asset(items[index]['icon'], width: 28),
              const SizedBox(width: 12),
              Text(
                items[index]['label'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF1A237E),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
