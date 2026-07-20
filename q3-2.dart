
Future<Map<String, dynamic>> frechOrder(int orderID) async { //ค่าชนิดใดก็ได้เลยใช้ dynamic
 await Future.delayed(Duration(seconds: 2));
 if (orderID <= 0){
  throw Exception("รหัสคำสั่งซื้อไม่ถูกต้อง");
 } else {
  return {'id': 7 , 'menu' : 'ลาเต้' , 'total' : 65.0};
 }
}
void main() async{
  print("เริ่มโหลดข้อมูล...");
  try{ //กรณีที่ไม่เกิดข้อผิดพลาด
    Map<String,dynamic> result = await frechOrder(7); //ข้างหน้าขึ้นอยู่กับค่าที่กำหนดมาตั้งแต่ต้นจึงใช้ int ไม่ได้
    print("$result");

  } catch (e){
    print("เกิดข้อผิดพลาด Exception: $e");

  } finally {
    print("จบรายการ");
    print("---");
  }
  
  try { //กรณีที่ error
    Map<String , dynamic> result = await frechOrder(0);
    print('$result');
  } catch (e){
    print('เกิดข้อผิดพลาด: $e');
  } finally {
    print('จบรายการ');
    print('---');
  }

  await for (String order in trackOder()){
    print("สถานะ: $order");
  } 
  print('ติดตามสถานะเสร็จสิ้น');

}
Stream<String> trackOder() async* {
  await Future.delayed(Duration(seconds: 1));
  yield 'รับออเดอร์แล้ว';
  await Future.delayed(Duration(seconds: 1));
  yield 'กำลังจัดทำ' ;
  await Future.delayed(Duration(seconds: 1));
  yield 'จัดส่งเรียบร้อย' ;

}

