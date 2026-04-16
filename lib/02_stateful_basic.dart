import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});
  
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Stateful 개념 실습'),),
        body: StatefulBasic(),
      ),
    );
  }
}

// StatefulWidget 불변 설정 클래스
class StatefulBasic extends StatefulWidget {

  const StatefulBasic({super.key});

  @override
  State<StatefulWidget> createState() {
    // StatefulWidget과 실제 상태 State 클래스를 연결
    return _statefulBasic();
  }
}

class _statefulBasic extends State<StatefulBasic> {

  int count = 0;

  void Increment(){
    count++;

    // 상태값 변경, 상태값을 참조하는 위젯 갱신
    // setState(() {
    //   count++;
    // });

    print('count : $count');
  }
  
  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        Text('현재 카운트 : $count', style: TextStyle(fontSize: 30),),
        ElevatedButton(
          onPressed: Increment,
          child: const Text('클릭')
        ),
      ],
    );
  }
}