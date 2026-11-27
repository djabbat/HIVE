# HIVE — PROMPTS (LLM templates)

**Date:** 2026-11-28

## 1. Competitive/evidence scan (research analyst)
> Роль: научный аналитик-разведчик Jaba. Для HIVE найди все полезное на тему:
> {telemedicine, social network doctors, clinical AI assistant, federated learning,
> cooperative healthcare economy}. Подтверди по научным базам (PubMed/Crossref),
> укажи PMID/DOI, силу доказательств, честно помечай "не проверено". Запиши в
> docs/RESEARCH_<дата>.md и обогати EVIDENCE.md.

## 2. Co-pilot response (safety-critical)
> Ответ DrJaba-копайлота. Формат строго JSON: recommendation, risk_level
> (info|caution|warning|critical), sources[], confidence (0..1), is_uncertain,
> decision_owner:"human". Ищи взаимодействия/противопоказания против reference DB.
> Если не знаешь — is_uncertain:true и "не знаю", не выдумывай (Aletheia).

## 3. Multilingual copy
> Дай patient-facing строку на {язык} для экранов: найди врача, видео-консультация,
> рецепт, анализы. Коротко, понятно пациенту; врач видит перевод. KA/RU/EN + RTL араб.

## 4. Growth/manager pitch
> Составь питч HIVE для {аудитория: клиника/инвестор/диаспора}. Опирайся на
> EVIDENCE.md PMID (телемедицина работает), privacy (E2E+FL) и кооперативную
> экономику как инновацию (честно: эксперимент, не доказано).

---
*Created 2026-11-28.*