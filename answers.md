# Lab L3 · answers.md

ชื่อ-สกุล: อิลฮัม คำสีเขียว
รหัสนักศึกษา: 67115980
ลิงก์ repo: https://github.com/OnisawanO/lab01_profile/tree/lab3

## Q1 · Requirement → โค้ด

เลือก **AC3 (Student ID)**

- **บรรทัดใน `lib/validators.dart` ที่ทำให้ผ่าน**:
  - บรรทัดที่ 5 (`final _digits = RegExp(r'^\d+$');`) และฟังก์ชัน `validateStudentId` บรรทัดที่ 15–21
  - บรรทัดที่ 18 (`if (!_digits.hasMatch(text)) return 'Digits only';`) ตรวจกรณีมีตัวอักษรหรือสัญลักษณ์อื่นปน เช่น `"66a2345"`
  - บรรทัดที่ 19 (`if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';`) ตรวจความยาวต้องอยู่ระหว่าง 7–10 หลัก เช่น `"661234"` (6 หลัก) จะไม่ผ่าน
- **Test ที่ตรวจสอบ AC3**:
  - Unit tests ใน `test/validators_test.dart`: `'AC3: student ID with a letter is Digits only'` และ `'AC3: 6 and 11 digits are rejected, 7 and 10 are OK'`
  - Widget test ใน `test/register_page_test.dart`: `'AC3: student ID errors'`
  - และตารางทดสอบด้านล่างแถว AC3 ทั้ง 2 แถว
- **ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี”**:
  - แก้ใน `lib/validators.dart` บรรทัดที่ 19 จาก `if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';` เป็น `if (text.length != 8) return 'Must be 8 digits';` (ปรับข้อความ error ให้ตรงตาม requirement ใหม่)
  - จากนั้นอัปเดต test ใน `test/validators_test.dart` และ `test/register_page_test.dart` ให้ตรวจค่าขอบ 7 และ 9 หลักเป็นไม่ผ่าน และ 8 หลักเป็นผ่าน พร้อมแก้ข้อความ error ที่คาดหวังให้ตรงกัน

## Q2 · Event flow

ลำดับการทำงานตั้งแต่กดปุ่ม **Register** จนเห็น **SnackBar** ใน `lib/main.dart`:
1. ผู้ใช้แตะปุ่ม `FilledButton` (`Register`, บรรทัดที่ 88–91) ซึ่งผูก `onPressed: _register` ไว้
2. `_register()` (บรรทัดที่ 45–56) เรียก `_formKey.currentState!.validate()` (บรรทัดที่ 46) ทำให้ `Form` ไปเรียก `validator` ของ `TextFormField` ทั้ง 4 ช่อง (`validateName`, `validateStudentId`, `validateEmail`, `validateYear`)
3. หากมีช่องใดคืนข้อความ error (ไม่เป็น `null`) `validate()` จะคืน `false`, แสดงข้อความ error สีแดงใต้ช่องนั้น แล้ว `return;` ออกจากฟังก์ชันทันที
4. หากผ่านทุกช่อง (`validate()` คืน `true`) โค้ดจะอ่านค่า `name = _name.text.trim()` และ `id = _id.text.trim()` (บรรทัดที่ 47–48)
5. เรียก `setState(() => _count++);` (บรรทัดที่ 49) เพื่อเพิ่มตัวนับและสั่งให้ `build()` ทำงานใหม่ ทำให้ `Text('Registered: $_count')` (บรรทัดที่ 93) อัปเดตบนหน้าจอ
6. เรียก `ScaffoldMessenger.of(context).showSnackBar(...)` (บรรทัดที่ 50–52) แสดง SnackBar ข้อความ `'Registered: $name ($id)'`
7. วนลูปเรียก `c.clear()` บน controller ทั้ง 4 ตัว (`_name`, `_id`, `_email`, `_year`, บรรทัดที่ 53–55) เพื่อล้างช่องกรอกทั้งหมด

**ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง SnackBar ไม่ต้อง**:
- `_count` เป็นตัวแปร state ใน `_RegisterPageState` ที่ถูกนำไปแสดงผลผ่าน `build()` ถ้าเพิ่มค่า `_count++` นอก `setState` ค่าในตัวแปรจะเปลี่ยนแต่ Flutter จะไม่รู้ว่าต้อง rebuild วิดเจ็ต ทำให้ตัวเลขบนหน้าจอไม่เปลี่ยน
- ส่วน `ScaffoldMessenger.of(context).showSnackBar(...)` ไม่ได้แก้ state ของ `_RegisterPageState` แต่เป็นการส่งคำสั่งไปให้ `ScaffoldMessengerState` ที่ครอบอยู่ด้านบนของ widget tree จัดการแสดงและอัปเดตหน้าจอของ SnackBar เองโดยตรง จึงไม่ต้องห่อด้วย `setState`

## Q3 · ลำดับการตรวจและค่าขอบ

**ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้**:
- เพื่อให้แต่ละเงื่อนไขตั้งอยู่บนสมมติฐานว่าเงื่อนไขก่อนหน้าผ่านแล้ว และแสดงข้อความ error ที่ตรงสาเหตุที่สุด:
  1. ต้องตรวจ **ว่าง (`text.isEmpty`)** ก่อน เพราะถ้าผู้ใช้ยังไม่กรอกอะไรเลยแล้วข้ามไปตรวจ regex หรือความยาว ค่า `""` จะขึ้น `'Digits only'` หรือ `'Must be 7–10 digits'` แทนที่จะแจ้งว่า `'Required'`
  2. ต้องตรวจ **ตัวเลข (`_digits.hasMatch(text)`)** ก่อน **ความยาว** เพราะถ้าผู้ใช้พิมพ์ `"66a234"` (มีตัวอักษรและยาว 6 ตัว) การตรวจตัวเลขก่อนจะแจ้ง `'Digits only'` ได้ตรงประเด็น และมั่นใจว่าข้อความเป็นตัวเลขล้วนแล้วจริง ๆ ก่อนเช็กจำนวนหลัก

**ค่าขอบที่เลือกทดสอบ**:
- **Year (ช่วงที่รับได้คือ 1–8)**:
  1. `0` — เป็นค่านอกช่วงที่ติดขอบล่างที่สุด เลือกเพื่อเช็กว่าเงื่อนไข `< 1` ปฏิเสธค่า 0 และคืน `'Must be 1–8'`
  2. `8` — เป็นค่าสูงสุดที่ยังอยู่ในช่วง เลือกเพื่อเช็กว่าเงื่อนไขใช้ `> 8` (ไม่เผลอเขียนเป็น `>= 8`) และยอมรับค่า 8 ได้โดยไม่เกิด error
- **Student ID (ช่วงที่รับได้คือ 7–10 หลัก)**:
  1. `"661234"` (6 หลัก) — สั้นกว่าขอบล่าง 1 หลัก เลือกเพื่อเช็กว่าเงื่อนไข `< 7` ปฏิเสธและคืน `'Must be 7–10 digits'`
  2. `"6612345678"` (10 หลัก) — ความยาวสูงสุดที่ยอมรับได้ เลือกเพื่อเช็กว่าเงื่อนไขใช้ `> 10` (ไม่เผลอเขียนเป็น `>= 10`) และผ่านการตรวจได้จริง

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| AC1 | ทุกช่องว่าง กด Register | “Required” 4 ช่อง ไม่มี SnackBar | แสดง “Required” ครบทั้ง 4 ช่อง ไม่มี SnackBar และตัวนับยังเป็น “Registered: 0” |
| AC2 | Name “  Nok  ” ช่องอื่นถูก | SnackBar “Registered: Nok (6612345)” | แสดง SnackBar “Registered: Nok (6612345)” โดยตัดช่องว่างหัวท้ายของชื่อออก |
| AC3 | Student ID “66a2345” | “Digits only” | แสดง “Digits only” ใต้ช่อง Student ID และไม่มี SnackBar |
| AC3 | Student ID “661234” (6 หลัก) | “Must be 7–10 digits” | แสดง “Must be 7–10 digits” ใต้ช่อง Student ID และไม่มี SnackBar |
| AC4 | Email “nok@mail” | “Invalid email” | แสดง “Invalid email” ใต้ช่อง Email และไม่มี SnackBar |
| AC5 | Year 0 แล้ว 9 | “Must be 1–8” ทั้งสองค่า | แสดง “Must be 1–8” ทั้งกรณีกรอก 0 และ 9 |
| AC5 | Year 1 แล้ว 8 | ผ่าน ไม่มี error | ผ่านทั้งค่า 1 และ 8 ไม่มีข้อความ error |
| AC6 | กรอกถูกทุกช่อง กด Register | SnackBar ช่องว่างหมด “Registered: 1” | แสดง SnackBar “Registered: Nok (6612345)” ล้างช่องกรอกทั้ง 4 ช่องจนว่าง และตัวนับเปลี่ยนเป็น “Registered: 1” |

## การใช้ AI

ใช้ Antigravity ช่วยตรวจโครงสร้างงาน แนะนำและเขียนโค้ดใน `lib/validators.dart` และ `lib/main.dart`, รัน `flutter test` ตรวจสอบให้ผ่านครบทุกเคส และช่วยร่างคำตอบใน `answers.md` โดยตรวจสอบความถูกต้องและทำความเข้าใจโค้ดทุกส่วนด้วยตนเองแล้ว
