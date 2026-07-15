class MenuItem{
  String? name;
  double?  baseprice ;

  void price(){
   print('$name :$baseprice');
  }

  void show(){
    //name n1 = ;
    
  }
}

class drink extends MenuItem {
  int? topping;
}

void main(){
  drink d = drink();
  d.name = 'ลาเต้';
  d.baseprice = 65.0 ; 
  d.topping = 5;
  d.price();
}