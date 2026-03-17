import 'package:custom_button_builder/custom_button_builder.dart';
import 'package:device_frame/device_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_portfolio/const/data.dart';
import 'package:my_portfolio/motion/firstcont.dart';
import 'package:my_portfolio/motion/moving_clouds.dart';
import 'package:my_portfolio/providers/current_states.dart';
import 'package:my_portfolio/screen/homescreen/phone_screen_wrapper.dart';
import 'package:my_portfolio/widgets/animated_hireme.dart';
import 'package:my_portfolio/widgets/blur_container.dart';
import 'package:my_portfolio/widgets/tech_stack_card.dart';
import 'package:my_portfolio/widgets/themeselector.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    bool isMobile = size.width < 800;

    CurrentState currentState = Provider.of<CurrentState>(
      context,
      listen: false,
    );

    /// LEFT PANEL
    Widget leftPanel = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlurContainer(
          height: isMobile ? 260 : 345,
          width: isMobile ? size.width * 0.8 : 247,
          childG: const Center(child: FloatingIntro()),
        ),
        const SizedBox(height: 20),
        BlurContainer(
          height: isMobile ? 200 : 245,
          width: isMobile ? size.width * 0.8 : 247,
          childG: const Center(child: AnimatedHireMeContainer()),
        ),
      ],
    );

    /// CENTER DEVICE
    Widget deviceFrame = SizedBox(
      height: isMobile ? 400 : size.height - 100,
      child: Consumer<CurrentState>(
        builder: (context, _, __) {
          return DeviceFrame(
            device: currentState.currentDevice,
            screen: Container(
              decoration: BoxDecoration(
                gradient: colorPalettes[currentState.knobSelected].gradient,
              ),
              child: PhoneScreenWrraper(childG: currentState.currentScreen),
            ),
          );
        },
      ),
    );

    /// RIGHT PANEL
    Widget rightPanel = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlurContainer(
          height: isMobile ? 260 : 345,
          width: isMobile ? size.width * 0.8 : 247,
          childG: const Center(child: ThemeSelector()),
        ),
        const SizedBox(height: 20),
        BlurContainer(
          height: isMobile ? 200 : 245,
          width: isMobile ? size.width * 0.8 : 247,
          childG: const Center(child: TechStackCard()),
        ),
      ],
    );

    return Scaffold(
      body: Stack(
        children: [
          /// BACKGROUND GRADIENT
          Selector<CurrentState, int>(
            selector: (_, provider) => provider.knobSelected,
            builder: (context, knobSelected, __) {
              return Container(
                decoration: BoxDecoration(
                  gradient: colorPalettes[currentState.knobSelected].gradient,
                ),
              );
            },
          ),

          /// SVG BACKGROUND
          Selector<CurrentState, int>(
            selector: (_, provider) => provider.knobSelected,
            builder: (context, knobSelected, __) {
              return SvgPicture.asset(
                colorPalettes[currentState.knobSelected].svgPath,
                height: size.height,
                width: size.width,
                fit: BoxFit.cover,
              );
            },
          ),

          /// CLOUDS
          const MovingCloud(top: 100, size: 220),
          const MovingCloud(top: 300, size: 180, reverse: true),

          /// MAIN CONTENT
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    /// RESPONSIVE LAYOUT
                    isMobile
                        ? Column(
                            children: [
                              leftPanel,
                              const SizedBox(height: 20),
                              deviceFrame,
                              const SizedBox(height: 20),
                              rightPanel,
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(child: leftPanel),
                              const SizedBox(width: 20),
                              Flexible(flex: 2, child: deviceFrame),
                              const SizedBox(width: 20),
                              Expanded(child: rightPanel),
                            ],
                          ),

                    const SizedBox(height: 20),

                    /// DEVICE SELECTOR (FIXED FOR MOBILE)
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      children: [
                        ...List.generate(
                          devices.length,
                          (index) => Selector<CurrentState, DeviceInfo>(
                            selector: (context, provider) =>
                                provider.currentDevice,
                            builder: (context, _, __) {
                              return CustomButton(
                                backgroundColor: Colors.black54,
                                animate: true,
                                height: 38,
                                width: 38,
                                borderRadius: 30,
                                pressed:
                                    currentState.currentDevice ==
                                        devices[index].device
                                    ? Pressed.pressed
                                    : Pressed.notPressed,
                                onPressed: () {
                                  currentState.changeSelectedDevice(
                                    devices[index].device,
                                  );
                                },
                                isThreeD: true,
                                shadowColor: Colors.white,
                                child: Icon(
                                  devices[index].icon,
                                  color: Colors.white,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
