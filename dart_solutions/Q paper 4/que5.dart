void main() {
  // List of 7 friends' names
  List<String> friends = [
    "Aushfi",
    "Amit",
    "Farhan",
    "Fayez",
    "Shakil",
    "Jidan",
    "Messi",
  ];

  var namesStartingWithA = friends.where((name) => name.startsWith('A'));

  print("Friends list: $friends");
  print("Names starting with 'A': $namesStartingWithA");
}
