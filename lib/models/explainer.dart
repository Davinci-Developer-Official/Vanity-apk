
// Used for data classes;
// Middleware or data layer is written as pure Dart logic (blueprint);

class Explanation {
  String msg1;
  String msg2;

  // Constructor
  Explanation(this.msg1, this.msg2);

  // Method
  String message() {
    print("Our purpose is $msg1 and our goal is $msg2");
    return "Our purpose is $msg1 and our goal is $msg2";
  }
}

void main() {
  Explanation explain = Explanation(
    "used for data classes",
    "middleware or data layer is in pure dart class logic blueprint",
  );

  explain.message();
}
