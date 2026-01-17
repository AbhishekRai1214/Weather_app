import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/theme_provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _isSelected = false;
  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: 
        (){}, icon: const Icon(Icons.more_vert),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Consumer<ThemeProvider>(
              builder: (context,ThemeProvider,child){
                return Switch(
               activeColor: Colors.white,
               inactiveThumbColor: Colors.white,
               thumbColor: const MaterialStatePropertyAll(Colors.orange),
               inactiveTrackColor: Colors.transparent,
               thumbIcon: MaterialStatePropertyAll(
                ThemeProvider.isSelected
                ? Icon(Icons.nights_stay): Icon(Icons.sunny),
               ),
               value: ThemeProvider.isSelected,
               onChanged: (value){
                ThemeProvider.toggleTheme();
               });
              }
            ),
          )
        ],
      ),
      body: Container(
          padding: EdgeInsets.all(10),
          child: 
          Center(
            child: Column(
              children: [
                Text('paris',style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w500,
                ),
                ),
                const SizedBox(height: 30,),
                Icon(Icons.sunny,size: 250,
                color: Colors.orange,),
                const SizedBox(height: 30,),
                Text(
                  '20° c',
                  style: TextStyle(
                    fontSize: 30,
                  ),
                ),
                Text(
                  'Good Morning',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade600,
                  ),
                ),
                Text(
                  'Ghaziabad',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade600,
                    ),
                  ),
                SizedBox(height: 50),
                SizedBox(
                  width: 50,
                  child: Divider(
                    thickness: 3,
                  ),
                ),
                SizedBox(height: 50,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.wb_twighlight),
                        Text('SUNRISE'),
                        Text('7:00'),
                      ],
                    ),
                    SizedBox(
                      height: 50,
                      child: VerticalDivider(
                        color: Colors.black,
                        thickness: 1,
                      ),
                    ),
                    Column(
                      children: [
                        Icon(Icons.air),
                        Text('SUNRISE'),
                        Text('4m/s'),
                      ],
                    ),
                     SizedBox(
                      height: 50,
                      child: VerticalDivider(
                        color: Colors.black,
                        thickness: 1,
                      ),
                    ),
                    Column(
                      children: [
                        Icon(Icons.thermostat),
                        Text('Temperature'),
                        Text('23°'),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
      ),
    );
  }
}