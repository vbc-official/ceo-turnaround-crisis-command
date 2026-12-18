<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-turnaround-crisis-command.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-turnaround-crisis-command'
)

$ErrorActionPreference = 'Stop'
$SkillId = '490'
$SkillSlug = 'ceo-turnaround-crisis-command'
$RepoUrl = 'https://github.com/vbc-official/ceo-turnaround-crisis-command.git'

$RequiredInputs = @(
    @{ Field = 'Số dư tiền mặt & Hạn mức tín dụng khả dụng'; Detail = 'Tiền mặt tại quỹ/ngân hàng không bị phong tỏa và hạn mức vay còn lại có thể giải ngân ngay.' },
    @{ Field = 'Danh sách công nợ phải trả & phải thu theo tuổi nợ'; Detail = 'Nợ lương, nợ thuế/BHXH, nợ ngân hàng, nợ nhà cung cấp thiết yếu và các khoản phải thu có khả năng đòi nhanh.' },
    @{ Field = 'Cơ cấu chi phí cố định & biến đổi hàng tháng'; Detail = 'Quỹ lương, tiền thuê mặt bằng, lãi vay, chi phí vận hành tối thiểu để duy trì lõi kinh doanh.' },
    @{ Field = 'Báo cáo lãi lỗ theo từng mảng/chi nhánh'; Detail = 'Xác định mảng nào đang tạo tiền mặt dương và mảng nào đang đốt tiền.' }
)
$Checklist = @(
    'Bảng dự báo dòng tiền 13 tuần (13-Week Cash Flow Forecast) cập nhật hàng tuần.',
    'Lệnh đóng băng chi tiêu (Spending Freeze Policy) và Bảng phân loại ưu tiên thanh toán.',
    'Kế hoạch cắt lỗ mảng/chi nhánh kém hiệu quả và thanh lý tài sản/tồn kho lấy tiền mặt.',
    'Bộ hồ sơ đàm phán giãn nợ ngân hàng/nhà cung cấp và phương án tái cấu trúc nhân sự đúng luật.'
)

$WorkflowSteps = @(
    @{ Step = 'Kích hoạt Phòng chỉ huy (War Room) và Đóng băng chi tiêu (Cash Freeze)'; Actions = @('Thành lập tổ xử lý khủng hoảng gồm CEO, CFO/Kế toán trưởng và 1-2 lãnh đạo nòng cốt, họp ngắn 30 phút mỗi sáng hàng ngày.', 'Lập tức dừng toàn bộ chi tiêu chưa cấp bách (tuyển dụng mới, CAPEX, marketing chưa ra tiền ngay, công tác phí) và đưa quyền duyệt chi về duy nhất CEO/CFO.') },
    @{ Step = 'Lập Bảng dòng tiền 13 tuần và Phân loại ưu tiên thanh toán'; Actions = @('Xây dựng dự báo thu - chi tiền mặt chi tiết theo từng tuần trong 13 tuần tới dựa trên kịch bản thận trọng nhất.', 'Xếp hạng ưu tiên chi tiền: (1) Lương nhân sự lõi & vận hành thiết yếu để tạo doanh thu, (2) Nhà cung cấp sống còn, (3) Thuế/BHXH và Ngân hàng (đàm phán giãn nợ), (4) Các khoản khác.') },
    @{ Step = 'Cắt lỗ nhanh và Tái cấu trúc danh mục sản phẩm/chi nhánh'; Actions = @('Đóng cửa hoặc thanh lý ngay các chi nhánh, dự án, dòng sản phẩm có biên đóng góp (Contribution Margin) âm mà không thể hòa vốn trong 60 ngày.', 'Chuyển hóa tài sản không cốt lõi (hàng tồn kho chậm luân chuyển, máy móc nhàn rỗi, mặt bằng dư) thành tiền mặt nhanh nhất có thể.') },
    @{ Step = 'Đàm phán chủ nợ, nhà cung cấp và tinh giản bộ máy hợp pháp'; Actions = @('Chủ động gặp ngân hàng và chủ nợ lớn trước khi quá hạn với phương án trả nợ thực tế kèm bảng dòng tiền minh bạch để xin cơ cấu lại kỳ hạn nợ.', 'Nếu buộc phải cắt giảm nhân sự, thực hiện đúng trình tự Luật Lao động 2019 (phương án sử dụng lao động, thông báo trước, trợ cấp mất việc) và truyền thông thẳng thắn để giữ chân nhân sự giỏi ở lại.') },
    @{ Step = 'Tập trung toàn lực vào doanh thu tạo tiền nhanh và Khôi phục niềm tin'; Actions = @('Tập trung đội ngũ bán hàng vào nhóm khách hàng cũ dễ mua lại và các hợp đồng thu tiền trước/thu tiền ngay.', 'Truyền thông nhất quán, minh bạch theo sự thật với nhân sự, khách hàng và cổ đông để chặn tin đồn thất thiệt.') }
)
$Rules = @(
    'Nguyên tắc 13 tuần: Trong khủng hoảng, báo cáo lãi lỗ (P&L) theo tháng là quá chậm; mọi quyết định phải dựa trên Bảng dòng tiền thực thu - thực chi theo tuần (13-Week Cash Flow).',
    'Quy tắc giữ lõi (Protect the Core): Cắt giảm chi phí phải bảo vệ bằng được năng lực tạo doanh thu cốt lõi và nhân sự A-player.',
    'Ưu tiên Biên đóng góp (Contribution Margin) dương: Chỉ giữ lại các đơn hàng có Giá bán > Chi phí biến đổi trực tiếp và thu tiền nhanh.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Bộ chỉ huy xử lý khủng hoảng thanh khoản và xoay chuyển tình thế doanh nghiệp'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
