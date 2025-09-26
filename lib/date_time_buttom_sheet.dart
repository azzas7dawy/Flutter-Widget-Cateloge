import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DataTimeSheet extends StatefulWidget {
  const DataTimeSheet({super.key});

  @override
  State<DataTimeSheet> createState() => _DataTimeSheetState();
}

class _DataTimeSheetState extends State<DataTimeSheet> {
  DateTime dateTime = DateTime(3000,2,1,10,20);

  @override
  Widget build(BuildContext context) {
    return  CupertinoPageScaffold(child:Center(
      child: CupertinoButton(
        child: Text('Selected Date: ${dateTime.day}-${dateTime.month}-${dateTime.year}')

        , onPressed: (){
          showCupertinoModalPopup(context: context, 
          builder: (BuildContext context) =>
          SizedBox(
            height: 250,
            child: CupertinoDatePicker(
              backgroundColor: Colors.white,
              mode: CupertinoDatePickerMode.date,
              initialDateTime: DateTime.now(),
              onDateTimeChanged: (DateTime newDateTime) {
              setState(() => dateTime = newDateTime);
              },
              use24hFormat: true,
            ),
          )
          );
        })
    )
    );
  }
}