# HIVE — pi rules

**HIVE = Health · Integration · Virtual · Ecosystem** — unified healthcare
platform over LC (PP telemedicine + FCLC federated/coin + patientdb co-pilot
engine + Regenesis content).

## Working rules
- HIVE is the product/integration/delivery layer; components live in their own
  repos. Don't duplicate component code here beyond pointers/build tooling.
- All core files kept in English (LC core convention).
- **Aletheia:** every clinical claim carries a source + strength tag; say
  "not verified" honestly; never fabricate references.
- **Safety:** co-pilot outputs must carry confidence, sources, and
  `decision_owner:human`. RAG-first over reference + evidence layer.
- Public code = open-core MIT; FCLC clinic tier + internal protocols stay closed.

## Next step for pi
- On request: wire co-pilot bridge, deploy demo to hive.longevity.ge, publish
  public `djabbat/HIVE`, onboard the manager (see TODO.md).
**Parent:** LC
