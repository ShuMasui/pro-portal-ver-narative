import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro_portal_mobile/core/widgets/logout.dart';

import './viewmodels/viewmodels.dart';

class Screen extends ConsumerStatefulWidget {
  const Screen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ScreenState();
}

class _ScreenState extends ConsumerState<Screen> {
  BoxDecoration get _settingMainDecoration => BoxDecoration(
    color: Color.fromARGB(80, 0xd9, 0xd9, 0xd9),
    borderRadius: BorderRadius.circular(20),
  );

  BoxDecoration get _editIconDecoration =>
      BoxDecoration(color: Color(0xffd9d9d9), shape: BoxShape.circle);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        decoration: _settingMainDecoration,
        child: Column(
          children: [
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () =>
                      ref.read(viewmodelsProvider.notifier).signOut(),
                  icon: Logout(),
                ),
                SizedBox(width: 23),
              ],
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 100,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: MediaQuery.of(context).size.width / 2 - 70,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                        border: BoxBorder.all(
                          color: Color(0xFF34C759),
                          width: 4,
                        ),
                      ),
                      child: CircleAvatar(
                        backgroundImage: AssetImage(
                          'assets/feature/sampleuser.png',
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: MediaQuery.of(context).size.width / 2 + 20,

                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: _editIconDecoration,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.edit, color: Colors.black, size: 15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Center(child: Text('Totoro', style: TextStyle(fontSize: 20))),
            SizedBox(height: 10),
            Center(
              child: Text(
                '09/30/2006',
                style: TextStyle(fontSize: 14, color: Color(0xefd9d9d9)),
              ),
            ),
            SizedBox(height: 100),
            Container(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Light Theme / Dark Theme',
                          style: TextStyle(fontSize: 14),
                        ),
                        CupertinoSwitch(value: true, onChanged: (e) {}),
                      ],
                    ),
                    SizedBox(height: 50),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Auto Notification',
                              style: TextStyle(fontSize: 14),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10, left: 20),
                              child: Text(
                                'This App notify, \nwhen you can record diary.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xff757575),
                                ),
                              ),
                            ),
                          ],
                        ),
                        CupertinoSwitch(value: false, onChanged: (e) {}),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
