<div align="center">

# 💼 Career Guide: From Learner to Chip Designer

**How to turn your skills into a job offer: portfolio, résumé, job search, and what comes after.** 🚀

[⬅️ Back to the Roadmap](../README.md)

</div>

---

## 📑 Contents
- [📅 The Final Year, Month by Month](#timeline)
- [🧱 Build a Portfolio That Gets Noticed](#portfolio)
- [📄 Writing a VLSI Résumé](#resume)
- [🔎 Finding Opportunities](#search)
- [🎤 The Interview Process](#process)
- [🎓 Higher Studies (MS / PhD)](#higher-studies)
- [🌱 Your First 90 Days on the Job](#first-90)
- [📈 Growing Your Career](#growth)

---

<a id="timeline"></a>

## 📅 The Final Year, Month by Month

Most people start job hunting too late. Here's roughly how the last year of a BSc goes when it goes well. Shift it to match your university's calendar, but keep the order.

```mermaid
timeline
    title A fresher's final year, from project to offer
    section Semester 7
        Months 1-2 : Pick a thesis or capstone with real RTL, verification or layout work
                   : Clean up two older projects and put them on GitHub
        Months 3-4 : Apply for internships and trainee programs
                   : Start the Interview Question Bank, one topic a week
    section Semester 8
        Months 5-6 : Internship or thesis in full swing
                   : Take one design to GDS with LibreLane or Tiny Tapeout
        Months 7-8 : Send applications and take written tests
                   : Ask professors and alumni for referrals
    section After finals
        Months 9-10 : Technical interviews and HR rounds
        Months 11-12 : Offer, or a clear list of what to fix before the next round
```

> [!TIP]
> 🗓️ The single most common mistake I see: students finish the thesis, *then* start preparing for interviews. Do them in parallel. Your thesis is the project interviewers will ask about anyway.

---

<a id="portfolio"></a>

## 🧱 Build a Portfolio That Gets Noticed

As a fresher, **your GitHub is your work experience.** Interviewers do click the links, usually the night before they talk to you.

### ✅ What a good project repo has

- 📝 **A README** with what it is, a block diagram, how to run it, and results
- 🧪 **A self-checking testbench**, ideally with coverage numbers
- 🌊 **Waveform screenshots** of the interesting moments
- 📊 **Results:** synthesis area, max frequency, or a GDS screenshot
- ⚙️ **CI** (GitHub Actions) that runs your tests on every push, like [this repo's examples](../.github/workflows/examples.yml)

### 🏆 Portfolio by track

| Track | Show this |
|:--|:--|
| 💻 RTL Design | RISC-V core or AXI peripheral, CDC-safe design, lint-clean, with synthesis results |
| 🧪 DV | UVM (or cocotb) environment with sequences, scoreboard, coverage report, and bugs you found |
| 🏗️ PD | RTL → GDS with LibreLane/OpenROAD, plus timing/DRC/LVS reports and what you fixed |
| 🎛️ Analog | Op-amp / bandgap / LDO with specs table, corners, Monte Carlo, and layout |
| 🌍 Any | A **[Tiny Tapeout](https://tinytapeout.com/)** submission, i.e. *real silicon* 💾 |

> [!TIP]
> 🥇 **Depth beats count.** Three projects you can discuss for 30 minutes each will do more for you than ten half-finished ones. Expect "why did you do it that way?" on every design decision.

---

<a id="resume"></a>

## 📄 Writing a VLSI Résumé

### 🧩 Structure (one page for freshers)

1. **Header:** name, email, phone, GitHub, LinkedIn
2. **Education:** degree, university, CGPA (if strong), relevant courses
3. **Skills,** grouped: *Languages* (Verilog, SystemVerilog, Python, Tcl) · *Methodologies* (UVM, SVA, STA) · *Tools* (only ones you've actually used)
4. **Projects:** 3–4, each with 2–3 bullets showing **what you did and the result**
5. **Experience / Internships / Thesis**
6. **Achievements:** competitions, publications, tape-outs

### ✍️ Write bullets with numbers in them

| ❌ Weak | ✅ Strong |
|:--|:--|
| Worked on a UART project | Designed a parameterized UART (TX/RX) in SystemVerilog; verified with a random loopback testbench (10k bytes, 0 errors) |
| Learned UVM | Built a UVM environment for an APB slave with 5 sequences and 100% functional coverage; found 2 RTL bugs |
| Did physical design | Took a 5k-cell design from RTL to GDS on SKY130 with LibreLane; closed timing at 100 MHz with zero DRC/LVS violations |

### ⚠️ Avoid
- Listing tools you've only *heard* of. Interviewers **will** ask.
- Skill bars and percentages ("Verilog ████░ 80%"). Nobody knows what 80% means.
- Long paragraphs. A recruiter spends about ten seconds on the first pass.

---

<a id="search"></a>

## 🔎 Finding Opportunities

### 🌐 Where to look
- 💼 **LinkedIn:** follow companies, turn on job alerts for "Verification Engineer", "Physical Design", "ASIC", "VLSI"
- 🏢 **Company career pages:** many roles are posted only there
- 🇧🇩 **Local job boards** and university career offices for Bangladeshi companies (see [VLSI in Bangladesh](../README.md#bangladesh))
- 🎓 **University connections:** professors and alumni are the best source of referrals
- 🧑‍🤝‍🧑 **Communities:** [r/chipdesign](https://www.reddit.com/r/chipdesign/), the Tiny Tapeout Discord, FOSSi events

### 🤝 Networking that works
1. Engage with engineers' posts on LinkedIn **before** you ask for anything
2. Send a short, specific message: *"I'm working on X, and I read your post on Y. Could I ask one question about Z?"*
3. Post your project progress publicly. Recruiters search for exactly that.
4. Ask for **advice**, not jobs. Referrals tend to follow.

### 🎓 Internships & trainee programs
Many design companies, in Bangladesh and abroad, hire through **internship → full-time** pipelines and **trainee programs** with an entry exam. Announcements cluster near the end of the final year, so watch company pages from Semester 7 onward.

---

<a id="process"></a>

## 🎤 The Interview Process

A typical process for a fresher looks like this. The number of technical rounds varies, but the shape rarely does:

```mermaid
flowchart LR
    A["📄 CV screening"] --> B["📝 Written / online test"]
    B --> C["🧠 Technical interview 1"]
    C --> D["🧠 Technical interview 2"]
    D --> E["🤝 HR / manager round"]
    E --> F(["🎉 Offer"])
    B -. "didn't clear" .-> R["🔁 Review, fix gaps, reapply next cycle"]
    C -. "didn't clear" .-> R
    D -. "didn't clear" .-> R

    classDef screen fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef tech fill:#6d28d9,stroke:#a78bfa,color:#fff
    classDef good fill:#15803d,stroke:#4ade80,color:#fff
    classDef retry fill:#be185d,stroke:#f472b6,color:#fff
    class A,B screen
    class C,D,E tech
    class F good
    class R retry
```

- 📝 **Written tests** usually cover digital logic, CMOS basics, Verilog, and aptitude
- 🧠 **Technical rounds** go deep into fundamentals **and your projects**
- 📚 Prepare with the **[🎯 Interview Question Bank](interview-questions.md)**

### 💬 After the interview
- Send a short thank-you note
- Write down every question you were asked while you still remember them. That list is the best prep you'll get for the next one.
- Rejected? Ask politely for feedback. Most people sit several interviews before the first offer, and the second attempt at a company often goes very differently.

---

<a id="higher-studies"></a>

## 🎓 Higher Studies (MS / PhD)

You don't need an MS or PhD for most VLSI jobs. It does open doors to **analog/RF, research, architecture, and roles abroad**, and in some of those it's close to mandatory.

### 🧭 Should you go now, or work first?

```mermaid
flowchart TD
    Q1{"Which area do you want long-term?"}
    Q1 -->|"DV, PD, DFT, RTL"| Q2{"Do you have a job offer?"}
    Q1 -->|"Analog, RF, architecture, devices"| Q3{"Do you enjoy open-ended research?"}
    Q2 -->|"Yes"| W["💼 Take the job. Revisit higher studies after 2-3 years."]
    Q2 -->|"No"| Q4{"Can you get a funded MS or PhD seat?"}
    Q4 -->|"Yes"| MS["🎓 MS, aimed at industry abroad"]
    Q4 -->|"No"| P["🛠️ Keep building projects and reapply next cycle"]
    Q3 -->|"Yes"| PHD["🔬 PhD, fully funded"]
    Q3 -->|"Not really"| MS

    classDef q fill:#b45309,stroke:#fbbf24,color:#fff
    classDef job fill:#15803d,stroke:#4ade80,color:#fff
    classDef study fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef wait fill:#be185d,stroke:#f472b6,color:#fff
    class Q1,Q2,Q3,Q4 q
    class W job
    class MS,PHD study
    class P wait
```

A couple of years in industry before an MS is never wasted. You'll pick a better thesis topic, write a far stronger SOP, and some employers will help pay for it.

| | 🎓 MS | 🔬 PhD |
|:--|:--|:--|
| **Duration** | 1.5–2 years | 4–6 years |
| **Good for** | Industry roles abroad, specialization | Research, leading-edge design, academia |
| **Funding** | Often self-funded or TA/RA | Usually fully funded (RA/TA + stipend) |
| **What matters** | GPA, projects, SOP, recommendation letters | Research fit, publications, advisor match |

### 🧭 Tips
- 🔎 Find **professors** whose papers you actually want to read (IEEE Xplore, Google Scholar), not just famous universities
- 📧 Email potential advisors with a **specific** note on their recent work and how your background fits. Generic emails get deleted.
- 📄 A thesis or publication in VLSI significantly strengthens your application
- 🌍 Popular destinations include the USA, Canada, Germany, the Netherlands, Belgium, Taiwan, South Korea, Japan, and Singapore. All have strong semiconductor industries and funded positions.

---

<a id="first-90"></a>

## 🌱 Your First 90 Days on the Job

1. 🧭 **Learn the flow:** where the scripts live, how regressions run, how a design reaches tape-out
2. 📒 **Keep a work log:** commands, gotchas, and answers you received. You'll reuse it for years.
3. ❓ **Ask good questions:** try for 30 minutes first, then ask with context (*what I tried, what I expected, what happened*)
4. 🔧 **Automate one thing:** a small script that saves the team ten minutes a day gets noticed quickly
5. 🤝 **Find a mentor:** most senior engineers are happy to help someone who is clearly putting in effort

---

<a id="growth"></a>

## 📈 Growing Your Career

Titles differ between companies, but the ladder usually splits into a technical path and a management path somewhere around the lead level:

```mermaid
flowchart LR
    J["🌱 Engineer"] --> S["🌿 Senior Engineer"]
    S --> L["🌳 Lead / Staff"]
    L --> P["🏔️ Principal / Architect"]
    L --> M["👥 Manager / Director"]

    classDef early fill:#15803d,stroke:#4ade80,color:#fff
    classDef mid fill:#1d4ed8,stroke:#60a5fa,color:#fff
    classDef tech fill:#6d28d9,stroke:#a78bfa,color:#fff
    classDef mgmt fill:#be185d,stroke:#f472b6,color:#fff
    class J,S early
    class L mid
    class P tech
    class M mgmt
```

- 🧠 **Go deep, then broad:** become the expert at one thing, then learn the neighboring areas (DV ↔ design, PD ↔ STA)
- 📚 **Keep learning:** read conference papers (DAC, ISSCC, DVCon) and follow industry news
- 🗣️ **Communicate:** clear writing and presentations matter more as you become more senior
- 🌍 **Give back:** mentor juniors, contribute to open source, or improve this roadmap! 💖

---

<div align="center">

[⬅️ Back to the Roadmap](../README.md) • [🎯 Interview Questions](interview-questions.md) • [🧭 Specializations](specializations.md)

</div>
