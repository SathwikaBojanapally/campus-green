class Department {
  final String id;
  final String name;
  const Department(this.id, this.name);
}

const List<Department> departments = [
  Department('cse', 'Computer Science & Engineering'),
  Department('ece', 'Electronics & Communication'),
  Department('mech', 'Mechanical Engineering'),
  Department('civil', 'Civil Engineering'),
  Department('eee', 'Electrical & Electronics'),
  Department('it', 'Information Technology'),
  Department('mba', 'Management Studies'),
  Department('commerce', 'Commerce'),
  Department('science', 'Science & Humanities'),
  Department('other', 'Other / Not listed'),
];

const List<String> years = ['1st Year', '2nd Year', '3rd Year', '4th Year', 'PG', 'Faculty'];

class Locality {
  final String id;
  final String name;
  final double lat;
  final double lng;
  const Locality(this.id, this.name, this.lat, this.lng);
}

const List<Locality> localities = [
  Locality('uppal', 'Uppal', 17.3919, 78.5585),
  Locality('kukatpally', 'Kukatpally', 17.4512, 78.4036),
  Locality('ameerpet', 'Ameerpet', 17.4375, 78.4483),
  Locality('secunderabad', 'Secunderabad', 17.4399, 78.4983),
  Locality('gachibowli', 'Gachibowli', 17.4399, 78.3484),
  Locality('madhapur', 'Madhapur', 17.4487, 78.3908),
  Locality('dilsukhnagar', 'Dilsukhnagar', 17.3686, 78.5119),
  Locality('lb-nagar', 'LB Nagar', 17.3411, 78.5493),
  Locality('miyapur', 'Miyapur', 17.4932, 78.3752),
  Locality('medchal', 'Medchal', 17.6274, 78.4199),
  Locality('campus-area', 'Campus Area', 17.3921, 78.5412),
  Locality('hitech-city', 'HITEC City', 17.4512, 78.3790),
  Locality('kondapur', 'Kondapur', 17.4595, 78.3601),
  Locality('jubilee-hills', 'Jubilee Hills', 17.4329, 78.4081),
  Locality('banjara-hills', 'Banjara Hills', 17.4170, 78.4480),
  Locality('begumpet', 'Begumpet', 17.4310, 78.4700),
  Locality('shamshabad', 'Shamshabad', 17.2980, 78.4210),
  Locality('kompally', 'Kompally', 17.5570, 78.4560),
];

class Perk {
  final String id;
  final String name;
  final int cost;
  final String emoji;
  final String description;
  const Perk(this.id, this.name, this.cost, this.emoji, this.description);
}

const List<Perk> perks = [
  Perk('coffee', 'Free canteen coffee', 30, '☕', 'A warm cup on your next campus break.'),
  Perk('sapling', 'Free tree sapling', 40, '🌱', 'Grow a little green on campus or at home.'),
  Perk('stationery', 'Stationery pack', 75, '✏️', 'A handy pack for your classes.'),
];
