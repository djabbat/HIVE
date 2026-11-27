# HIVE — EVIDENCE

**Date:** 2026-11-28
**Format:** `[Тезис] → [Применение в HIVE] → [Источник: PMID/URL] → [Сила] → [Дальше]`
Collected in the full competitive/evidence scan (`docs/RESEARCH_2026-11-28.md`).

## Telemedicine / mHealth effectiveness

- [Telemedicine + home BP monitoring + supervised titration + single-pill combo improves hypertension control] → [chronic-disease RPM module, analyzers] → [PMID 43084300, JAMA Netw Open 2026] → [**strong**, RCT] → [build RPM for HTN; use in insurer pitch].
- [App-based mHealth reduces acute COPD exacerbations] → [patient mobile app value] → [PMID 43086767, BMC Pulm Med 2026] → [**strong**, SR+MA] → [support app-based chronic care].
- [Remote patient monitoring improves PAP adherence in OSA] → [analyzers/RPM] → [PMID 42986562, Sleep Breath 2026] → [moderate, comparative] → [include device-adherence scenarios].
- [Telerehab pelvic floor training in MS improves outcomes] → [rehab content] → [PMID 43063116, Medicine (Baltimore) 2026] → [strong, SR] → [add rehab module].
- [Teletherapy for adolescent mental health: comparative-effectiveness mapping] → [mental-health expansion] → [PMID 43040836, Telemed J E Health 2026] → [moderate, scoping] → [assess scope before build].

## Clinical LLM safety (co-pilot)

- [LLM hallucinations unsolved; uncertainty quantification is next frontier] → [co-pilot must carry confidence + is_uncertain] → [PMID 43071851, J Med Internet Res 2026] → [**strong**, commentary] → [implement uncertainty contract].
- [RAG reduces hallucination, insufficient domain knowledge, stale evidence] → [co-pilots RAG-first over reference+evidence layer] → [PMID 42986217, J Med Internet Res 2026] → [**strong**, scoping] → [build RAG pipeline].
- [Evidence-citation platform (OpenEvidence) systematically evaluated] → [validates evidence+citation strategy] → [PMID 43086280, NPJ Digit Med 2026] → [moderate, SR] → [follow evidence-layer design].
- [Frontier LLMs as adjunct perioperative decision-support; safety events recorded] → [AI assists, human decides] → [PMID 43041177, Am Surg 2026] → [moderate, prospective] → [keep human-in-loop mandate].
- [ML/NLP/LLM predict drug–drug interactions from structure + literature] → [rx_guard/rx_advisor enhancement] → [PMID 43040225, Expert Opin Drug Metab Toxicol 2026] → [moderate, review] → [track DDI-ML methods].

## Federated learning / privacy (FCLC)

- [FL in healthcare ethics: privacy-preserving + equitable AI is mainstream] → [FCLC positioning] → [PMID 41682156, Healthcare (Basel) 2026] → [**strong**, SR] → [cite in FL marketing].
- [FL + blockchain + XAI combination is an open research gap] → [HIVE/FCLC novelty claim] → [PMID 42317638, Front Digit Health 2026] → [**strong**, SR] → [frame FCLC integration as gap-filling].
- [Federated explainable FL-LSTM ECG: 99% AUC across three ECG banks, privacy-preserving] → [FCLC value story] → [PMID 42434360, Front Artif Intell 2026] → [single study, **moderate**] → [use as concrete success example].
- [Healthcare AI: 66 privacy studies vs 17 security vs 3 both — security under-published] → [HIVE security-by-design (E2E + FCLC v14) is a differentiator] → [PMID 42389622, Int J Telerehabil 2026] → [**strong**, SR] → [market security as edge].

## Market / platform analogs

- [Doximity: largest verified clinician network, >85% US physicians; AI Ask + UpToDate; 12,000 physicians guide it] → [identity verification + workflow lock-in + evidence AI] → [doximity.com/about, retrieved 2026-11-27] → [moderate, marketing] → [adopt verification gate + case discussion].
- [OpenEvidence: NEJM/JAMA/Nature/NCCN/Cochrane agreements; evidence-cited answers] → [co-pilot evidence layer] → [openevidence.com, retrieved 2026-11-27] → [moderate, primary] → [curate evidence sources].
- [Figure 1: real-case collaboration + real-time discussion = content/network engine] → [case-discussion social feature] → [figure1.com, retrieved 2026-11-27] → [moderate, primary] → [seed discussion feed].
- [Teladoc: B2B2C via payers/employers; chronic-disease programs; 130+ countries] → [distribution strategy] → [Wikipedia Teladoc, retrieved 2026-11-27] → [moderate] → [target insurer/employer channel].
- [Amwell: white-label telehealth for hospitals/health systems] → [white-label clinic offering (Regenesis/WLRAbastumani)] → [Wikipedia Amwell, retrieved 2026-11-27] → [moderate] → [build tenant theming].

## Internal asset readiness (verified by audit 2026-11-28)

- [patientdb decision-support modules exist (timeline, rx_guard, rx_advisor, chat, anamnesis, reminders, drafts, feedback, summary, dashboard, translate, llm)] → [DrJaba co-pilot core] → [~/Desktop/Services/patientdb/modules/] → [**verified** by file audit] → [wire via bridge].
- [Regenesis 14 trilingual clinical protocols exist] → [reference/ seed content] → [~/Desktop/NGO/GLA/projects/clinic_concept/Regenesis/Materials/Recepturae/] → [**verified**] → [import to reference DB].
- [PP Phoenix 46 tests green; matching 6 tests; E2E crypto done] → [social + telemedicine core] → [~/Desktop/PP/] → [**verified**] → [keep as platform shell].
- [FCLC federation v13.4 PASS + coin v15 20 tests] → [federation + economy] → [~/Desktop/LC/FCLC/] → [**verified**] → [expose over API].

## Honest caveats
- **Cooperative (coin) healthcare economy: not verified** in peer-reviewed
  healthcare literature (PubMed: no direct corpus) → frame as novel experiment
  (analogy ≠ proof), validate via future work.

---
*Created 2026-11-28.*