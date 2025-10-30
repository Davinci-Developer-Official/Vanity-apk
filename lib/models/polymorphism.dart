class Animals{
  void action(){
    print("The animals do this");
  }
}

class Dog extends Animals{
  // Dog.action();
  @override
  void action(){
    print("Dog barks");
  }
}

class Cat extends Animals{
  // Cat.action():super.action();
  @override
  void action(){
    print("cat meows");
  }

}

class Payment{
  Payment();
  void message(){print("payment processing");}
}
class Mpesa extends Payment{
  @override
  void message(){print("paying using mpesa");}
}
class Paypal extends Payment{
  @override
  void message(){print("paying using paypal");}
}

void MakePayment(Payment payment){
  return payment.message();
}

void main(){
  // List<Animals> animals = [Dog(),Cat(),Animals()];
  // for(var animal in animals){
  //   animal.action();
  // }

  //individual calling using class based variable
  Payment method ;
  method = Mpesa();
  method.message();

  //using a call function make payment;
  MakePayment(Paypal());
  
  }