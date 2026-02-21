# 🚀 Multi-Agent Terminal Setup Guide

**Date**: 2026-02-21
**Orchestration Status**: ACTIVE ✅
**Assigned Issues**: 7/10 (70%)

---

## 📊 Current Orchestration State

```
📊 Günlük Rapor - 21/02/2026

✅ Tamamlanan: 0
📊 Toplam Açık: 10
🔄 Devam Eden: 7
🚫 Bloke: 0

Agent Workload:
• backend-agent: 5 issues (#1, #2, #3, #4, #5)
• frontend-agent: 2 issues (#6, #8)
• qa-agent: 2 issues (#7, #9)
```

---

## 🎯 Terminal Setup Instructions

### Option 1: Single Claude Instance (Recommended)

Bu yöntemde tek bir Claude instance orchestrator olarak çalışır ve diğer agents'ları spawn eder.

#### Terminal 1: Orchestrator (Main)
```bash
cd /Users/altunkaynak/Desktop/train

# Orchestrator başlat
claude "Sen orchestrator agent'sın. GitHub issues'ları yönet:

1. Önce açık issues'ları analiz et:
   gh issue list --state=open --label status:in-progress

2. Backend-agent için öncelikli görevler:
   - Issue #1: Smart Contracts deployment (CRITICAL)
   - Issue #2: PostgreSQL setup (CRITICAL)
   - Issue #3: Redis cache (HIGH) - #2'den sonra

3. Frontend-agent için görevler:
   - Issue #6: Vercel deployment (HIGH)
   - Issue #8: Unity client (HIGH) - paralel çalışabilir

4. QA-agent için görevler:
   - Issue #7: Beta testing program (HIGH)
   - Issue #9: Security audit prep (HIGH)

Her agent'ın çalışmasını takip et ve ilerleme raporu ver."
```

---

### Option 2: Separate Terminals for Each Agent

Her agent için ayrı terminal penceresi açarak paralel çalışma.

#### Terminal 1: Backend Agent

```bash
cd /Users/altunkaynak/Desktop/train

# Backend agent başlat
claude "Sen backend-agent'sın. Görevlerin:

AKTIF GÖREVLER:
1. Issue #1: Deploy Smart Contracts to Sepolia
   gh issue view 1

2. Issue #2: Set up Production PostgreSQL Database
   gh issue view 2

3. Issue #3: Set up Production Redis Cache (yeni!)
   gh issue view 3

YAKLAŞIM:
- Issue #1 ve #2'yi paralel başlat (birbirinden bağımsız)
- Issue #3'ü #2 tamamlandıktan sonra başlat
- Her issue için detaylı implementation plan hazırla
- Tamamladığın her adımı issue comment olarak ekle

ŞİMDİ NE YAP:
1. Issue #1'i oku ve smart contract deployment planını hazırla
2. Gerçek deployment yapmadan ÖNCE tüm gereksinimler hazır mı kontrol et
3. Plan hazırsa bana bildir, onayımı bekle"
```

#### Terminal 2: Frontend Agent

```bash
cd /Users/altunkaynak/Desktop/train

# Frontend agent başlat
claude "Sen frontend-agent'sın. Görevlerin:

AKTIF GÖREVLER:
1. Issue #6: Deploy Frontend to Vercel
   gh issue view 6

2. Issue #8: Complete Unity Game Client Basic Functionality
   gh issue view 8

YAKLAŞIM:
- Issue #6: Vercel deployment (2 saat - öncelikli)
- Issue #8: Unity client basics (40 saat - uzun vadeli)
- İki görev paralel çalışabilir

ŞİMDİ NE YAP:
1. Issue #6'yı oku ve Vercel deployment planını hazırla
2. Vercel account, environment variables hazır mı kontrol et
3. Issue #8 için Unity requirements'ı listele
4. Her iki görev için de detaylı plan sun"
```

#### Terminal 3: QA Agent

```bash
cd /Users/altunkaynak/Desktop/train

# QA agent başlat
claude "Sen qa-agent'sın. Görevlerin:

AKTIF GÖREVLER:
1. Issue #7: Beta Testing Program Setup
   gh issue view 7

2. Issue #9: Security Audit Preparation
   gh issue view 9

YAKLAŞIM:
- Issue #7: Beta testing program (6 saat - öncelikli)
- Issue #9: Security audit documentation (8 saat)
- Backend-agent'ın güvenlik görevlerinde destek

ŞİMDİ NE YAP:
1. Issue #7'yi oku ve beta testing planını hazırla
2. Beta tester başvuru formu oluştur (Google Forms)
3. Discord channel hazırlığı yap
4. Issue #9 için security scanner listesi hazırla
5. Detaylı eylem planını sun"
```

#### Terminal 4: Orchestrator Monitor

```bash
cd /Users/altunkaynak/Desktop/train

# Monitoring döngüsü
watch -n 60 "./scripts/manage-issues.sh report"

# VEYA manuel kontrol:
./scripts/manage-issues.sh report

# In-progress görevleri izle:
gh issue list --label "status:in-progress"

# Bloke olanları kontrol:
gh issue list --label "status:blocked"
```

---

## 🎮 Agent Interaction Protocol

### Agent → Orchestrator Communication

Agents, issue comment'leri ile orchestrator'a rapor verir:

```bash
# Progress update
gh issue comment ISSUE_NUMBER --body "
## Progress Update

**Status**: In Progress - 50% complete
**Completed Steps**:
- [x] Environment configured
- [x] Dependencies installed
- [ ] Deployment in progress

**Next Steps**:
- Deploy to production
- Run tests

**ETA**: 2 hours

@orchestrator"
```

### Orchestrator → Agent Communication

Orchestrator, agents'lara görev atar veya yönlendirme yapar:

```bash
gh issue comment ISSUE_NUMBER --body "
@backend-agent: Issue #3 (Redis) için hazır mısın?
Issue #2 (PostgreSQL) tamamlandıktan sonra başlayabilirsin.

Priority: HIGH
Dependency: #2 must complete first
"
```

### Blocker Reporting

Agent bloke olursa:

```bash
gh issue edit ISSUE_NUMBER --add-label "status:blocked"
gh issue comment ISSUE_NUMBER --body "
🚫 **BLOCKED**

**Reason**: Missing Sepolia ETH for deployment
**Required**: 0.5 Sepolia ETH
**Action Needed**: Fund deployer wallet

@orchestrator please advise
"
```

---

## 📋 Recommended Workflow

### Step 1: Start Orchestrator (Terminal 1)
```bash
# Main terminal - Orchestrator
cd /Users/altunkaynak/Desktop/train
claude # Start orchestrator
```

### Step 2: Analyze Current State
```bash
# Inside Claude (Orchestrator)
> Güncel durum raporu ver:
> gh issue list --label "status:in-progress"
> ./scripts/manage-issues.sh report
```

### Step 3: Spawn Backend Agent (Terminal 2)
```bash
# New terminal
cd /Users/altunkaynak/Desktop/train
claude # Start backend-agent
```

### Step 4: Spawn Frontend Agent (Terminal 3)
```bash
# New terminal
cd /Users/altunkaynak/Desktop/train
claude # Start frontend-agent
```

### Step 5: Spawn QA Agent (Terminal 4)
```bash
# New terminal
cd /Users/altunkaynak/Desktop/train
claude # Start qa-agent
```

### Step 6: Monitor Progress (Terminal 1 - Orchestrator)
```bash
# Orchestrator monitors all agents
> Her 30 dakikada bir rapor iste:
> - Backend agent: Issue #1, #2, #3 durumu?
> - Frontend agent: Issue #6, #8 durumu?
> - QA agent: Issue #7, #9 durumu?
```

---

## 🎯 Quick Start Commands

### For Each Terminal

**Terminal 1 (Orchestrator)**:
```bash
cd /Users/altunkaynak/Desktop/train
claude "Orchestrator olarak çalış. Issues'ları yönet ve agents'ları koordine et."
```

**Terminal 2 (Backend)**:
```bash
cd /Users/altunkaynak/Desktop/train
claude "Backend-agent olarak çalış. Issues: #1, #2, #3"
```

**Terminal 3 (Frontend)**:
```bash
cd /Users/altunkaynak/Desktop/train
claude "Frontend-agent olarak çalış. Issues: #6, #8"
```

**Terminal 4 (QA)**:
```bash
cd /Users/altunkaynak/Desktop/train
claude "QA-agent olarak çalış. Issues: #7, #9"
```

---

## 📊 Success Checklist

### Setup Phase
- [ ] 4 terminal penceresi açıldı
- [ ] Her agent kendi role'ünü anladı
- [ ] Orchestrator tüm agents'ları tanıdı
- [ ] GitHub erişimi her terminalde çalışıyor

### Execution Phase
- [ ] Agents issues'larını okudu
- [ ] Her agent implementation planı hazırladı
- [ ] Orchestrator planları onayladı
- [ ] Agents çalışmaya başladı

### Monitoring Phase
- [ ] Orchestrator her 30dk kontrol ediyor
- [ ] Agents progress update'leri veriyor
- [ ] Blocker'lar hemen raporlanıyor
- [ ] Dependencies takip ediliyor

---

## 🔥 Emergency Commands

### Kill All Agents
```bash
# Tüm Claude processlerini durdur
pkill -f claude

# Veya her terminalde Ctrl+C
```

### Reset State
```bash
# Tüm in-progress label'larını kaldır
gh issue list --label "status:in-progress" --json number --jq '.[].number' | \
xargs -I {} gh issue edit {} --remove-label "status:in-progress"
```

### Quick Status
```bash
./scripts/manage-issues.sh report
```

---

## 🎉 Ready to Launch!

Şu an durum:
- ✅ 7/10 issue assigned
- ✅ 3 agent tanımlı
- ✅ Orchestration plan hazır
- ✅ Monitoring tools hazır

**Sonraki adım**: Yukarıdaki terminal komutlarını kullanarak agents'ları başlat!

---

**Pro Tip**: Orchestrator terminalinde kalın ve agents'ları o terminalden spawn edin. Claude Code'un Task tool'u ile agents otomatik spawn edilebilir!
