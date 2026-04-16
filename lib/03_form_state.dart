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
        appBar: AppBar(title: const Text('Flutter 폼 실습'),),
        body: FormStateful(),
      ),
    );
  }
}

class FormStateful extends StatefulWidget {
  const FormStateful({super.key});

  
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    throw UnimplementedError();
  }
}

class _FormStateful extends State<FormStateful> {

  // 폼 위젯 컨트롤러
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  // 상태 선언
  String _email = '';
  bool _isCheck1 = false;
  bool _ischeck2 = false;

  String _gender = 'M';
  double _sliderValue = 50.0;
  bool _isOn = false;

  // 폼 전송 함수
  void _formSubmit() {
    print('_formsubmit!!!');

    // 컨트롤러 값 가져오기
    String id = _idController.text;
    String pw = _passController.text;
    String name = _nameController.text;

    // 다이얼로그 출력
      showDialog(
      context: context, 
      builder: (context){
        return AlertDialog(
          title: Text('최종 정보'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('아이디 : $id'),
              Text('비밀번호 : $pw'),
              Text('이름 : $name'),
              Text('나이 : $_sliderValue'),
              Text('이메일 : $_email'),
              Text('약관 1 : $_isCheck1'),
              Text('약관 2 : $_ischeck2'),
              Text('성별 2 : $_gender'),
              Text('푸시허용 : $_isOn')
            ],
          ),
          actions: [
            TextButton(
              onPressed: (){
                Navigator.pop(context);
              },
              child: const Text('닫기'),
            )
          ],
        );
      }
    );
  }

  

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(10),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _idController,
              decoration: InputDecoration(
                labelText: '아이디',
                border: OutlineInputBorder()
              ),
            ),

            const SizedBox(height: 10,),
            TextFormField(
              controller: _passController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: '비밀번호',
                border: OutlineInputBorder()
              ),
            ),

            const SizedBox(height: 10,),
            TextFormField(
              controller: _nameController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: '이름',
                border: OutlineInputBorder()
              ),
            ),

            const SizedBox(height: 10,),
            TextFormField(
              onChanged: (value){
                _email = value; // null이 아닌, 값이 확실할 때 강제 대입
              },
              validator: (value){
                if(value == null || value.isEmpty){
                  return '이메일을 입력하세요';
                }
                if(!value.contains('@')){
                  return '유효한 이메일이 아닙니다';
                }
                return null;
              },
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: '이메일',
                border: OutlineInputBorder()
              ),
            ),

            const SizedBox(height: 10,),
            Row(
              children: [
                Checkbox(
                  value: _isCheck1, 
                  onChanged: (value){
                    
                    // 상태값을 변경하고 참조하는 위젯을 갱신
                    setState(() {
                      _isCheck1 = value!;
                    });
                    print('_ischeck1 : $_isCheck1');
                  }
                ),
                const Text('이용약관에 동의합니다.')
              ],
            ),

            CheckboxListTile(
              title: const Text('회원가입에 동의합니다'),
              controlAffinity: ListTileControlAffinity.leading, // 체크박스 위치
              contentPadding: EdgeInsets.all(0), // 여백
              value: _ischeck2, 
              onChanged: (value){
                setState(() {
                  _ischeck2 = value ?? false;
                });
              }
            ),
            const SizedBox(height: 10,),
            const Text('성별 선택 : '),
            RadioGroup<String>(
              groupValue: _gender,
              onChanged: (value){
                setState(() {
                  _gender = value!;
                  print('_gender : $_gender');
                });
              }, 
              child: Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('남자'),
                      value: 'M',
                    )
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('여자'),
                      value: 'M',
                    )
                  ),
                ],
              )
            ),

            const SizedBox(height: 10,),
            const Text('나이 (0 ~ 100)'),
            Slider(
              value: _sliderValue,
              min: 0, 
              max: 100,
              onChanged: (value){

                setState(() {
                  _sliderValue = value;
                  print('_sliderValue : $_sliderValue');
                });
              }
            ),

            const SizedBox(height: 10,),
            Row(
              children: [
                const Text('푸시 알림 허용'),
                Switch(
                  value: _isOn,
                  onChanged: (value){
                    setState(() {
                      _isOn = value;
                      print('_isOn : $_isOn');
                    });
                  },
                )
              ],
            ),

            const SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: (){},
                  child: const Text('취소')
                ),
                const SizedBox(width: 10,),
                ElevatedButton(
                  onPressed: _formSubmit,
                  child: const Text('전송')
                )
              ],
            ),
          ],
        )
      ),
    );
  }
}