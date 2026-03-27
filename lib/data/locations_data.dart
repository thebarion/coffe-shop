import 'package:flutter/foundation.dart';

class LocationModel {
  final String id;
  final String city;
  final String province;
  final String address;
  final String phone;
  final String hours;
  final double lat;
  final double lng;

  const LocationModel({
    required this.city,
    required this.province,
    required this.address,
    required this.phone,
    required this.hours,
    required this.lat,
    required this.lng,
  }) : id = '$city, $address';
}

final List<LocationModel> locations = const [
  // ONTARIO
  LocationModel(city: 'Alliston', province: 'ON', address: '36 Young Street', phone: '705-250-3600', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 44.1535, lng: -79.8714),
  LocationModel(city: 'Ajax', province: 'ON', address: '60 Salem Road', phone: '905-239-5511', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.8504, lng: -79.0205),
  LocationModel(city: 'Burlington', province: 'ON', address: '1960 Appleby Line', phone: '905-335-0050', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.4006, lng: -79.7592),
  LocationModel(city: 'Burlington', province: 'ON', address: '390 Brant Street', phone: '905-637-2633', hours: 'Sun-Thurs: 7AM-10PM, Fri-Sat: 7AM-11PM', lat: 43.3208, lng: -79.7995),
  LocationModel(city: 'Cambridge', province: 'ON', address: '138 Main Street', phone: '519-267-7272', hours: 'Mon-Sun: 6:00 AM – 10:00 PM', lat: 43.3601, lng: -80.3123),
  LocationModel(city: 'Hamilton', province: 'ON', address: '140 Centennial Parkway N', phone: '289-389-2453', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.2336, lng: -79.7632),
  LocationModel(city: 'Kitchener', province: 'ON', address: '215 The Boardwalk, Unit 1', phone: '519-742-0698', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.4503, lng: -80.4832),
  LocationModel(city: 'Kitchener', province: 'ON', address: '1 King Street W', phone: '519-576-0999', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.4498, lng: -80.4890),
  LocationModel(city: 'London', province: 'ON', address: '260 Dundas Street', phone: '519-204-7212', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 42.9837, lng: -81.2497),
  LocationModel(city: 'Milton', province: 'ON', address: '265 Main Street E', phone: '905-875-4466', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.5136, lng: -79.8829),
  LocationModel(city: 'Mississauga', province: 'ON', address: '1220 Eglinton Avenue W', phone: '905-813-0330', hours: 'Sun-Thurs: 7AM-10PM, Fri-Sat: 7AM-11PM', lat: 43.5953, lng: -79.6705),
  LocationModel(city: 'Mississauga', province: 'ON', address: '515 Lakeshore Road E, Unit 101', phone: '905-990-6611', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.5491, lng: -79.5796),
  LocationModel(city: 'Mount Forest', province: 'ON', address: '122 Main Street S', phone: '519-323-3700', hours: 'Mon-Sun: 6:00 AM – 10:00 PM', lat: 43.9817, lng: -80.7365),
  LocationModel(city: 'Oshawa', province: 'ON', address: '555 Rossland Road E', phone: '905-240-4010', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.9254, lng: -78.8920),
  LocationModel(city: 'Sarnia', province: 'ON', address: '1249 London Road W', phone: '519-337-2222', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 42.9745, lng: -82.4066),
  LocationModel(city: 'Sarnia', province: 'ON', address: '130 Lochiel Street', phone: '519-336-0429', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 42.9709, lng: -82.3840),
  LocationModel(city: 'Stratford', province: 'ON', address: '69 Downie Street', phone: '519-275-2040', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.3700, lng: -80.9822),
  LocationModel(city: 'Woodstock', province: 'ON', address: '433 Dundas Street', phone: '519-537-2929', hours: 'Mon-Sun: 7:00 AM – 10:00 PM', lat: 43.1315, lng: -80.7572),

  // MANITOBA
  LocationModel(city: 'Brandon', province: 'MB', address: '510 1st Street', phone: '204-717-9100', hours: 'Mon-Fri: 6:30AM-9PM, Sat: 8AM-8PM, Sun: 8AM-8PM', lat: 49.8485, lng: -99.9501),
  LocationModel(city: 'Morden', province: 'MB', address: '301 Stephen Street', phone: '204-822-9422', hours: 'Mon-Fri: 7AM-10PM, Sat: 8AM-9PM, Sun: 9AM-6PM', lat: 49.1919, lng: -98.1006),
  LocationModel(city: 'Steinbach', province: 'MB', address: '327 Main Street', phone: '204-326-4565', hours: 'Mon-Fri: 7AM-10PM, Sat-Sun: 8AM-10PM', lat: 49.5258, lng: -96.6844),
  LocationModel(city: 'Winkler', province: 'MB', address: '955 Navigator Road', phone: '204-325-0285', hours: 'Mon-Fri: 7AM-10PM, Sat: 8AM-10PM, Sun: 8AM-9PM', lat: 49.1816, lng: -97.9386),
  LocationModel(city: 'Winnipeg', province: 'MB', address: '2864 Pembina Hwy #50', phone: '204-275-7555', hours: 'Mon-Fri: 6:30AM-9PM, Sat-Sun: 8AM-8PM', lat: 49.8151, lng: -97.1536),
];
