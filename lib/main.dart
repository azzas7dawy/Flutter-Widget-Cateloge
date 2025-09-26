import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_catelog/date_time_buttom_sheet.dart';
import 'package:flutter_widget_catelog/draggable_sheet.dart';
import 'package:flutter_widget_catelog/sagment_buttom.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Widgets Catalog',
     
      home:DataTimeSheet(),
  //   MyHomePage(),
    // SegmentedButtonExample(),
      //DraggableSheet(),
    );
  }
}
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}


class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
   
      child:  Center(
        child:
        CupertinoButton(
          onPressed: (){
    showCupertinoDialog<void>(context: context
,       builder: (BuildContext context) => CupertinoAlertDialog(
            title: const Text('Alert'),
            content: const Text('This is the content of the alert dialog.'),
            actions: <CupertinoDialogAction>[
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('OK'),
              ),
            ],
            
          )
    );
          },
          child:  const Text('Show Dialog'),

        ),
        //  CupertinoAlertDialog(
        //   title: Text('Title'),
        //   content: Text('This is the content of the alert dialog.'
        // ),
        // child:CupertinoActivityIndicator(
        //   radius: 20,
        //   color: Color.fromARGB(255, 243, 170, 33),
        // ),
      )
      
    );
  }
}


          //  ) 
        //  AnimatedAlign(alignment: Alignment.topLeft , duration: Duration(seconds: 3), child: Text('Hello World')),
        // AnimatedAlign(
        //     alignment: Alignment.topRight,
        //     duration: Duration(seconds: 5),
        //     curve: Curves.easeInOut,
        //     child: FlutterLogo(size: 50.0),
        //   ),
// Container(
//   child:AbsorbPointer(
//             absorbing: false,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade200),
//               onPressed: () {
//                 print('Button Pressed');
//               },
//               child: const Text('Button'),
//             ),
//   )

// )







//           ],
//         ),
//       ),
//     );
//   }
// }

