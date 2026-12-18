import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
