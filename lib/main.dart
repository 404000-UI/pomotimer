import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final Color bgColor = Color.fromRGBO(231, 77, 61, 1);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedBtn = 0;
  int _round = 0;
  int _goal = 0;

  int _tmpSecond = 300;
  int _second = 300;
  bool _isRunning = false;
  bool _isBreaking = false;
  late Timer _timer;

  void _startTimer() {
    _isRunning = true;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _second--;

        if (_second == 0) {
          _stopTimer();
          _second = _tmpSecond;

          if (_round == 3) {
            _round = 0;
            _goal++;
          } else {
            _round++;
          }

          if (_goal == 13) {
            _goal = 0;
            _round = 0;
          }
        }
      });
    });
  }

  void _stopTimer() {
    _isRunning = false;
    _timer.cancel();
  }

  void _resetTimer() {
    setState(() {
      _stopTimer();
      _second = _tmpSecond;
      _round = 0;
      _goal = 0;
    });
  }

  void _breakTimer() {
    _isBreaking = true;
    _second = 300;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _second--;

        if (_second == 0) {
          _stopTimer();
        }

        _isBreaking = false;
        _second = _tmpSecond;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          backgroundColor: bgColor,
          toolbarHeight: 40,
          title: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
            child: Text(
              "POMOTIMER",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Flexible(
                flex: 5,
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: width * 0.3,
                        height: height * 0.16,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            (_second / 60).toInt() < 10
                                ? "0${(_second / 60).toInt()}"
                                : "${(_second / 60).toInt()}",
                            style: TextStyle(
                              fontSize: width * 0.15,
                              fontWeight: FontWeight.w900,
                              color: bgColor,
                              letterSpacing: 4,
                            ),
                          ),
                        ),
                      ),
                      Icon(
                        Icons.more_vert_rounded,
                        color: Colors.white70,
                        size: width * 0.1,
                      ),
                      Container(
                        width: width * 0.3,
                        height: height * 0.16,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            _second % 60 < 10
                                ? "0${_second % 60}"
                                : "${_second % 60}",
                            style: TextStyle(
                              fontSize: width * 0.15,
                              fontWeight: FontWeight.w900,
                              color: bgColor,
                              letterSpacing: 4,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Flexible(
                flex: 1,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 0;
                                _second = 300;
                                _tmpSecond = 300;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 0
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "05",
                              style: TextStyle(
                                color: _selectedBtn == 0
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 1;
                                _second = 600;
                                _tmpSecond = 600;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 1
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "10",
                              style: TextStyle(
                                color: _selectedBtn == 1
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 2;
                                _second = 900;
                                _tmpSecond = 900;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 2
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "15",
                              style: TextStyle(
                                color: _selectedBtn == 2
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 3;
                                _second = 1200;
                                _tmpSecond = 1200;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 3
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "20",
                              style: TextStyle(
                                color: _selectedBtn == 3
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 4;
                                _second = 1500;
                                _tmpSecond = 1500;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 4
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "25",
                              style: TextStyle(
                                color: _selectedBtn == 4
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 5;
                                _second = 1800;
                                _tmpSecond = 1800;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 5
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "30",
                              style: TextStyle(
                                color: _selectedBtn == 5
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 6;
                                _second = 2100;
                                _tmpSecond = 2100;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 6
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "35",
                              style: TextStyle(
                                color: _selectedBtn == 6
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 7;
                                _second = 2400;
                                _tmpSecond = 2400;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 7
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "40",
                              style: TextStyle(
                                color: _selectedBtn == 7
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 8;
                                _second = 2700;
                                _tmpSecond = 2700;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 8
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "45",
                              style: TextStyle(
                                color: _selectedBtn == 8
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 9;
                                _second = 3000;
                                _tmpSecond = 3000;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 9
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "50",
                              style: TextStyle(
                                color: _selectedBtn == 9
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 10;
                                _second = 3300;
                                _tmpSecond = 3300;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 10
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "55",
                              style: TextStyle(
                                color: _selectedBtn == 10
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: SizedBox(
                          width: width * 0.17,
                          height: width * 0.12,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_isRunning || _isBreaking) return;
                              setState(() {
                                _selectedBtn = 11;
                                _second = 3600;
                                _tmpSecond = 3600;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _selectedBtn == 11
                                  ? Colors.white
                                  : bgColor,
                              padding: EdgeInsets.zero,
                              side: BorderSide(color: Colors.white, width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5),
                                ),
                              ),
                            ),
                            child: Text(
                              "60",
                              style: TextStyle(
                                color: _selectedBtn == 11
                                    ? bgColor
                                    : Colors.white54,
                                fontSize: width * 0.06,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Flexible(
                flex: 3,
                child: Center(
                  child: Builder(
                    builder: (context) {
                      return IconButton(
                        onLongPress: () {
                          HapticFeedback.heavyImpact();
                          showDialog(
                            context: context,
                            builder: (BuildContext dialogContext) {
                              return AlertDialog(
                                title: Text("Reset Timer"),
                                content: Text(
                                  "Are you sure to reset timer and all of the rounds and goals?",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(dialogContext).pop();
                                    },
                                    child: Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(dialogContext).pop();
                                      _resetTimer();
                                    },
                                    child: Text("Reset"),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        onPressed: () {
                          setState(() {
                            if (_isRunning) {
                              _stopTimer();
                              _isRunning = false;
                            } else {
                              _startTimer();
                              _isRunning = true;
                            }
                          });
                        },
                        icon: Icon(
                          _isRunning
                              ? Icons.pause_circle_outline_outlined
                              : Icons.play_circle_outline_outlined,
                          color: Colors.white70,
                          size: width * 0.3,
                        ),
                      );
                    },
                  ),
                ),
              ),
              Flexible(
                flex: 2,
                child: Center(
                  child: SizedBox(
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Flexible(
                          flex: 1,
                          child: Padding(
                            padding: EdgeInsetsGeometry.fromLTRB(
                              0,
                              0,
                              0,
                              height * 0.07,
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "$_round/4",
                                    style: TextStyle(
                                      color: Colors.white38,
                                      fontSize: width * 0.07,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    "ROUND",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: width * 0.04,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: Padding(
                            padding: EdgeInsetsGeometry.fromLTRB(
                              0,
                              0,
                              0,
                              height * 0.07,
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "$_goal/12",
                                    style: TextStyle(
                                      color: Colors.white38,
                                      fontSize: width * 0.07,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    "GOAL",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: width * 0.04,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
