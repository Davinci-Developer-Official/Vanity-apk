abstract class Animals{
  void sound();//absctract method

}
class Bird extends Animals {
  void sound(){
    print("birds chirp");
  }
}

void Sounds(Animals animals){
  animals.sound();
}

abstract class Payment{
  int amount ;
  Payment(this.amount);
  void payment();
}
class Mpesa extends Payment{
  Mpesa(int amount):super(amount);
  void payment(){
    print("payment amount $amount successful via Mpesa ");
  }
}

class Paypal extends Payment{
  Paypal(int amount):super(amount);
  void payment(){
    print("payment amount $amount successful via Paypal ");
  }
}

abstract class Users{
  String name ;
  Users(this.name);
  void users();
}

class NewUser extends Users {
  NewUser(String name): super(name);
  void users(){
    print("user added $name");
  }
}

 class Records extends Payment implements Users{
    @override
    String name;

    Records(String this.name,int amount):super(amount);
    @override
    void users(){
      print("The user $name is available");
    }
    @override
    void payment(){
      print("The amount $amount recorded for $name ");
    }

}

void AddRecord(Records record) {
  record.users();
  record.payment();
}

void main(){
  // Sounds(Bird());
  var record1 = Records("Thomas", 2000);
  AddRecord(record1);
}