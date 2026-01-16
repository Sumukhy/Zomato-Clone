import 'package:flutter/material.dart';
import 'package:zomato_clone/models/country_code.dart';

import '../services/country_code.dart';

class PhoneLocationPicker extends StatefulWidget {
  const PhoneLocationPicker({Key? key}) : super(key: key);

  @override
  State<PhoneLocationPicker> createState() => _PhoneLocationPickerState();
}

class _PhoneLocationPickerState extends State<PhoneLocationPicker> {
  final TextEditingController _searchController = TextEditingController();
  List<CountryCode> filteredCountries = countryCodes;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      filterCountries();
    });
  }

  void filterCountries() {
    List<CountryCode> allCountries = countryCodes;
    String searchTerm = _searchController.text.toLowerCase();
    if (searchTerm.isNotEmpty) {
      filteredCountries = allCountries
          .where((country) => country.name.toLowerCase().contains(searchTerm))
          .toList();
    } else {
      filteredCountries = allCountries;
    }
    setState(() {});
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          //search bar
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search by country name...',
              prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
            ),
          ),
          SizedBox(height: 15),
          Text("Select your country",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
          Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: filteredCountries.length,
              itemBuilder: ((context, index) {
                return Column(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context, filteredCountries[index]);
                      },
                      child: Row(
                        children: [
                          //logo
                          Container(
                            width: 30,
                            height: 30,
                            child:
                                Image.network(filteredCountries[index].logoUrl),
                          ),
                          SizedBox(width: 10),
                          //name
                          Text(filteredCountries[index].name,
                              style: TextStyle(
                                  fontSize: 15,
                                  letterSpacing: 0,
                                  fontWeight: FontWeight.w500)),
                          Spacer(),
                          //phone code
                          Text(filteredCountries[index].phoneCode,
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    Divider(),
                  ],
                );
              }),
            ),
          )
        ]),
      ),
    );
  }
}
