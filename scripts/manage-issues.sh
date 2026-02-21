#!/bin/bash

# GitHub Issues Management Script for Claude Code Team Agents

set -e

# Renkler
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Banner
print_banner() {
    echo -e "${CYAN}"
    echo "╔═══════════════════════════════════════╗"
    echo "║   GitHub Issues Team Manager         ║"
    echo "║   Claude Code Agent Orchestration    ║"
    echo "╚═══════════════════════════════════════╝"
    echo -e "${NC}"
}

# Açık issues'ları listele
list_open_issues() {
    echo -e "${BLUE}📋 Açık Issues${NC}\n"

    gh issue list --state=open --json number,title,labels,assignees \
        --template '{{range .}}{{printf "#%-4d" .number}} {{.title}}
  {{if .labels}}Labels: {{range .labels}}{{.name}} {{end}}{{end}}
  {{if .assignees}}Assigned: {{range .assignees}}@{{.login}} {{end}}{{end}}
{{printf "\n"}}{{end}}'
}

# Label'a göre filtrele
list_by_type() {
    local type=$1
    echo -e "${PURPLE}🏷️  ${type} Issues${NC}\n"

    gh issue list --state=open --label "type:${type}" \
        --json number,title,assignees \
        --template '{{range .}}#{{.number}} {{.title}}
  {{if .assignees}}→ {{range .assignees}}@{{.login}} {{end}}{{else}}→ Unassigned{{end}}
{{end}}'
}

# Prioritye göre listele
list_by_priority() {
    local priority=$1
    echo -e "${RED}⚡ Priority: ${priority}${NC}\n"

    gh issue list --state=open --label "priority:${priority}" \
        --json number,title,labels \
        --template '{{range .}}#{{.number}} {{.title}}
  Types: {{range .labels}}{{if eq .name "type:frontend"}}frontend {{end}}{{if eq .name "type:backend"}}backend {{end}}{{if eq .name "type:test"}}test {{end}}{{end}}
{{end}}'
}

# Agent'a issue ata
assign_to_agent() {
    local issue_number=$1
    local agent_name=$2

    echo -e "${YELLOW}🎯 Issue #${issue_number} → @${agent_name}${NC}"

    # Label ekle
    gh issue edit "$issue_number" --add-label "assigned:${agent_name}"

    # Status in-progress yap
    gh issue edit "$issue_number" --add-label "status:in-progress"

    # Comment ekle
    gh issue comment "$issue_number" \
        --body "📌 Bu görev **@${agent_name}** tarafından alındı.

**Beklenen:**
- [ ] Implementation
- [ ] Testing
- [ ] Documentation

Status: 🔄 In Progress"

    echo -e "${GREEN}✅ Atandı${NC}"
}

# Issue'yu kapat
close_issue() {
    local issue_number=$1
    local comment="${2:-Tamamlandı}"

    echo -e "${YELLOW}🔒 Issue #${issue_number} kapatılıyor...${NC}"

    gh issue close "$issue_number" \
        --comment "✅ ${comment}

Completed by: Claude Code Team
Date: $(date '+%Y-%m-%d %H:%M')"

    echo -e "${GREEN}✅ Kapatıldı${NC}"
}

# Günlük rapor oluştur
generate_daily_report() {
    echo -e "${CYAN}📊 Günlük Rapor - $(date '+%d/%m/%Y')${NC}\n"

    local total_open=$(gh issue list --state=open --json number | jq 'length')
    local total_closed_today=$(gh issue list --state=closed \
        --search "closed:$(date -v-1d '+%Y-%m-%d')..$(date '+%Y-%m-%d')" \
        --json number | jq 'length')

    local frontend=$(gh issue list --state=open --label "type:frontend" --json number | jq 'length')
    local backend=$(gh issue list --state=open --label "type:backend" --json number | jq 'length')
    local test=$(gh issue list --state=open --label "type:test" --json number | jq 'length')

    local in_progress=$(gh issue list --state=open --label "status:in-progress" --json number | jq 'length')
    local blocked=$(gh issue list --state=open --label "status:blocked" --json number | jq 'length')

    echo -e "${GREEN}✅ Bugün Tamamlanan: ${total_closed_today}${NC}"
    echo -e "${YELLOW}📊 Toplam Açık: ${total_open}${NC}"
    echo -e "${BLUE}🔄 Devam Eden: ${in_progress}${NC}"
    echo -e "${RED}🚫 Bloke Olan: ${blocked}${NC}"
    echo ""
    echo -e "${PURPLE}Türlere Göre Dağılım:${NC}"
    echo "  • Frontend: $frontend"
    echo "  • Backend: $backend"
    echo "  • Test: $test"
}

# Yeni issue oluştur
create_issue() {
    local title="$1"
    local type="$2"
    local priority="${3:-medium}"

    echo -e "${YELLOW}📝 Yeni issue oluşturuluyor...${NC}"

    gh issue create \
        --title "$title" \
        --label "type:${type},priority:${priority},status:todo" \
        --body "## Açıklama
[Issue açıklamasını buraya yaz]

## Acceptance Criteria
- [ ] Kriter 1
- [ ] Kriter 2

## Notlar
Created: $(date '+%Y-%m-%d %H:%M')
Type: ${type}
Priority: ${priority}"

    echo -e "${GREEN}✅ Issue oluşturuldu${NC}"
}

# Bloke durumu işaretle
mark_blocked() {
    local issue_number=$1
    local reason="$2"

    gh issue edit "$issue_number" \
        --add-label "status:blocked" \
        --remove-label "status:in-progress"

    gh issue comment "$issue_number" \
        --body "🚫 **BLOCKED**

**Sebep:** ${reason}

**Aksiyonlar Gerekli:**
- [ ] Blokeyi kaldır
- [ ] Çözüm araştır

Blocked at: $(date '+%Y-%m-%d %H:%M')"

    echo -e "${RED}🚫 Issue #${issue_number} bloke edildi${NC}"
}

# Ana menü
show_menu() {
    echo -e "\n${CYAN}Kullanılabilir Komutlar:${NC}"
    echo "  1. list              - Tüm açık issues"
    echo "  2. frontend          - Frontend issues"
    echo "  3. backend           - Backend issues"
    echo "  4. test              - Test issues"
    echo "  5. critical          - Critical priority"
    echo "  6. assign NUM AGENT  - Issue ata"
    echo "  7. close NUM         - Issue kapat"
    echo "  8. block NUM REASON  - Bloke işaretle"
    echo "  9. report            - Günlük rapor"
    echo "  10. create           - Yeni issue"
    echo ""
}

# Main
main() {
    print_banner

    case "${1:-menu}" in
        list)
            list_open_issues
            ;;
        frontend|fe)
            list_by_type "frontend"
            ;;
        backend|be)
            list_by_type "backend"
            ;;
        test|qa)
            list_by_type "test"
            ;;
        critical|high|medium|low)
            list_by_priority "$1"
            ;;
        assign)
            if [ -z "$2" ] || [ -z "$3" ]; then
                echo -e "${RED}Kullanım: $0 assign ISSUE_NUMBER AGENT_NAME${NC}"
                exit 1
            fi
            assign_to_agent "$2" "$3"
            ;;
        close)
            if [ -z "$2" ]; then
                echo -e "${RED}Kullanım: $0 close ISSUE_NUMBER [COMMENT]${NC}"
                exit 1
            fi
            close_issue "$2" "${3:-Tamamlandı}"
            ;;
        block)
            if [ -z "$2" ] || [ -z "$3" ]; then
                echo -e "${RED}Kullanım: $0 block ISSUE_NUMBER \"REASON\"${NC}"
                exit 1
            fi
            mark_blocked "$2" "$3"
            ;;
        report)
            generate_daily_report
            ;;
        create)
            echo "Title: "
            read title
            echo "Type (frontend/backend/test): "
            read type
            echo "Priority (critical/high/medium/low): "
            read priority
            create_issue "$title" "$type" "$priority"
            ;;
        menu|help|*)
            show_menu
            ;;
    esac
}

main "$@"
