import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'icon_content.dart';
import 'reusable_card.dart';
import 'constants.dart';
import 'results_page.dart';
import 'BottomButton.dart';
import 'Calculator.dart';

enum Gender {female, male}

class InputPage extends StatefulWidget {

  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
    Gender? selectedGender;
    int height=180;
    int weight=60;
    int age = 22;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('BMI CALCULATOR'),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch ,
          children: [
            Expanded(
                child: Row(
              children: [
                Expanded(
                  child: ReusableCard(
                    onPress: (){
                      setState(() {
                        selectedGender = Gender.male;
                      });
                    },
                    colour: selectedGender == Gender.male? kActiveColor: kInactiveColor,
                    cardChild: IconContent(
                        icon: FontAwesomeIcons.mars, gender: 'MALE'),
                  ),
                ),
                Expanded(
                  child: ReusableCard(
                    onPress: (){
                      setState(() {
                        selectedGender = Gender.female;
                      });
                    },
                    colour: selectedGender == Gender.female? kActiveColor: kInactiveColor,
                    cardChild:
                        IconContent(icon: FontAwesomeIcons.venus, gender: 'FEMALE'),
                  ),
                ),
              ],
            )),
            Expanded(
              child: ReusableCard(
                colour: kInactiveColor,
                cardChild: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('HEIGHT', style: labelTextStyle ,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline:TextBaseline.alphabetic ,
                    children: [
                      Text( height.toString(), style: kNumberTextStyle ,),
                      Text('cm' , style: labelTextStyle,)
                    ],
                  ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        inactiveTrackColor: Color(0xFF8D8E98),
                        activeTrackColor: Colors.white ,
                        thumbColor: Color(0xFFEB1555),
                        overlayColor: Color(0x298D8E98),
                        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 15.0),
                        overlayShape: RoundSliderOverlayShape(overlayRadius:30.0 ),
                      ) ,
                      child: Slider(
                          value: height.toDouble(),
                          min: 120.0,
                          max: 230.0,
                          onChanged:(double NewValue){
                           setState(() {
                             height= NewValue.round();
                           });
                          }),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child:
                        ReusableCard(colour: kInactiveColor, cardChild: Column(
                          mainAxisAlignment: MainAxisAlignment.center ,
                          children: [
                            Text('WEIGHT', style: labelTextStyle),
                            Text(weight.toString(), style: kNumberTextStyle ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                RoundIconButton(icon: FontAwesomeIcons.plus,
                                  onPressed: (){
                                  setState(() {
                                    weight++;
                                  });
                                  },

                                ),

                                SizedBox( width: 10.0,),

                                RoundIconButton(icon: FontAwesomeIcons.minus, onPressed: (){
                                  setState(() {
                                    weight--;
                                  });
                                },)
                              ],
                            )
                          ],
                        )),
                  ),
                  Expanded(
                    child:
                        ReusableCard(colour: kInactiveColor, cardChild: Column(
                          mainAxisAlignment: MainAxisAlignment.center ,
                          children: [
                            Text('AGE', style: labelTextStyle),
                            Text(age.toString(), style: kNumberTextStyle ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                RoundIconButton(icon: FontAwesomeIcons.plus, onPressed:(){
                                  setState(() {
                                    age++;
                                  });
                                }),
                                SizedBox( width: 10,),
                                RoundIconButton(icon: FontAwesomeIcons.minus, onPressed:(){
                                  setState(() {
                                    age--;
                                  });
                                }),

                              ],
                            )

                          ],

                        )),
                  ),
                ],
              ),
            ),
            BottomButton(buttonTitle: 'CALCULATE YOUR BMI', onTap: (){
              Calculator calc = Calculator(height: height, weight: weight);
              Navigator.push(context, MaterialPageRoute(builder: (context)=> ResultsPage(
                bmiResult: calc.calculateBMI(),
                resultText: calc.getResult(),
                interpretation: calc.getInterpretation(),
              )));
            },)
          ],
        ));
  }
}


class RoundIconButton extends StatelessWidget {
   RoundIconButton({required this.icon, required this.onPressed});
 final IconData icon;
 final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      child: Icon(icon),
      constraints: const BoxConstraints.tightFor(
      width: 56.0,
      height: 56.0,
    ),
    onPressed: onPressed,
    elevation: 6.0 ,
    shape: const CircleBorder(),
    fillColor:const Color(0xFF4C4F5E),);
  }
}





