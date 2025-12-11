import 'dart:convert';

import 'package:http/http.dart' as http;

const List<String> currenciesList = [
  'AUD',
  'BRL',
  'CAD',
  'CNY',
  'EUR',
  'GBP',
  'HKD',
  'IDR',
  'ILS',
  'INR',
  'JPY',
  'MXN',
  'NOK',
  'NZD',
  'PLN',
  'RON',
  'RUB',
  'SEK',
  'SGD',
  'USD',
  'ZAR'
];

const List<String> cryptoLbl = ['BTC', 'ETH', 'LTC'];
const List<String> cryptoList = [
  'bitcoin',
  'ethereum',
  'litecoin',
];

class CoinData {
  List<int> _cryptoValue = [0, 0, 0];
  int getCryptoValue(int index) {
    return _cryptoValue[index];
  }

  Future getData({String currencyCode = 'usd'}) async {
    String url =
        'https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,litecoin,ethereum&vs_currencies=$currencyCode';
    http.Response response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      String data = response.body;
      var decodedData = jsonDecode(data);
      var value;
      for (int i = 0; i < _cryptoValue.length; i++) {
        value = decodedData[cryptoList[i]][currencyCode.toLowerCase()];
        if (value.runtimeType != 'int') {
          _cryptoValue[i] = value.toInt();
        } else {
          _cryptoValue[i] = value;
        }
      }
    } else {
      print(response.statusCode);
    }
  }
}
