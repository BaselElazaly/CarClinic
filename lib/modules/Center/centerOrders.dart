import 'package:cars_project/shared/components/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_portal/flutter_portal.dart';
import 'package:flutter_svg/svg.dart';

import '../../layout/AppLayout.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../onBoardina/boardina_screen.dart';

class CenterOrders extends StatefulWidget {
  const CenterOrders({super.key});


  @override
  State<CenterOrders> createState() => _CenterOrdersState();
}

class _CenterOrdersState extends State<CenterOrders> with RouteAware{
  late AppCubit cubit;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  bool isMenuOpen = false;


  @override
  Widget build(BuildContext context) {
    cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Portal(
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Section
                      Row(
                        children: [
                          // User Icon
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'مرحباً، ....',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Text(
                                      'المنصورة، الدقهلية',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                    Icon(Icons.keyboard_arrow_down_rounded, size: 24, color: ColorManager.primeColor,)
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          PortalTarget(
                            visible: isMenuOpen,
                            anchor: const Aligned(
                              follower: Alignment.topRight,
                              target: Alignment.bottomLeft,
                              offset: Offset(178, 0), // حرك القائمة يمين بمقدار 150px وانزلها 6px
                            ),

                            portalFollower: Material(
                              color: Colors.transparent,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Transform.translate(
                                    offset: Offset(13, 5), // يمين 30 بكسل
                                    child: CustomPaint(
                                      painter: TrianglePainter(color: Color(0xFF64748B)),
                                      size: Size(19, 19),
                                    ),
                                  ),
                                  Container(
                                    width: 180,
                                    decoration: BoxDecoration(
                                      color: Color(0xFF64748B),
                                      borderRadius: BorderRadius.circular(8),
                                      boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      child: Column(
                                        children: [
                                          _popupItem('الملف الشخصي', () {
                                            setState(() => isMenuOpen = false);
                                            Navigator.pushAndRemoveUntil(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => AppLayout(),
                                              ),
                                                  (route) => false,
                                            );
                                          }),
                                          SizedBox(height: 10,),
                                          _popupItem('تسجيل خروج', () {
                                            setState(() => isMenuOpen = false);
                                            Navigator.of(context, rootNavigator: true).push(
                                              MaterialPageRoute(
                                                  builder:
                                                      (context) => BoardinaScreen()
                                              ),
                                            );
                                          }),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            child: InkWell(
                              onTap: () => setState(() => isMenuOpen = !isMenuOpen),
                              child: SvgPicture.asset(
                                'assets/icons/user.svg',
                                width: 40,
                                height: 40,
                              ),
                            ),
                          ),


                        ],
                      ),
                      const SizedBox(height: 24),
                      centerOrderBuilder(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _popupItem(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:  BorderRadius.circular(12)
          ),
          child: Center(
            child: Text(
                text,
                style: StyleManager.primeStyle.copyWith(
                    color: Color(0xFF475569),
                    fontSize: 12
                )
            ),
          ),
        ),
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width / 2.5, 0)
      ..lineTo(size.width, size.height+5)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
