# HA-001 — Historical register and acceptance-evidence review

2026-11-29. Read-only review snapshot: 405f22ef0a952e80ccd81c476ddbf80691138215. The ten research registers were retrieved in full and reviewed, preserving the chronological entries rather than interpreting every historical pending label as current status.

| Register | Lines including final empty split segment |
|---|---:|
| register.md | 333 |
| decision-log.md | 101 |
| dependency-graph.md | 226 |
| failed-approaches.md | 59 |
| insights.md | 69 |
| proof-narrative.md | 120 |
| research-paths.md | 79 |
| proof-capabilities.md | 27 |
| missing-tools.md | 16 |
| proof-synthesis.md | 27 |
| Total | 1057 |

## Independently re-read acceptance evidence

For each acceptance entry, fetched the workflow at its exact SHA, the Actions run metadata and job, and decoded raw job logs. Parsed all actual axiom reports, including build and explicit audit, against that commit's expected list. Exact head SHA, successful job and run, successful build marker, final explicit allowlist marker, and Lean 4.19.0 log reference matched in every case. No missing, unexpected or disallowed reports. This does not recreate the original proof terms or independently re-elaborate the historical source.

| Batch | Exact commit | Run / job | Expected | Reports |
|---|---|---|---:|---:|
| FV-001-03 | b02592ef546d62136dda6f89239e2a836ef2fab0 | [46184637238](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46184637238) / 141101676254 | 6 | 12 |
| FV-002-01 | ebcefd24f7498d742c6ea0e9d8b3b6068b9d7a69 | [46184893963](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46184893963) / 141102483453 | 11 | 22 |
| FV-003-01 | 699c040c15fc0cade88086bf114a9c6b877b960a | [46185175400](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46185175400) / 141103359417 | 16 | 32 |
| FV-004-01 | b4387593b2a4fb952cd1abb3f2595498e242bd2a | [46185510559](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46185510559) / 141104394319 | 23 | 46 |
| FV-005-02 | dcdc815ece7ec7e7e0b53687cc7318eab0f5e58e | [46186201492](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46186201492) / 141106546525 | 30 | 60 |
| FV-006-02 | 6f596c1e8767b212c8879fc98c3eda159d5f0b98 | [46188128111](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46188128111) / 141112540107 | 35 | 70 |
| FV-007-02 | 6bf0e2f28bf21244499ed2be0e47ce25dc9912c4 | [46189370216](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46189370216) / 141116419775 | 39 | 78 |
| FV-008-02 | 58c12c347b7839878ad8681dfc44376e75b34742 | [46190913149](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46190913149) / 141121246075 | 47 | 94 |
| FV-009-01 | 9b99b4f3d2e0b218566b311bfb5a9df4dc1baf00 | [46192266329](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46192266329) / 141125533324 | 53 | 106 |
| FV-009-03 | d37cae139f3fc5bf37dfc9e046ea9e943e2e7aeb | [46193016549](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46193016549) / 141127888184 | 58 | 116 |
| FV-009-05 | f0c53a6873456da87c67ed80ddcdecde940e30fd | [46194560378](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46194560378) / 141132716966 | 63 | 126 |
| FV-009-07 | c252af2831af8af8f2437565ff2f7ac4ffc13315 | [46195589543](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46195589543) / 141135920625 | 67 | 134 |
| FV-010-01 | f1a24167d6ef2bb58fecf1105ed55764d2b3d95b | [46196373236](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196373236) / 141138366525 | 73 | 146 |
| FV-010-02 | ab0dc04d3fc58b07f46ebca23cea1ef0111ef70b | [46196936635](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46196936635) / 141140178551 | 80 | 160 |
| FV-010-04 | c03b7926343e75d3cd9d5856554183b6d4a8d43c | [46198166647](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46198166647) / 141144036469 | 87 | 174 |
| FV-010-09 | 9fff1f5b1c98103ae5a1abf566b0bd43e0ab5f7e | [46200177488](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46200177488) / 141150374788 | 95 | 190 |
| FV-011-01 | cece0818f68f6c88464e3445ecda74661113efa8 | [46201393402](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46201393402) / 141154155832 | 100 | 200 |
| FV-011-02 | 832c635b8f956e05784556e38fa3c1714ea5f864 | [46202420881](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46202420881) / 141157396570 | 108 | 216 |
| FV-011-04 | 7e17747881879bf555dca8b5bdbe6c3dda5dda4c | [46204725794](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46204725794) / 141164649840 | 116 | 232 |
| FV-011-08 | 351f67428e6fb647383fbd5ee3e1e641b1fd1e41 | [46207049371](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207049371) / 141172042744 | 121 | 242 |
| FV-011-09 | 5ae495f78ae0b4e1d946cd3c6f996a8fe82f599b | [46207775193](https://github.com/scientifica007/Independent-Riemann-Hypothesis-Research/actions/runs/46207775193) / 141174320180 | 129 | 258 |
| Total historical report occurrences | | 21 runs | 1357 cumulative expected occurrences | 2714 |

This re-audit does not separately re-read every old failed-run log or every historical intermediate documentation-only run; the register's descriptions of those incidents are read as historical records. Latest FV-011-11 and FV-011-12 failure logs were independently retrieved as well. The previous 129 accepted declarations remain accepted; all eleven in Part F remain pending.

## Reconciliation and documentation issues

- register.md: top-level IRHR-011 status lagged the appended correction history. Update the current status only; preserve dated submissions and incidents.
- decision-log.md: D-012, D-013 through D-018 and the methodological decisions correctly distinguish mathematical limitation from formal rejection. D-014's single-prime motivation is narrower than the formal integer-dilation scope p>=2; it is not a primality hypothesis of all sieve theorems.
- dependency-graph.md: initial diagram and table still contain snapshot OPEN labels for the analytic identification and full Euler error. Later acceptance FV-009-07 supersedes them. They remain historical conceptual edges, not extracted dependencies.
- failed-approaches.md: F-007 and F-008 pending labels describe historical submissions; their underlying fixed-multiplier equivalence and scaling results were accepted at FV-010-01 and FV-010-02 respectively. F-009 and F-011 headings have been updated to accepted status while intermediate dated follow-ups still describe pending status. Read those follow-ups chronologically. F-010 is scoped to the fixed disk, not a rejection of all inverse methods.
- insights.md: I-006/I-008's pending analytic identity is superseded by FV-009-07; I-009, I-010, I-011 corresponding verified results by FV-010-01, FV-010-02, FV-010-04; the universal shifted-ratio test was subsequently refuted, not the unshifted direction condition. I-015/016 introductory accepted labels coexist with historical pending follow-ups. I-017's wording "proposed" should be read as a now accepted estimate, not a new conjecture.
- proof-narrative.md: chronological narrative correctly separates pointwise convergence, local uniform convergence, analytic identification and inverse attainability. The old unresolved formula is one sufficient route, not the sole necessary form of an RH proof. The historical pending descriptions are superseded by dated acceptance entries.
- research-paths.md: initial atlas refers to the parent FV-011-03 snapshot, but RP-008/RP-009 rows incorporate later accepted statuses. Treat the table as an evolving synopsis, not a verbatim snapshot; dated entries govern the actual history. RP-010 is now EXPLORING, not CANDIDATE. RP-008 LIMITED only under the specified error disks, not all sieve approaches.
- proof-capabilities.md: PC-009 local kernel and PC-010 global error are accepted; PC-011 and PC-012 are candidates only. No universal certificate or RH conclusion.
- missing-tools.md: all four obligations remain OPEN. MT-003's later PC-010 update supplements the earlier table. An improved radius is not an improvement in actual coverage by itself.
- proof-synthesis.md: initial PS-005 candidate description is superseded by its later EXPLORING entry; PC-011/012 not accepted. PS-001/002/003 retain their valid conditional components. No originality claim.

Historical verification gate limitation: its previous regex searched the first report for each expected name and did not independently reject additional names or duplicate explicit reports. HA-001 checked all reports in the raw logs and found no such issue in accepted runs. FV-011-13 strengthens the explicit gate (same expected names and allowlist). The new graph tool is separate and must itself pass validation before its outputs are treated as evidence.

## Limits

No mathematical statement is newly accepted by this review. Full source/statement re-proving of all historical declarations, full proof-term extraction, and local re-elaboration are distinct tasks. The local environment lacks lean, lake, elan and direct github.com DNS access; a local build was not possible. The submitted extraction workflow is a remote independent reproduction, not a local check. No excluded mathematical source was consulted.

## Supplementary failure-log review — 2026-11-29
After the initial HA-001 acceptance audit, independently retrieved all 26 cited failed-run logs, including the three intermediate documentation-only FV-008-02 runs and FV-011-11/12. Run metadata and original error classes were compared with the register. No mathematical contradiction or misclassification requiring reversal of an acceptance was identified. The first two jobs (manifest and polynomial correction), the early notation/lint/rewrite incidents, analytic identity and cast errors, and midpoint/endpoint corrections agree with the recorded classes. The three intermediate runs 46190904313, 46190907376, 46190910034 reproduce the unknown Real.tendsto_rpow_neg_atTop and unsolved goal at EulerConvergence.lean:72–73; all are failures, not acceptance evidence. The charter v0.4 documentation-only run 46208277975 was also re-read and has both successful build and final allowlist markers; it is not counted among the 21 mathematical acceptance milestones. All 21 accepted-run audits and 26 failed-run inspections remain distinct from an independent local kernel check.

Failed-run IDs checked: 46183985124, 46184380969, 46185905630, 46186513461, 46188769861, 46189915537, 46192697956, 46193610950, 46194120162, 46195178208, 46197706644, 46198896964, 46199304267, 46199354589, 46199774523, 46203249707, 46204148235, 46205856452, 46206249626, 46206695753, 46190904313, 46190907376, 46190910034, 46233661254, 46235050215, 46235110430.
