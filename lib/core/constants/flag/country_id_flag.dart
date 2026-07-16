// ignore_for_file: unnecessary_this

Map <String , dynamic> _countryIdWithFlag = {
  "18":  "assets/country_flag/austria.svg",
  "278": "assets/country_flag/canada.svg",
  "275": "assets/country_flag/cyprus.svg",
  "86":  "assets/country_flag/french.svg",
  "91":  "assets/country_flag/germany.svg",
  "99":  "assets/country_flag/greece.svg",
  "123": "assets/country_flag/italy.svg",
  "192": "assets/country_flag/portugal.svg",
  "198": "assets/country_flag/south_africa.svg",
  "223": "assets/country_flag/spain.svg",
  "197": "assets/country_flag/united_kingdom.svg",
  "17":  "assets/country_flag/australia-flag-circular-17749.svg",
  "119": "assets/country_flag/ireland.svg",
  "277": "assets/country_flag/belgium.svg",
  "79":  "assets/country_flag/estonia.svg",
  "85":  "assets/country_flag/finland.svg",
  "288": "assets/country_flag/latvia.svg",
  "137": "assets/country_flag/lithuania.svg",
  "138": "assets/country_flag/luxembourg.svg",
  "147": "assets/country_flag/malta.svg",
  "287": "assets/country_flag/netherlands.svg",
  "218": "assets/country_flag/singapore.svg",
  "221" : "assets/country_flag/slovenia.svg",
  "281" : "assets/country_flag/croatia.svg",
  "220" : "assets/country_flag/slovakia.svg",
  // receiver country flags
  "23":  "assets/country_flag/bangladesh.svg",
  "115": "assets/country_flag/india.svg",
  "179": "assets/country_flag/pakistan.svg",
  "224": "assets/country_flag/srilankan.svg",
  "167": "assets/country_flag/nepal.svg",
  "170": "assets/country_flag/nigeria.svg",
  "143": "assets/country_flag/malawi.svg",
  'DEMO': "assets/country_flag/demo_flag.svg",
};


extension CountryIdFlagExtension on String {
   String get tocountryIdFlag {
      return _countryIdWithFlag[this.toString()] ?? _countryIdWithFlag["DEMO"];
   }
}
