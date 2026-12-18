# Bộ chỉ huy xử lý khủng hoảng thanh khoản và xoay chuyển tình thế doanh nghiệp

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-turnaround-crisis-command` | **Giấy phép:** MIT

Quy trình điều hành khẩn cấp dành cho CEO khi doanh nghiệp rơi vào khủng hoảng dòng tiền, thua lỗ kéo dài hoặc sự cố truyền thông/vận hành nghiêm trọng: thiết lập phòng chiến tranh (War Room), kiểm soát tiền mặt 13 tuần, tái cấu trúc nợ và phục hồi.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Bộ chỉ huy xử lý khủng hoảng thanh khoản và xoay chuyển tình thế doanh nghiệp** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp đối mặt nguy cơ mất khả năng thanh toán trong 30-90 ngày tới, nợ đến hạn ngân hàng/nhà cung cấp tăng cao.
- Doanh thu sụt giảm đột ngột > 30% do biến cố thị trường, mất đối tác lớn hoặc khủng hoảng truyền thông diện rộng.
- CEO cần chuyển trạng thái từ điều hành tăng trưởng sang chế độ sinh tồn và tái cấu trúc toàn diện (Turnaround).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-turnaround-crisis-command` để thực hiện: Bộ chỉ huy xử lý khủng hoảng thanh khoản và xoay chuyển tình thế doanh nghiệp."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Bộ chỉ huy xử lý khủng hoảng thanh khoản và xoay chuyển tình thế doanh nghiệp."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Bộ chỉ huy xử lý khủng hoảng thanh khoản và xoay chuyển tình thế doanh nghiệp."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nguyên tắc quản trị khủng hoảng thanh khoản (Cash-is-King) và Dự báo dòng tiền cuốn chiếu 13 tuần (13-Week Cash Flow Forecast).
- Luật Phá sản 2014 (nghĩa vụ nhận diện tình trạng mất khả năng thanh toán và phương án phục hồi hoạt động kinh doanh).
- Bộ luật Lao động 2019 (quy trình thay đổi cơ cấu, tinh giản lao động hợp pháp khi doanh nghiệp gặp khó khăn kinh tế).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Số dư tiền mặt & Hạn mức tín dụng khả dụng** | Tiền mặt tại quỹ/ngân hàng không bị phong tỏa và hạn mức vay còn lại có thể giải ngân ngay. |
| **Danh sách công nợ phải trả & phải thu theo tuổi nợ** | Nợ lương, nợ thuế/BHXH, nợ ngân hàng, nợ nhà cung cấp thiết yếu và các khoản phải thu có khả năng đòi nhanh. |
| **Cơ cấu chi phí cố định & biến đổi hàng tháng** | Quỹ lương, tiền thuê mặt bằng, lãi vay, chi phí vận hành tối thiểu để duy trì lõi kinh doanh. |
| **Báo cáo lãi lỗ theo từng mảng/chi nhánh** | Xác định mảng nào đang tạo tiền mặt dương và mảng nào đang đốt tiền. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Số dư tiền mặt & Hạn mức tín dụng khả dụng": "<Tiền mặt tại quỹ/ngân hàng không bị phong tỏa và>",
  "Danh sách công nợ phải trả & phải thu theo tuổi nợ": "<Nợ lương, nợ thuế/BHXH, nợ ngân hàng, nợ nhà cun>",
  "Cơ cấu chi phí cố định & biến đổi hàng tháng": "<Quỹ lương, tiền thuê mặt bằng, lãi vay, chi phí >",
  "Báo cáo lãi lỗ theo từng mảng/chi nhánh": "<Xác định mảng nào đang tạo tiền mặt dương và mản>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kích hoạt Phòng chỉ huy (War Room) và Đóng băng chi tiêu (Cash Freeze)
  - Thành lập tổ xử lý khủng hoảng gồm CEO, CFO/Kế toán trưởng và 1-2 lãnh đạo nòng cốt, họp ngắn 30 phút mỗi sáng hàng ngày.
  - Lập tức dừng toàn bộ chi tiêu chưa cấp bách (tuyển dụng mới, CAPEX, marketing chưa ra tiền ngay, công tác phí) và đưa quyền duyệt chi về duy nhất CEO/CFO.

### Bước 2: Lập Bảng dòng tiền 13 tuần và Phân loại ưu tiên thanh toán
  - Xây dựng dự báo thu - chi tiền mặt chi tiết theo từng tuần trong 13 tuần tới dựa trên kịch bản thận trọng nhất.
  - Xếp hạng ưu tiên chi tiền: (1) Lương nhân sự lõi & vận hành thiết yếu để tạo doanh thu, (2) Nhà cung cấp sống còn, (3) Thuế/BHXH và Ngân hàng (đàm phán giãn nợ), (4) Các khoản khác.

### Bước 3: Cắt lỗ nhanh và Tái cấu trúc danh mục sản phẩm/chi nhánh
  - Đóng cửa hoặc thanh lý ngay các chi nhánh, dự án, dòng sản phẩm có biên đóng góp (Contribution Margin) âm mà không thể hòa vốn trong 60 ngày.
  - Chuyển hóa tài sản không cốt lõi (hàng tồn kho chậm luân chuyển, máy móc nhàn rỗi, mặt bằng dư) thành tiền mặt nhanh nhất có thể.

### Bước 4: Đàm phán chủ nợ, nhà cung cấp và tinh giản bộ máy hợp pháp
  - Chủ động gặp ngân hàng và chủ nợ lớn trước khi quá hạn với phương án trả nợ thực tế kèm bảng dòng tiền minh bạch để xin cơ cấu lại kỳ hạn nợ.
  - Nếu buộc phải cắt giảm nhân sự, thực hiện đúng trình tự Luật Lao động 2019 (phương án sử dụng lao động, thông báo trước, trợ cấp mất việc) và truyền thông thẳng thắn để giữ chân nhân sự giỏi ở lại.

### Bước 5: Tập trung toàn lực vào doanh thu tạo tiền nhanh và Khôi phục niềm tin
  - Tập trung đội ngũ bán hàng vào nhóm khách hàng cũ dễ mua lại và các hợp đồng thu tiền trước/thu tiền ngay.
  - Truyền thông nhất quán, minh bạch theo sự thật với nhân sự, khách hàng và cổ đông để chặn tin đồn thất thiệt.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc 13 tuần: Trong khủng hoảng, báo cáo lãi lỗ (P&L) theo tháng là quá chậm; mọi quyết định phải dựa trên Bảng dòng tiền thực thu - thực chi theo tuần (13-Week Cash Flow).
- Quy tắc giữ lõi (Protect the Core): Cắt giảm chi phí phải bảo vệ bằng được năng lực tạo doanh thu cốt lõi và nhân sự A-player.
- Ưu tiên Biên đóng góp (Contribution Margin) dương: Chỉ giữ lại các đơn hàng có Giá bán > Chi phí biến đổi trực tiếp và thu tiền nhanh.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chần chừ cắt lỗ quá lâu vì sĩ diện hoặc hy vọng phép màu thị trường tự hồi phục, khiến tiền mặt cạn kiệt hoàn toàn.
- [!] Im lặng né tránh cuộc gọi của ngân hàng, nhà cung cấp và nhân viên khi chậm thanh toán, làm mất sạch uy tín để đàm phán.
- [!] Cắt giảm chi phí dàn đều kiểu 'cào bằng' 20% mọi phòng ban thay vì cắt hẳn các mảng đốt tiền và giữ lại mảng sinh tiền.

### Checklist đầu ra bắt buộc
- [ ] Bảng dự báo dòng tiền 13 tuần (13-Week Cash Flow Forecast) cập nhật hàng tuần.
- [ ] Lệnh đóng băng chi tiêu (Spending Freeze Policy) và Bảng phân loại ưu tiên thanh toán.
- [ ] Kế hoạch cắt lỗ mảng/chi nhánh kém hiệu quả và thanh lý tài sản/tồn kho lấy tiền mặt.
- [ ] Bộ hồ sơ đàm phán giãn nợ ngân hàng/nhà cung cấp và phương án tái cấu trúc nhân sự đúng luật.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-turnaround-crisis-command.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-turnaround-crisis-command` (Windows) hoặc `~/.gemini/config/plugins/ceo-turnaround-crisis-command` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-turnaround-crisis-command/` vào `.agents/skills/ceo-turnaround-crisis-command` hoặc `.claude/skills/ceo-turnaround-crisis-command`.

### Cấu trúc tệp trong Repository
```text
ceo-turnaround-crisis-command/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-turnaround-crisis-command/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
