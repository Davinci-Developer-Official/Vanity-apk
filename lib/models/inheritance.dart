// first ineritance using parent constructor
class Check{
   int int1 = 1;
  Check(this.int1){
    print("first check");
    }
}

class First extends Check{
  String name = "Tom";
  First(int int1,this.name):super(int1){
    print("first name: $name && age: $int1 ");
  }

}

// direct inheritance named constructor
class Second{
    Second.check(){
      print("This is the second check");
    }
     
}

class Direct extends Second{
    Direct():super.check();

}

// inhering methods
class Third{
  String name ;
  int id;
  Third(this.name,this.id);
  void student(){
    print("checking for students");
  }
}

class Detail extends Third {
    Detail(String name, int id): super(name,id) ;
    void study(){
      print("student --$name is studying their id --$id");
    }
}

void main(){
  // Check initial = Check(1);
  // First fist = First(1,"John");
  // Direct direct = Direct();
  Detail detail = Detail("Brian", 234112);
  detail.study();
}