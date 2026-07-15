
const vatRate = 0.07;
final shopName = 'Dart Cafe';
void main(){
   print('ร้าน : $shopName , อัตราภาษี (vatRate) : $vatRate');
   print('---');

   List<String> categories = ['เครื่องดื่ม', 'ของคาว','ของหวาน'];
   Map<String , int> menu = {'ลาเต้': 55 , 'กาแฟ' : 40 , 'นมสด' :35 , 'มัทฉะ ' : 70};
  

   print('หมวดเมนู : $categories');
   print('จำนวนเมนูทั้งหมด : ${menu.length}');
   print('ราคา : $menu.[ลาเต้]');
   print('---');


   print('pอดสุทธิ (ไม่มีส่วนลด) : ');
   print('ยอดสุทธิ (มีส่วนลด) : ');
   print('---');

   
   print('ความยาวของคูปอง : ${coupon?.length}');
   print('คูปองหลังกำหนดค่า : ${coupon}');
}


void calTotal(double price, int qty , double discount){
   double totalprice = ((price * qty - discount) * (1 + vatRate));
  //return totalprice;
}

String? coupon ;
//String coupon = coupon?.length ?? 0;

