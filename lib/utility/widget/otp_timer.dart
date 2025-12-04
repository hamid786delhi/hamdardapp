import 'dart:async';

import 'package:humdard/utility/style/styles.dart';
import 'package:flutter/material.dart';

class OtpTimer extends StatefulWidget {
  final VoidCallback onVoidCallback;

  const OtpTimer({super.key, required this.onVoidCallback});

  @override
  OtpTimerState createState() => OtpTimerState();
}

class OtpTimerState extends State<OtpTimer> {
  static const _timerDuration = 30;
  final StreamController _timerStream = StreamController<int>();
  late int timerCounter;
  late Timer _resendCodeTimer;

  @override
  void initState() {
    activeCounter();
    super.initState();
  }

  @override
  dispose() {
    _timerStream.close();
    _resendCodeTimer.cancel();

    super.dispose();
  }

  activeCounter() {
    _resendCodeTimer =
        Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (_timerDuration - timer.tick > 0) {
        _timerStream.sink.add(_timerDuration - timer.tick);
      } else {
        _timerStream.sink.add(0);
        _resendCodeTimer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: StreamBuilder(
        stream: _timerStream.stream,
        builder: (BuildContext ctx, AsyncSnapshot snapshot) {
          return SizedBox(
              child: IntrinsicWidth(
                child: TextButton(
                  onPressed: snapshot.data == 0 ? () {
                         setState(() {
                           widget.onVoidCallback();
                           _timerStream.sink.add(30);
                           activeCounter();
                         });
                        }
                      : null,
                  child: Center(
                      child: snapshot.data == 0
                          ? Text(
                              'Resend Code',
                              style: headLine4TextStyleFontSize16(kColorCode000000),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  "I haven't receive otp 00 : ${snapshot.hasData ? snapshot.data.toString() : 30}",
                                  style: headLine4TextStyleFontSize16(kColorCode000000),
                                ),
                              ],
                            )),
                ),
              ));
        },
      ),
    );
  }
}
