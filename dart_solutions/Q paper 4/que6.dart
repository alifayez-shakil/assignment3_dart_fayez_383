void main() {
  // Create a map with name, address, age, and country
  Map<String, dynamic> person = {
    "name": "Fayez Ali Shakil",
    "address": "Sylhet, Bangladesh",
    "age": 22,
    "country": "Bangladesh",
  };

  print("Before update:");
  print(person);

  // Update the country
  person["country"] = "United Kingdom";

  print("\nAfter update:");
  person.forEach((key, value) {
    print("$key: $value");
  });
}
