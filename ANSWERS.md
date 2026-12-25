# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: อิลฮัม คำสีเขียว
รหัสนักศึกษา: 67115980
ค่าของฉันจาก `lib/config.dart:3`, `lib/config.dart:9` และ `lib/config.dart:12`: minTitle = 3 · maxPages = 600

## A1 · validation (Q1)

โค้ดของฉัน (`lib/validators.dart:5-10`):

```dart
String? validateTitle(String? v) {
  final title = v?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) return 'ชื่อต้องมีอย่างน้อย $minTitle ตัวอักษร';
  return null;
}
```

- input ที่ถูกปฏิเสธคือ `"ab"` ข้อความ error คือ `ชื่อต้องมีอย่างน้อย 3 ตัวอักษร` ตามภาพ `screenshots/s2_error.png`
- input ที่ผ่านพอดีขอบคือ `"  abc  "` ซึ่งผ่านการทดสอบ validator
- `trim()` ตัดช่องว่างหัวและท้ายก่อนตรวจความยาว จึงไม่นับช่องว่างเหล่านั้นรวมกับชื่อ

## A2 · setState (Q1)

- บรรทัดที่อัปเดตหลังรับผลอ่านจบคือ `lib/screens/home_screen.dart:40`: `setState(() => book.finished = true);`
- ทดลองแทนที่ด้วย `book.finished = true;` แล้วรัน widget test: หลังกลับจาก Detail หน้าจอยังแสดง `อ่านจบ 0/1 เล่ม` ไอคอนเดิม และชื่อไม่ถูกขีดฆ่า แม้ค่าใน object เปลี่ยน เพราะไม่ได้แจ้งให้ Home rebuild ผ่าน `setState` เมื่อมีการ rebuild ในภายหลัง หน้าจออาจแสดงค่าใหม่ได้
- คืน `setState` แล้วและรันทดสอบอีกครั้งผ่าน

## A3 · รับผลลัพธ์จาก Add (Q2)

โค้ดใน Home (`lib/screens/home_screen.dart:25-32`):

```dart
Future<void> _openAdd() async {
  final book = await Navigator.push<Book>(
    context,
    MaterialPageRoute(builder: (_) => const AddScreen()),
  );
  if (!mounted || book == null) return;
  setState(() => _books.add(book));
}
```

- เมื่อกด Back จากหน้า Add โดยไม่ส่งผลกลับ ค่า `book` เป็น `null` และเงื่อนไข `lib/screens/home_screen.dart:30` ทำให้ไม่เพิ่มหนังสือ
- หลัง `await` หน้า Home อาจถูกนำออกจาก widget tree ระหว่างรอ จึงตรวจ `mounted` ก่อนเรียก `setState`

## A4 · ข้อมูลระหว่างหน้า (Q2)

- Home ส่ง `Book` ของแถวที่เลือกให้ `DetailScreen` ผ่าน constructor ที่ `lib/screens/home_screen.dart:34-37`; หน้า Detail รับและเก็บใน field ที่ `lib/screens/detail_screen.dart:7-9`
- Detail ส่ง `true` กลับด้วย `Navigator.pop(context, true)` ที่ `lib/screens/detail_screen.dart:23`; Home ตรวจผลและอัปเดตหนังสือที่ `lib/screens/home_screen.dart:39-40`
- รายการ `_books` อยู่ใน `_HomeScreenState` ที่ `lib/screens/home_screen.dart:22-23` เพราะ Home เป็นเจ้าของและแสดงรายการ ส่วน Add ใช้สร้างหนังสือหนึ่งเล่มแล้วส่งกลับ ไม่ต้องเก็บรายการซ้ำ
- controller ทั้งสองถูก dispose ที่ `lib/screens/add_screen.dart:21-25`

## การใช้ AI และแหล่งข้อมูล

- ใช้ ChatGPT ช่วยอ่าน starter วางแนวทาง เขียนโค้ด ทดสอบ และร่างคำตอบ; ใช้ README ของ starter และ Lab L4 เป็นข้อมูลประกอบ
- ตรวจผลด้วย widget tests และทดสอบแอปบน Chrome รวมถึงทดลองนำ `setState` ออกแล้วใส่กลับตามที่ระบุใน A2
