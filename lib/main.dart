import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(
        home: Scaffold(
          body: Center(
            child: Container(
              width: 400,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(width: 2, color: Colors.grey),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Text(
                    "SEASONS",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.none,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      WeatherCard(countryName: "FRANCE"),
                      SizedBox(width: 20),
                      WeatherCard(countryName: "CAMBODIA"),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
);

const List<String> _weatherImages = [
  'assets/fall.png',    
  'assets/winter.png',  
  'assets/spring.png',  
  'assets/summer.png',  
];

class WeatherCard extends StatefulWidget {
  final String countryName;
  const WeatherCard ({required this.countryName, super.key});

    @override 
    State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
  int currentIndex = 0;

  void _imageCycle () {
    setState(() {
      if (currentIndex == _weatherImages.length - 1){
        currentIndex = 0;
      }else{
        currentIndex ++;
      }
    });
  }
    @override
    Widget build(BuildContext context){
      final String currentAccessImage = _weatherImages[currentIndex];
      
      return GestureDetector(
        onTap: _imageCycle,
        child:Container(
              width: 150,
              child: Column(
                children: [
                  Container(
                    child: Image.asset(currentAccessImage,fit: BoxFit.cover,),
                    decoration: BoxDecoration(
                      border:Border.all(width:1, color: Colors.grey),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border:Border.all(width:1, color: Colors.grey),
                    ),
                    width: double.infinity,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text(widget.countryName,style: TextStyle(
                      decoration: TextDecoration.none,
                      fontSize: 20,
                      color: Colors.black
                    ),),
                  )
                ],
              ),
            ) ,
      );
    }
  }
