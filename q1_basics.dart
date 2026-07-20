const vatRate = 0.07;
void main(){
  final String shopName = 'Dart Cafe';
  print("ร้าน: $shopName");
  print("อัตราภาษี (vatRate): $vatRate");
  print("---");
  List<String> categories = ['เครื่องดื่ม','ของคาว','ของหวาน'];
  Map<String, int> menu = {'ลาเต้':55 ,'ข้าวผัด':60,'โกโก้':45,'โอริโอ้':30};
  print("หมวดเมนู: $categories");
  print("จำนวนเมนูทั้งหมด: ${menu.length}");
  print("ราคาลาเต้: ${menu['ลาเต้']} บาท");
  print("---");

  print('เมนูราคาตั้งแต่ 50 บาท ขึ้นไป:');
  for (var i in menu.entries){
    if ( i.value >= 50){
      print('${i.key} : ${i.value} บาท');
    }
  }
  print("---");
  double total = calTotal(price : 55, qty :2);
  double total2 = calTotal(price: 55,qty: 2, discount: 10);
  print('ยอดสุทธิ (ไม่รวมส่วนลด): $total บาท');
  print("ยอดสุทธิ (ส่วนลด 10 บาท): $total2 บาท");
  print("---");

  
  
  String? coupon;
  int middle_l = coupon?.length ?? 0;
  coupon ??= "NO-COUPON";
  
  print("ความยาวคูปอง: $middle_l ");
  print("คูปองหลังกำหนดค่า: $coupon");
  
  
}
double calTotal({required int price, required qty,double discount = 0}){
   return (price * qty - discount) * (1+vatRate); 
}


