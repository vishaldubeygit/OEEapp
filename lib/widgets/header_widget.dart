import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oee_dashboard/services/oee_service.dart';
import 'package:oee_dashboard/constants/colors.dart';
import 'package:oee_dashboard/constants/strings.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: AppColors.background,
      child: Column(
        children: [
          // Top Row: Back, Home, Title Dropdown, Bell
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: AppColors.textWhite, size: 20),
                    onPressed: () => Get.back(),
                  ),
                  IconButton(
                    icon: const Icon(Icons.home_outlined, color: AppColors.textWhite, size: 24),
                    onPressed: () {}, // Home acts as reset or stay here for now in dashboard flow
                  ),
                ],
              ),
              Row(
                children: [
                  const Text(
                    AppStrings.partialOEE,
                    style: TextStyle(color: AppColors.textWhite, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 4),
                  InkWell(
                    onTap: () {
                      _showPartialOeeBottomSheet(context);
                    },
                    child: const Icon(Icons.keyboard_arrow_down, color: AppColors.textWhite),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.notifications_none, color: AppColors.accentGreen), 
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
                color: AppColors.textWhite,
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Second Row: Operator ID (Placeholder/Implicit) and "M11-1020"
          Row(
            children: [
             Expanded(
               child: Obx(() {
                 final OEEService service = Get.find();
                 return Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     InkWell(
                       onTap: () => _showPartialOeeBottomSheet(context),
                       child: Row(
                         mainAxisSize: MainAxisSize.min,
                         children: [
                           // Made text slightly larger/lighter to match? 
                           const Text("Partial OEE", style: TextStyle(color: AppColors.textWhite, fontSize: 20, fontWeight: FontWeight.w400)), 
                           const SizedBox(width: 8),
                           const Icon(Icons.keyboard_arrow_down, color: AppColors.textWhite, size: 24),
                         ],
                       ),
                     ),
                     const SizedBox(height: 16), // Increased spacing
                     Text("Operator ID: ${service.operatorId.value}", style: TextStyle(color: AppColors.textLightGray.withOpacity(0.6), fontSize: 13)),
                     const SizedBox(height: 12), // Adjusted spacing
                     InkWell(
                       onTap: () => _showMachineSelectionBottomSheet(context),
                       child: SingleChildScrollView( // Allow scrolling if too wide
                         scrollDirection: Axis.horizontal,
                         child: Row(
                           mainAxisSize: MainAxisSize.min, // Important for wrap
                           children: [
                             Container(
                               width: 14, height: 14, // Slightly larger dot
                               decoration: const BoxDecoration(
                                 color: AppColors.accentGreen,
                                 shape: BoxShape.circle,
                               ),
                             ),
                             const SizedBox(width: 10),
                             Text(
                               service.currentMachine.value,
                               style: const TextStyle(color: AppColors.textWhite, fontSize: 22, fontWeight: FontWeight.bold),
                             ),
                             const SizedBox(width: 4), // Add space before icon
                             const Icon(Icons.keyboard_arrow_down, color: AppColors.textLightGray),
                           ],
                         ),
                       ),
                     )
                   ],
                 );
               }),
             ),
             // Live OEE Card in Header (Right side as per screenshot)
             Expanded( 
               child: Container(
                 height: 110, // Fixed height for better control or let it expand
                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), // Reduced vertical padding
                 decoration: BoxDecoration(
                   // Gradient background as per target image (Dark -> Greenish)
                   gradient: const LinearGradient(
                     colors: [Color(0xFF2B323B), Color(0xFF1E3E34)], 
                     begin: Alignment.topLeft,
                     end: Alignment.bottomRight,
                   ),
                   borderRadius: BorderRadius.circular(16),
                   border: Border.all(color: Colors.white10),
                 ),
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start, // Badge to left
                   children: [
                     // Live Badge with Blinking Effect
                     const BlinkingLiveBadge(),
                     // Centered Content
                     Expanded(
                       child: Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                            const Text("OEE - Partial", 
                              style: TextStyle(color: AppColors.textWhite, fontSize: 14, fontWeight: FontWeight.w500)
                            ),
                            const SizedBox(height: 2),
                            const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text("75.2%", style: TextStyle(color: AppColors.accentGreen, fontSize: 32, fontWeight: FontWeight.bold)),
                            ),
                         ],
                       ),
                     ),
                   ],
                 ),
               ),
             )
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Shift and Days Selector
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24),
                ),
                child: const Text(AppStrings.shift1, style: TextStyle(color: AppColors.textWhite)),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [AppColors.highlightCyan, Colors.transparent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.highlightCyan.withOpacity(0.2),
                      blurRadius: 4,
                      spreadRadius: 0,
                    )
                  ]
                ),
                padding: const EdgeInsets.all(1.5), // Simulate border width
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2630),
                    borderRadius: BorderRadius.circular(19), // Slightly less than outer
                  ),
                  child: RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(text: AppStrings.days3, style: TextStyle(color: AppColors.textWhite)),
                        WidgetSpan(child: SizedBox(width: 4)),
                        TextSpan(text: AppStrings.pro, style: TextStyle(color: AppColors.textLightGray, fontSize: 10)),
                      ]
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Text("90 Days", style: TextStyle(color: Colors.white24)),
              const SizedBox(width: 4),
              const Text(AppStrings.pro, style: TextStyle(color: Colors.white12, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  void _showPartialOeeBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.metricCardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Select OEE Type",
                style: TextStyle(color: AppColors.textWhite, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildBottomSheetOption(context, "Full OEE"),
              _buildBottomSheetOption(context, "Partial OEE", isSelected: true),
              _buildBottomSheetOption(context, "Shift OEE"),
            ],
          ),
        );
      }
    );
  }

  Widget _buildBottomSheetOption(BuildContext context, String title, {bool isSelected = false}) {
    return ListTile(
      title: Text(title, style: TextStyle(color: isSelected ? AppColors.accentGreen : AppColors.textWhite)),
      trailing: isSelected ? const Icon(Icons.check, color: AppColors.accentGreen) : null,
      onTap: () {
        Navigator.pop(context);
      },
    );
  }
  void _showMachineSelectionBottomSheet(BuildContext context) {
    final OEEService service = Get.find();
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.metricCardBackground,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Select Machine", style: TextStyle(color: AppColors.textWhite, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ...service.machineOperatorMap.keys.map((machine) => ListTile(
                title: Text(machine, style: const TextStyle(color: AppColors.textWhite)),
                onTap: () {
                  service.changeMachine(machine);
                  Navigator.pop(context);
                },
                trailing: Obx(() => service.currentMachine.value == machine ? const Icon(Icons.check, color: AppColors.accentGreen) : const SizedBox()),
              )),
            ],
          ),
        );
      }
    );
  }
}

class BlinkingLiveBadge extends StatefulWidget {
  const BlinkingLiveBadge({super.key});

  @override
  State<BlinkingLiveBadge> createState() => _BlinkingLiveBadgeState();
}

class _BlinkingLiveBadgeState extends State<BlinkingLiveBadge> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
    
    _opacityAnimation = Tween<double>(begin: 0.2, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
       decoration: BoxDecoration(
         color: AppColors.indicatorRed.withOpacity(0.1),
         borderRadius: BorderRadius.circular(20),
         border: Border.all(color: AppColors.indicatorRed, width: 0.5),
       ),
       child: Row(
         mainAxisSize: MainAxisSize.min,
         children: [
           FadeTransition(
             opacity: _opacityAnimation,
             child: Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.indicatorRed, shape: BoxShape.circle)),
           ),
           const SizedBox(width: 6),
           const Text("Live", style: TextStyle(color: AppColors.indicatorRed, fontSize: 10, fontWeight: FontWeight.normal)),
         ],
       ),
     );
  }
}
