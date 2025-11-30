import 'package:flutter/material.dart';

class MyCoins extends StatelessWidget {
  final int coinCount;
  MyCoins({@required this.coinCount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).backgroundColor,
        centerTitle: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(25),
            bottomRight: Radius.circular(25),
          ),
        ),
        title: Text(
          'My Coins',
          style: TextStyle(
            fontSize: 20.0,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(180.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 15.0,
                    backgroundImage: AssetImage(
                      "assets/Icons/coinIcon.png",
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    coinCount.toString(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
              SizedBox(height: 20.0),
              Text(
                'Your Balance',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 80,
              )
            ],
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.only(top: 10),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.1),
                  spreadRadius: 0,
                  blurRadius: 5,
                  offset: Offset(0, 7),
                )
              ]),
              child: Container(
                  color: Theme.of(context).backgroundColor,
                  child: Image.asset('assets/PurchaseCoinsBanner.png')),
            ),
            SizedBox(height: 5.0),
            Expanded(
              child: ListView(
                padding: EdgeInsets.only(
                  top: 20.0,
                  left: 5.0,
                  right: 5.0,
                ),
                children: [
                  Image.asset('assets/Purchase 1000 coins.png'),
                  Image.asset('assets/Purchase 5000 coins.png'),
                  Image.asset('assets/Purchase 10000 coins.png'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
