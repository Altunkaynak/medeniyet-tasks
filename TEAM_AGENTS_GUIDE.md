# GitHub Issues + Team Agents Orkestrasyon Rehberi

## 🎯 Sistem Özeti

Bu proje, GitHub issues'ları task management sistemi olarak kullanıp, Claude Code team agents ile paralel geliştirme yapmak için tasarlanmıştır.

## 🤖 Agent Yapısı

### Orchestrator (Koordinatör)
- **Dosya:** `.claude/agents/orchestrator.md`
- **Görev:** Issues'ları analiz eder, team'e dağıtır, ilerlemeyi takip eder
- **Model:** Claude Opus 4.5

### Specialist Agents
1. **frontend-agent** - UI/UX görevleri
2. **backend-agent** - API ve database görevleri
3. **qa-agent** - Test ve kalite kontrol

## 🚀 Hızlı Başlangıç

### 1. GitHub Labels Oluştur

Repository'nizde şu labels'ları oluşturun:

```bash
# Type labels
gh label create "type:frontend" --color "0052CC" --description "Frontend görevleri"
gh label create "type:backend" --color "00875A" --description "Backend görevleri"
gh label create "type:test" --color "6554C0" --description "Test görevleri"

# Priority labels
gh label create "priority:critical" --color "DE350B" --description "Acil"
gh label create "priority:high" --color "FF8B00" --description "Yüksek"
gh label create "priority:medium" --color "FFAB00" --description "Orta"
gh label create "priority:low" --color "00B8D9" --description "Düşük"

# Status labels
gh label create "status:todo" --color "42526E" --description "Yapılacak"
gh label create "status:in-progress" --color "0052CC" --description "Devam ediyor"
gh label create "status:blocked" --color "DE350B" --description "Bloke"
gh label create "status:review" --color "6554C0" --description "Review bekliyor"
```

### 2. Test Issues Oluştur

```bash
# Frontend görevi
gh issue create \
  --title "Kullanıcı profil sayfası tasarımı" \
  --label "type:frontend,priority:high" \
  --body "## Görev
Kullanıcı profil sayfasının UI'ını tasarla ve implement et.

## Acceptance Criteria
- [ ] Responsive design
- [ ] Avatar upload özelliği
- [ ] Bio düzenleme formu
- [ ] Accessibility uyumlu"

# Backend görevi
gh issue create \
  --title "User API endpoint'leri" \
  --label "type:backend,priority:high" \
  --body "## Görev
Kullanıcı CRUD operasyonları için API endpoint'leri oluştur.

## Endpoints
- GET /api/users/:id
- PUT /api/users/:id
- DELETE /api/users/:id

## Requirements
- [ ] Input validation
- [ ] Error handling
- [ ] Unit tests"

# Test görevi
gh issue create \
  --title "User API integration testleri" \
  --label "type:test,priority:medium" \
  --body "## Görev
User API'ları için integration testleri yaz.

## Coverage
- [ ] CRUD operations
- [ ] Error scenarios
- [ ] Edge cases"
```

### 3. Team Agents'ı Başlat

Terminal'de:

```bash
cd /Users/altunkaynak/Desktop/train

# Agent team'i başlat
claude --experimental-agent-teams

# İçeride:
> Orchestrator agent'ı başlat ve GitHub issues'ları yönetmesini söyle
```

VEYA doğrudan:

```bash
claude "Orchestrator agent'ı kullanarak GitHub issues'ları analiz et.
Açık görevleri listele ve uygun specialist agents'lara dağıt.
Her agent'ın çalışmasını takip et ve günlük rapor hazırla."
```

## 📋 Günlük İş Akışı

### Sabah Rutini

```bash
# 1. Issues'ları kontrol et
./scripts/manage-issues.sh list

# 2. Günlük rapor
./scripts/manage-issues.sh report

# 3. Claude ile orchestration başlat
claude "Orchestrator olarak çalış:
1. Açık issues'ları listele (gh issue list --state=open)
2. Priority'ye göre sırala
3. Her issue'yu uygun agent'a ata
4. Agent'ları spawn et ve görevlendikten sonra takip et"
```

### Agent'larla Çalışma

#### Manuel Atama
```bash
# Issue #5'i frontend-agent'a ata
./scripts/manage-issues.sh assign 5 frontend-agent

# Issue #7'yi backend-agent'a ata
./scripts/manage-issues.sh assign 7 backend-agent
```

#### Otomatik Orkestrasyon
```bash
claude "GitHub'da açık issues'ları analiz et.
Label'larına göre otomatik olarak uygun agents'lara dağıt:
- type:frontend → @frontend-agent
- type:backend → @backend-agent
- type:test → @qa-agent

Her agent'a kendi issue'sunu ver ve başlat."
```

### İlerleme Takibi

```bash
# Devam eden görevler
gh issue list --label "status:in-progress"

# Bloke olanlar
gh issue list --label "status:blocked"

# Frontend görevleri
./scripts/manage-issues.sh frontend

# Backend görevleri
./scripts/manage-issues.sh backend
```

### Görev Tamamlama

```bash
# Manuel
./scripts/manage-issues.sh close 5 "Frontend tamamlandı, PR açıldı"

# Agent tarafından otomatik
# (Agent kendi close edecek)
```

## 🎬 Pratik Senaryo Örnekleri

### Senaryo 1: Yeni Feature Sprint

```bash
# 1. Sprint başlangıcı - tüm issues'ları oluştur
gh issue create --title "Login UI" --label "type:frontend,priority:high"
gh issue create --title "Auth API" --label "type:backend,priority:high"
gh issue create --title "Auth Tests" --label "type:test,priority:medium"

# 2. Orchestrator'ı başlat
claude "Orchestrator modu:
1. Bu sprint'in tüm issues'larını listele
2. Dependency analizi yap (Auth API önce, sonra UI)
3. Backend-agent'a Auth API'yi ver
4. Backend bittikten sonra frontend-agent'a Login UI'ı ver
5. Son olarak qa-agent'a testleri ver"

# 3. İlerlemeyi takip et
# Orchestrator otomatik takip edecek
```

### Senaryo 2: Hotfix Durumu

```bash
# 1. Critical bug issue'su aç
gh issue create \
  --title "HOTFIX: Login hatası" \
  --label "type:backend,priority:critical" \
  --body "Production'da login çalışmıyor!"

# 2. Acil orkestrasyon
claude "ACIL: Issue #15 critical priority!
Backend-agent'ı hemen başlat, bu issue'yu çözsün.
QA-agent de hazır beklesin, backend bitince hemen test etsin."
```

### Senaryo 3: Paralel Geliştirme

```bash
# Birden fazla feature paralel
claude "Orchestrator:
Şu issues'ları paralel çalıştır:
- #10 (frontend) → frontend-agent
- #11 (backend) → backend-agent
- #12 (docs) → Her ikisi de bitince dokümante et

Hepsini aynı anda başlat, birbirlerini beklemesinler."
```

## 🔧 İleri Seviye: Hooks ile Automation

`.claude/settings.json` dosyasına ekle:

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "echo $INPUT | jq -r '.tool_input.command' | grep -q 'gh issue close' && echo 'Issue kapatıldı! 🎉'"
          }
        ]
      }
    ],
    "TaskCompleted": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "~/Desktop/train/scripts/manage-issues.sh report"
          }
        ]
      }
    ]
  }
}
```

## 📊 Monitoring ve Raporlama

### Günlük Rapor
```bash
./scripts/manage-issues.sh report
```

### Haftalık Özet
```bash
claude "Orchestrator:
Son 7 gündeki tüm closed issues'ları analiz et.
Hangi agent kaç tane tamamladı?
Average completion time nedir?
Rapor hazırla."
```

### Performance Metrics
```bash
# Her agent'ın performansını ölç
gh issue list --state=closed --label "assigned:frontend-agent" \
  --search "closed:>=$(date -v-7d +%Y-%m-%d)"

gh issue list --state=closed --label "assigned:backend-agent" \
  --search "closed:>=$(date -v-7d +%Y-%m-%d)"
```

## 🐛 Sorun Giderme

### Agent'lar Yanıt Vermiyorsa

```bash
# 1. Settings kontrol
cat ~/.claude/settings.json | grep AGENT_TEAMS

# 2. GitHub auth kontrol
gh auth status

# 3. Yeniden başlat
claude --experimental-agent-teams "Orchestrator'ı yeniden başlat"
```

### GitHub API Rate Limit

```bash
# Rate limit kontrolü
gh api rate_limit

# Eğer limitteseniz, bekleyin veya token kullanın
```

### Issue Assignment Çalışmıyorsa

```bash
# Manuel test
gh issue edit 1 --add-label "assigned:frontend-agent"
gh issue comment 1 --body "Test comment"

# Permissions kontrolü
gh auth refresh -s repo,write:org
```

## 📚 Kaynaklar

- **Claude Code Docs:** https://code.claude.com/docs
- **GitHub CLI Docs:** https://cli.github.com/manual
- **Agent Teams:** `.claude/agents/*.md` dosyaları
- **Helper Script:** `./scripts/manage-issues.sh`

## 🎯 Best Practices

1. **Issue Template Kullan** - Standart format
2. **Labels Düzenli** - Consistent etiketleme
3. **Clear Descriptions** - Detaylı açıklamalar
4. **Acceptance Criteria** - Net başarı kriterleri
5. **Regular Sync** - Günlük orchestrator check
6. **Monitor Blocked** - Bloke issues'ları takip et
7. **Celebrate Wins** - Tamamlanan görevleri kutla

## 🚀 Sonraki Adımlar

1. Labels'ları oluştur
2. Test issues'ları aç
3. Orchestrator'ı çalıştır
4. Günlük workflow'u uygula
5. Metrics'leri takip et
6. Optimize et ve tekrarla

---

**Son Güncelleme:** 2026-02-21
**Hazırlayan:** Claude Code Team Agents System
