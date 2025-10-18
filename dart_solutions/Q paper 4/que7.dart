void main() {
  Map<String, String> contacts = {
    'Shakil': '017000890123',
    'Fayez': '018000780456',
    'Messi': '016009980789',
    'Ronaldo': '0178900012',
  };

  var keysWithLength4 = contacts.keys.where((key) => key.length == 4);
  print("Keys with length 4: $keysWithLength4");
}
