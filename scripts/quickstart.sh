#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="490"
SKILL_SLUG="ceo-turnaround-crisis-command"
REPO_URL="https://github.com/vbc-official/ceo-turnaround-crisis-command.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Số dư tiền mặt & Hạn mức tín dụng khả dụng" "Tiền mặt tại quỹ/ngân hàng không bị phong tỏa và hạn mức vay còn lại có thể giải ngân ngay."
  printf '  - %s: %s\n' "Danh sách công nợ phải trả & phải thu theo tuổi nợ" "Nợ lương, nợ thuế/BHXH, nợ ngân hàng, nợ nhà cung cấp thiết yếu và các khoản phải thu có khả năng đòi nhanh."
  printf '  - %s: %s\n' "Cơ cấu chi phí cố định & biến đổi hàng tháng" "Quỹ lương, tiền thuê mặt bằng, lãi vay, chi phí vận hành tối thiểu để duy trì lõi kinh doanh."
  printf '  - %s: %s\n' "Báo cáo lãi lỗ theo từng mảng/chi nhánh" "Xác định mảng nào đang tạo tiền mặt dương và mảng nào đang đốt tiền."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng dự báo dòng tiền 13 tuần (13-Week Cash Flow Forecast) cập nhật hàng tuần."
  printf '%s\n' "2. [ ] Lệnh đóng băng chi tiêu (Spending Freeze Policy) và Bảng phân loại ưu tiên thanh toán."
  printf '%s\n' "3. [ ] Kế hoạch cắt lỗ mảng/chi nhánh kém hiệu quả và thanh lý tài sản/tồn kho lấy tiền mặt."
  printf '%s\n' "4. [ ] Bộ hồ sơ đàm phán giãn nợ ngân hàng/nhà cung cấp và phương án tái cấu trúc nhân sự đúng luật."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
