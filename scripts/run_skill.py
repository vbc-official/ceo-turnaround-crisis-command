#!/usr/bin/env python3
"""Python runner and input validator for ceo-turnaround-crisis-command."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "490",
  "slug": "ceo-turnaround-crisis-command",
  "title": "Bộ chỉ huy xử lý khủng hoảng thanh khoản và xoay chuyển tình thế doanh nghiệp",
  "description": "Quy trình điều hành khẩn cấp dành cho CEO khi doanh nghiệp rơi vào khủng hoảng dòng tiền, thua lỗ kéo dài hoặc sự cố truyền thông/vận hành nghiêm trọng: thiết lập phòng chiến tranh (War Room), kiểm soát tiền mặt 13 tuần, tái cấu trúc nợ và phục hồi.",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Số dư tiền mặt & Hạn mức tín dụng khả dụng",
      "detail": "Tiền mặt tại quỹ/ngân hàng không bị phong tỏa và hạn mức vay còn lại có thể giải ngân ngay."
    },
    {
      "field": "Danh sách công nợ phải trả & phải thu theo tuổi nợ",
      "detail": "Nợ lương, nợ thuế/BHXH, nợ ngân hàng, nợ nhà cung cấp thiết yếu và các khoản phải thu có khả năng đòi nhanh."
    },
    {
      "field": "Cơ cấu chi phí cố định & biến đổi hàng tháng",
      "detail": "Quỹ lương, tiền thuê mặt bằng, lãi vay, chi phí vận hành tối thiểu để duy trì lõi kinh doanh."
    },
    {
      "field": "Báo cáo lãi lỗ theo từng mảng/chi nhánh",
      "detail": "Xác định mảng nào đang tạo tiền mặt dương và mảng nào đang đốt tiền."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kích hoạt Phòng chỉ huy (War Room) và Đóng băng chi tiêu (Cash Freeze)",
      "actions": [
        "Thành lập tổ xử lý khủng hoảng gồm CEO, CFO/Kế toán trưởng và 1-2 lãnh đạo nòng cốt, họp ngắn 30 phút mỗi sáng hàng ngày.",
        "Lập tức dừng toàn bộ chi tiêu chưa cấp bách (tuyển dụng mới, CAPEX, marketing chưa ra tiền ngay, công tác phí) và đưa quyền duyệt chi về duy nhất CEO/CFO."
      ]
    },
    {
      "stepTitle": "Lập Bảng dòng tiền 13 tuần và Phân loại ưu tiên thanh toán",
      "actions": [
        "Xây dựng dự báo thu - chi tiền mặt chi tiết theo từng tuần trong 13 tuần tới dựa trên kịch bản thận trọng nhất.",
        "Xếp hạng ưu tiên chi tiền: (1) Lương nhân sự lõi & vận hành thiết yếu để tạo doanh thu, (2) Nhà cung cấp sống còn, (3) Thuế/BHXH và Ngân hàng (đàm phán giãn nợ), (4) Các khoản khác."
      ]
    },
    {
      "stepTitle": "Cắt lỗ nhanh và Tái cấu trúc danh mục sản phẩm/chi nhánh",
      "actions": [
        "Đóng cửa hoặc thanh lý ngay các chi nhánh, dự án, dòng sản phẩm có biên đóng góp (Contribution Margin) âm mà không thể hòa vốn trong 60 ngày.",
        "Chuyển hóa tài sản không cốt lõi (hàng tồn kho chậm luân chuyển, máy móc nhàn rỗi, mặt bằng dư) thành tiền mặt nhanh nhất có thể."
      ]
    },
    {
      "stepTitle": "Đàm phán chủ nợ, nhà cung cấp và tinh giản bộ máy hợp pháp",
      "actions": [
        "Chủ động gặp ngân hàng và chủ nợ lớn trước khi quá hạn với phương án trả nợ thực tế kèm bảng dòng tiền minh bạch để xin cơ cấu lại kỳ hạn nợ.",
        "Nếu buộc phải cắt giảm nhân sự, thực hiện đúng trình tự Luật Lao động 2019 (phương án sử dụng lao động, thông báo trước, trợ cấp mất việc) và truyền thông thẳng thắn để giữ chân nhân sự giỏi ở lại."
      ]
    },
    {
      "stepTitle": "Tập trung toàn lực vào doanh thu tạo tiền nhanh và Khôi phục niềm tin",
      "actions": [
        "Tập trung đội ngũ bán hàng vào nhóm khách hàng cũ dễ mua lại và các hợp đồng thu tiền trước/thu tiền ngay.",
        "Truyền thông nhất quán, minh bạch theo sự thật với nhân sự, khách hàng và cổ đông để chặn tin đồn thất thiệt."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 13 tuần: Trong khủng hoảng, báo cáo lãi lỗ (P&L) theo tháng là quá chậm; mọi quyết định phải dựa trên Bảng dòng tiền thực thu - thực chi theo tuần (13-Week Cash Flow).",
    "Quy tắc giữ lõi (Protect the Core): Cắt giảm chi phí phải bảo vệ bằng được năng lực tạo doanh thu cốt lõi và nhân sự A-player.",
    "Ưu tiên Biên đóng góp (Contribution Margin) dương: Chỉ giữ lại các đơn hàng có Giá bán > Chi phí biến đổi trực tiếp và thu tiền nhanh."
  ],
  "pitfalls": [
    "Chần chừ cắt lỗ quá lâu vì sĩ diện hoặc hy vọng phép màu thị trường tự hồi phục, khiến tiền mặt cạn kiệt hoàn toàn.",
    "Im lặng né tránh cuộc gọi của ngân hàng, nhà cung cấp và nhân viên khi chậm thanh toán, làm mất sạch uy tín để đàm phán.",
    "Cắt giảm chi phí dàn đều kiểu 'cào bằng' 20% mọi phòng ban thay vì cắt hẳn các mảng đốt tiền và giữ lại mảng sinh tiền."
  ],
  "checklist": [
    "Bảng dự báo dòng tiền 13 tuần (13-Week Cash Flow Forecast) cập nhật hàng tuần.",
    "Lệnh đóng băng chi tiêu (Spending Freeze Policy) và Bảng phân loại ưu tiên thanh toán.",
    "Kế hoạch cắt lỗ mảng/chi nhánh kém hiệu quả và thanh lý tài sản/tồn kho lấy tiền mặt.",
    "Bộ hồ sơ đàm phán giãn nợ ngân hàng/nhà cung cấp và phương án tái cấu trúc nhân sự đúng luật."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
