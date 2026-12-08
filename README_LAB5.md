# LAB 5 - Hàm băm, chứng chỉ số, BCrypt
Java 17, Maven, Swing; package `week_05`. Giao diện viết bằng Java thay cho NetBeans GUI Builder.

## Chạy IntelliJ IDEA
1. Giải nén, File > Open > chọn thư mục LAB5_HamBam hoặc pom.xml; mở dưới dạng project Maven.
2. File > Project Structure > Project SDK: JDK 17 (hoặc mới hơn). Reload All Maven Projects trong cửa sổ Maven.
3. Mở src/main/java/week_05/frm_Menu.java, bấm Run cạnh main. Hoặc terminal: `mvn clean compile exec:java`.

## SQL Server
Chạy 03_SQL_SERVER/01_TAO_CSDL.sql rồi 02_TAO_TAI_KHOAN.sql bằng tài khoản quản trị (SSMS hoặc công cụ SQL hỗ trợ GO). Bật TCP/IP, cổng 14333 hoặc nhập cổng thực tế, SQL authentication. Trong menu chọn Kết nối SQL Server, nhập 127.0.0.1, 14333, LAB5_HamBam, lab5_user, mật khẩu LabUser@2026 (chỉ dùng lab cục bộ), Test Connection. Không lưu mật khẩu SQL trong Java. Chạy 03_KIEM_TRA.sql để kiểm tra ba bảng. Các chức năng hash, chứng chỉ và BCrypt cục bộ vẫn dùng được khi chưa kết nối, nhưng không lưu lịch sử hoặc đăng ký/đăng nhập SQL được.

## Kiểm thử và chụp ảnh
- 5.1: abc -> 900150983cd24fb0d6963f7d28e17f72; abd và chuỗi rỗng để so sánh.
- 5.2: abc -> SHA-1 40, SHA-256 64, SHA-512 128 ký tự HEX. Thử abd và văn bản tiếng Việt.
- 5.3: Choose File chọn samples/hopdong.txt, File Hash, Save Hash, Verify Hash -> MATCH. Sửa số tiền, lưu tệp, Verify Hash -> MISMATCH. Khôi phục đúng nội dung -> MATCH.
- 5.4: Generate Certificate với mẫu lab5.local, Save Certificate. Chứng chỉ tự ký RSA 2048, SHA256withRSA, 365 ngày. File PEM có thể đổi đuôi .crt để xem bằng công cụ chứng chỉ. Chỉ phục vụ học tập.
- 5.5: sinhvien01, MatKhau@123, Hash Password hai lần (hash khác nhau), Verify Password đúng rồi sai, Register SQL, Login SQL đúng rồi sai.
- Xem lịch sử băm và chạy 03_KIEM_TRA.sql.

## Lưu ý kiểm tra
Đã kiểm tra biên dịch Java bằng thư viện BouncyCastle 1.80 có sẵn và stub BCrypt chỉ ở môi trường kiểm tra (không nằm trong project). Smoke test MD5/SHA/file/X.509 chạy thật. Chưa kiểm thử Maven với đúng dependency trong pom, BCrypt thật, giao diện desktop hoặc SQL Server do môi trường không có Maven, jBCrypt, màn hình và SQL Server. IntelliJ cần tải dependency từ Maven Central. MD5/SHA-1 chỉ để học; trustServerCertificate=true chỉ dành cho SQL Server lab.
