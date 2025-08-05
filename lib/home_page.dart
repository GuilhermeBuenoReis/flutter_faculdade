import 'package:flutter/material.dart';
import 'package:flutter_aula_03/widget/app_title.dart';
import 'package:flutter_aula_03/widget/custom_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Row(
        children: [
          CustomButton(
            onPress: () {
              print('Pressionou o botão');
            },
            textMessageButton: 'Pressione o botão',
          ),
          const AppTitle(massage: 'Aperte esse botão!'),
        ],
      ),
    );
  }
}
