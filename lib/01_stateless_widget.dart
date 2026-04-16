import 'package:flutter/material.dart';

void main(){

}

class statelessBasic extends StatelessWidget {

  const statelessBasic({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Stateless 개념 실습'),
        ),
        body: _statelessBasic()
      ),
    );
  }
}

class _statelessBasic extends StatelessWidget {
  
  // 상태값
  int count = 0;

  void Increment(){
    count++; // StatelessWidget 상태값 count가 변경되어도 화면에 갱신이 안됨, 갱신하려면 Stateful 사용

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