import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'coin_data.dart';
import 'dart:io' show Platform;

class PriceScreen extends StatefulWidget {
  @override
  _PriceScreenState createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  String selectedCurrency = 'USD';
  List<int> cryptoVal = [0, 0, 0];
  CoinData coinData = CoinData();
  DropdownButton<String> androidDropdown() {
    List<DropdownMenuItem<String>> items = [];
    for (String currency in currenciesList) {
      items.add(DropdownMenuItem(
        child: Text(currency),
        value: currency,
      ));
    }
    return DropdownButton<String>(
      value: selectedCurrency,
      items: items,
      onChanged: (value) {
        setState(() {
          selectedCurrency = value!;
        });
      },
    );
  }

  CupertinoPicker iosPicker() {
    List<Text> items = [];
    for (String currency in currenciesList) {
      items.add(Text(currency));
    }

    return CupertinoPicker(
        itemExtent: 32.0,
        onSelectedItemChanged: (selectedIndex) async {
          String curr = currenciesList[selectedIndex];
          await coinData.getData(currencyCode: curr);
          setState(() {
            selectedCurrency = curr;
            for (int i = 0; i < cryptoVal.length; i++) {
              cryptoVal[i] = coinData.getCryptoValue(i);
            }
          });
        },
        children: items);
  }

  Widget renderDropdown() {
    if (Platform.isAndroid) {
      return androidDropdown();
    } else {
      return iosPicker();
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCurrencyData(selectedCurrency);
  }

  void getCurrencyData(String currencyCode) async {
    await coinData.getData(currencyCode: currencyCode);
    setState(() {
      for (int i = 0; i < cryptoVal.length; i++) {
        cryptoVal[i] = coinData.getCryptoValue(i);
      }
    });
  }

  List<Widget> renderChildren() {
    List<Widget> children = [];
    for (int i = 0; i < cryptoLbl.length; i++) {
      children.add(Padding(
        padding: EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 0),
        child: Card(
          color: Colors.lightBlueAccent,
          elevation: 5.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 28.0),
            child: Text(
              '1 ${cryptoLbl[i]} = ${cryptoVal[i]} $selectedCurrency',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20.0,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ));
    }
    children.add(SizedBox(
      height: 332.0,
    ));
    children.add(Container(
      height: 150.0,
      alignment: Alignment.center,
      padding: EdgeInsets.only(bottom: 30.0),
      color: Colors.lightBlue,
      child: Platform.isAndroid ? androidDropdown() : iosPicker(),
    ));
    return children;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('🤑 Coin Ticker'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: renderChildren(),
      ),
    );
  }
}
