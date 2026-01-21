import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: calculator()
    );
  }
}

class calculator extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _calculatorState();
  }
}

class _calculatorState extends State<calculator> {
  String display = '0';
  double firstNo = 0;
  String operation = '';
  bool newOperation = false;

  void buttonPressed(String text) {
    setState(() {
      if (text == 'C') {
        // clear everything
        display = '0';
        firstNo = 0;
        operation = '';
        newOperation = false;
      } else if (text == '=') {
        // calculate result
        if (operation != '') {
          double secondNo = double.parse(display);
          double result = 0;

          if (operation == '+') {
            result = firstNo + secondNo;
          }
          if (operation == '-') {
            result = firstNo - secondNo;
          }
          if (operation == '*') {
            result = firstNo * secondNo;
          }
          if (operation == '/') {
            if (secondNo != 0) {
              result = firstNo / secondNo;
            } else {
              display = 'Error';
              operation = '';
              return;
            }
          }

          // remove .0 if its whole no.
          if (result % 1 == 0) {
            display = result.toInt().toString();
          } else {
            display = result.toString();
          }

          operation = '';
          newOperation = true;
        }
      } else if (text == '+' || text == '-' || text == '*' || text == '/') {
        //operation button

        if (operation == '') {
          firstNo = double.parse(display);
        } else {
          //if there is already an operation, calculate first
          buttonPressed('=');
          firstNo = double.parse(display);
        }

        operation = text;
        newOperation = true;
      } else {
        // no. button
        if (display == '0' || newOperation) {
          display = text;
          newOperation = false;
        } else {
          display += text;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculator'), backgroundColor: Colors.red),
      body: Column(
        children: [
          Container(
            height: 150,
            color: Colors.black,
            padding: EdgeInsets.all(20),
            alignment: Alignment.bottomRight,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Text(
                display,
                style: TextStyle(fontSize: 60, color: Colors.white),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.grey[100],
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('C', Colors.red),
                        _buildButton('/', Colors.orange),
                        _buildButton('*', Colors.orange),
                        _buildButton('-', Colors.orange),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('7'),
                        _buildButton('8'),
                        _buildButton('9'),
                        _buildButton('+', Colors.orange),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('4'),
                        _buildButton('5'),
                        _buildButton('6'),
                        _buildButton('=', Colors.green),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('1'),
                        _buildButton('2'),
                        _buildButton('3'),
                        _buildButton('.'),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: EdgeInsets.all(2),
                            child: ElevatedButton(
                              onPressed: () => buttonPressed('0'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey[800],
                                //foregroundBuilder: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(0),
                                ),
                              ),
                              child: Text('0', style: TextStyle(fontSize: 25)),
                            ),
                          ),
                        ),

                        _buildButton('00'),
                        _buildButton('♾️', Colors.orange),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String text, [Color? color]) {
    Color buttonColor = color ?? Colors.grey[300]!;
    Color textColor = color == null ? Colors.black : Colors.white;
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(2),
        child: ElevatedButton(
          onPressed: () {
            if (text == '⌫') {
              // Backspace functionality
              setState(() {
                if (display.length > 1) {
                  display = display.substring(0, display.length - 1);
                } else {
                  display = '0';
                }
              });
            } else {
              buttonPressed(text);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            foregroundColor: textColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
            padding: EdgeInsets.all(20),
          ),
          child: Text(text, style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
