# Validation implementation evidence

Implementation acceptance is complete. The controlled equal-coverage comparison,
corrected four-cell full-native rehearsal, source/unit/reference proofs, and both
offline archives pass. Earlier failed checkpoints below are retained as historical
evidence; the approved canonicalization/prerequisite fixes and explicit
regeneration are validated in the final section.

## Cold CI toolchain preparation (#266)

On 2026-11-02, both workflows started on the `main` push of
`e879d43e7b734318c5cad7589cbabe0e56125390`. All four jobs in each matrix
missed the cache and compiled LLVM from source. The full cache keys matched
between workflows for each tuple. The keys included the platform and architecture,
LLVM and libgc revisions, recipe 7, and a runner-specific identity digest. The
table gives the first eight characters of that digest. [Source Compatibility
run](https://github.com/bwbensonjr/emit/actions/runs/41378616136) and [Trusted
Dependency Preparation run](https://github.com/bwbensonjr/emit/actions/runs/41378616196).

| November 2 tuple | Identity digest | Compatibility queue / prepare / build (s) | Trusted preparation queue / prepare / build (s) |
| --- | --- | ---: | ---: |
| Linux X64, LLVM 22.1.0 | `554e75ba` | 2 / 5,622 / 5,497 | 2 / 5,584 / 5,459 |
| Linux X64, LLVM 23.1.0 | `ea75d495` | 2 / 7,131 / 7,021 | 1 / 7,177 / 7,069 |
| macOS ARM64, LLVM 22.1.0 | `cf44b013` | 2 / 3,712 / 3,572 | 2 / 3,428 / 3,300 |
| macOS ARM64, LLVM 23.1.0 | `60280308` | 3 / 3,996 / 3,866 | 2 / 3,382 / 3,249 |

The eight source builds covered four distinct identities. Preparation step
times totaled 20,461 s in Compatibility and 19,571 s in Trusted Dependency
Preparation, including 19,956 s and 19,077 s respectively in LLVM builds.
These are sums across overlapping jobs. Queue is job creation to job start
from the Actions API. The Compatibility prepare jobs were created after the
policy job. Preparation is the elapsed resolver/provision/bundle step, and
the build duration comes from the `build LLVM` log. Each workflow's creation
and start timestamps were equal at the API's one-second resolution.

On 2026-12-11, both workflows started on the `main` push of
`623db198abe8fa75377f6c05cd7e805d6e0a60af`. Compatibility compiled the
macOS LLVM 23 identity, and Trusted Dependency Preparation compiled the
macOS LLVM 22 identity. Each workflow restored its other three tuples from
cache. The different majors and macOS runner identity digests distinguish
these two source builds from the four matching pairs in November. Both
workflow creation and start timestamps again matched. [Source Compatibility
run](https://github.com/bwbensonjr/emit/actions/runs/48697022278) and [Trusted
Dependency Preparation run](https://github.com/bwbensonjr/emit/actions/runs/48697022269).

| December 11 tuple | Compatibility disposition, digest, queue / prepare / build (s) | Trusted preparation disposition, digest, queue / prepare / build (s) |
| --- | --- | --- |
| Linux X64, LLVM 22.1.0 | Cache `554e75ba`, 2 / 21 / 0 | Cache `554e75ba`, 2 / 29 / 0 |
| Linux X64, LLVM 23.1.0 | Cache `ea75d495`, 2 / 20 / 0 | Cache `ea75d495`, 2 / 27 / 0 |
| macOS ARM64, LLVM 22.1.0 | Cache `cf44b013`, 2 / 13 / 0 | Source `19dc7a73`, 3 / 4,529 / 4,369 |
| macOS ARM64, LLVM 23.1.0 | Source `3e1c1155`, 2 / 3,739 / 3,586 | Cache `60280308`, 3 / 12 / 0 |

### Compatibility ownership regression

For a recipe or transport change, the policy fixtures selected policy, one
preparation matrix, native tests, verification, packaging, and both offline
archives. The normal matrix selects full native on LLVM 23 and compatibility
native on LLVM 22 for both operating systems. Verification selects source
consistency, units, and four targeted reference groups (`self-emission`,
`dump-parity`, `render-datum`, and `custom-writers-source`). A PR proof of a
recipe change cannot satisfy the push. Tag and rehearsal fixtures retained
full validation and archive coverage, including archive preparation when a
tag can reuse a qualifying PR proof.

For each LLVM major, a fixture started with an absent installation and no
discoverable bundle. The preparation script reported the pinned source recipe,
and the simulated provisioner recorded one build and one probe. Three empty
same-run consumers (native, verification, and archive) each restored the packed
bundle and recorded a probe. A later run with an empty prefix resolved the
matching bundle from the simulated successful Compatibility run 42, restored
it, and recorded one probe. The final inventory per major was one build and
five probes. The fixture uses the real resolver, manifest, archive, and
preparation paths with simulated Actions responses and a stub provisioner.
The SDK-mismatch fixture prepared the consumer's own identity after rejection.

Local checks with Python 3.13 passed 19 classifier, 20 transport/resolver,
25 policy/required-validation, 13 proof-reuse, and one provisioning-version
regression. Provisioning/logging and archive-isolation fixtures passed 34 and
5 checks respectively. Actionlint passed for Compatibility, the reusable
preparation workflow, the standalone refresh, and Source Release.

## Current full-native setup baseline (#267)

The December 25 macOS samples used a disposable checkout of
`6e8088486cff24c305bedbab9b3952385f21cd74` with only the runner timing instrumentation
applied. Both used Mac15,3 (ARM64, eight cores, 16 GiB), macOS 26.6.2 (25G83),
Python 3.13.18, LLVM/clang 23.1.4, libgc 8.2.12, GNU Make 3.81, and no Chez
on PATH. Both ran `bash tools/test.sh full --jobs 3 --report REPORT` with
`EMIT_JOBS=1`, the same registry and duration hints, and fresh per-suite homes
and caches. Neither run used compiler tracing. The two runs used the same
input digest `9937db5cdd54333a35ee4c40ff3c090466de28bcb1cf1217b7e84e881b07cd36`.
OS filesystem caches were left under normal OS management. A sandboxed attempt
was excluded because the macOS `time -l` clock query needed by a memory
assertion was denied.

| Phase or clock (seconds) | Copy sample 1 | Copy sample 2 |
| --- | ---: | ---: |
| Invocation wall | 552.580 | 569.277 |
| Invocation user CPU | 1,503.093 | 1,539.681 |
| Invocation system CPU | 341.839 | 330.046 |
| Seed setup wall | 2.568 | 2.523 |
| Seed snapshot wall | 0.661 | 0.592 |
| Seed Git initialization wall | 1.719 | 1.762 |
| Seed build wall | 4.485 | 4.323 |
| Worker phase wall | 543.745 | 560.979 |
| Suite workspace setup sum | 103.848 | 100.223 |
| Suite command sum | 1,498.918 | 1,554.425 |
| Suite workspace cleanup sum | 28.158 | 28.239 |

The worker phase is invocation elapsed time with overlapping jobs. The suite
phase columns sum elapsed times across suites. Aggregate user plus system CPU
was 1,844.932 to 1,869.727 s (median 1,857.330 s). Local queue and provisioning
were unavailable. Both runs passed all 89 suites, with 90 distinct coverage
labels and 1,749 explicit `[OK]` markers among suites that print them. The
registry and per-suite outcomes are the assertion inventory across all suites.
Both seed and checkout proof inputs passed the runner's integrity checks.

In six serial pairs against a built seed of 5,282 regular files and 59,039,047
bytes, a `/usr/bin/true` suite using shared read-only inputs took a median
0.004 s end to end (0.004 to 0.005 s), including 0.003 s in command launch,
wait, and process cleanup. The same command in private full copies took a
median 1.101 s (1.058 to 1.214 s), of which 0.858 s was workspace setup and
0.238 s was removal. Median user and system CPU were 0.086 s and 0.990 s for
the private case, versus 0.001 s and 0.002 s for the shared case. This isolates
the copy and cleanup cost without compiler or test work.

Six separate cold/warm pairs used `EMIT_VERBOSITY=verbose build/emit run -O1
--manifest test/modules/emit-libs.scm test/modules/prog-mylib.scm` with a fresh
cache for each cold trial and the same cache for its warm trial. All printed
`142`. Cold elapsed times were 0.777 to 1.005 s (median 0.784 s), with median user
and system CPU of 0.917 and 0.085 s. Warm elapsed times were 0.085 to 0.087 s
(median 0.086 s), with median user and system CPU of 0.080 and 0.013 s. In the
first pair, Emit reported five transformed modules and two native objects
generated on the cold run, then one transformed module and two reused objects
on the warm run. This identifies an in-process cache cost for that fixture.
The full-profile reports cannot apportion every suite's cache recompilation
inside its command time.

A separate serial `--trace-compilers` run passed `artifact-cache-baked-set`,
`native-object-cache`, and `native-build-configuration`. The seed called
external compiler work four times with one make call. The three suites
respectively recorded 0, 2, and 9 external compiler-work calls, 0, 5, and 0
compiler queries, and 1, 1, and 7 make calls. External work counts include
linking and preprocessing. The baked-set suite's in-process work produced no
external compiler invocations for the trace to count.

The full-copy setup cost recurred in all 89 native suites. The candidate is
copy-on-write seed cloning on macOS, with the existing private copy as the
fallback. The expected saving is less system CPU and elapsed time spent
materializing each workspace. Commands, initial cache state, assertion
inventory, and mutable per-suite paths should agree between modes. The
acceptance comparison requires lower aggregate CPU in repeat runs, with no
repeatable increase in invocation wall time.

Raw reports, suite logs, and the two attribution controls are under
`/private/tmp/emit-validation-267.vu9OIa` on the measurement host.

### Representative workspace checks

Both hosts ran `installed-layout-libraries-support-files`,
`native-build-configuration`, `native-object-cache`, and `package-manager`
with three workers in each mode. Both modes passed all four suites on both
hosts with matching coverage and exit codes. Seed and proof-input checks passed
and the checkout status and diff matched byte for byte before and after.

| Platform | Forced full-copy setup | Automatic setup | Runner regressions |
| --- | --- | --- | --- |
| macOS 26.6.2 ARM64, LLVM 23.1.4 | 4 full copies | 4 directory clones | 24 passed |
| Ubuntu 26.04.1 ARM64 on Docker Desktop `overlayfs`, LLVM 22.1.2 | 4 full copies | 4 full copies | 23 passed, 1 macOS-only check skipped |

The runner fixtures checked regular files, executable modes, directory and
symlink timestamps, relative symlink targets, independent writes, and seed
bytes. They also checked fallback from a partial clone and log retention and
workspace removal after a failed or cancelled suite. The Linux proof uses a
non-root container with libgc 8.2.12 and Python 3.14.4. These representative
runs are correctness checks. The measured full-profile comparison uses macOS.

### Full-profile copy-on-write comparison

The two clone samples used the same checkout revision, toolchain, worker
counts, cache conditions, registry, and duration hints as the copy samples.
Only `tools/test-runner.py` differed. The instrumented copy runner had SHA-256
`dac61b617f933eea4f3a0601f4f0a8f31101c7e91791904b336eae0ddab8f767`. The
candidate runner had SHA-256
`0a495a58b6e11436b1d3dc8ac799d58697514a73fd6a82cdb565246435b9d6cb`, and both
clone reports recorded input digest
`57fe699c8945ae33fb8c04e1cd17a2a968434d2ae4dc90f7787fe73b3eb91335`.

| Phase or clock (seconds) | Copy 1 | Copy 2 | Clone 1 | Clone 2 |
| --- | ---: | ---: | ---: | ---: |
| Invocation wall | 552.580 | 569.277 | 524.103 | 523.677 |
| Invocation user CPU | 1,503.093 | 1,539.681 | 1,509.557 | 1,522.851 |
| Invocation system CPU | 341.839 | 330.046 | 254.500 | 259.668 |
| Invocation aggregate CPU | 1,844.932 | 1,869.727 | 1,764.057 | 1,782.519 |
| Seed setup wall | 2.568 | 2.523 | 2.418 | 2.506 |
| Seed snapshot wall | 0.661 | 0.592 | 0.550 | 0.610 |
| Seed Git initialization wall | 1.719 | 1.762 | 1.703 | 1.727 |
| Seed build wall | 4.485 | 4.323 | 4.489 | 4.348 |
| Worker phase wall | 543.745 | 560.979 | 515.367 | 515.029 |
| Suite workspace setup sum | 103.848 | 100.223 | 12.606 | 12.843 |
| Suite command sum | 1,498.918 | 1,554.425 | 1,509.310 | 1,507.939 |
| Suite workspace cleanup sum | 28.158 | 28.239 | 23.239 | 23.825 |

Median aggregate CPU fell from 1,857.330 to 1,773.288 s (4.5%). System CPU
fell from 335.942 to 257.084 s (23.5%). User CPU remained within the original
sample range. The aggregate CPU ranges are disjoint, and both clone wall
times were below both copy samples. Median wall time fell from 560.929 to
523.890 s (6.6%). Summed workspace setup elapsed time fell from a median
102.036 to 12.725 s (87.5%). Seed build and summed command time remained
within the copy sample ranges or within 0.004 s of them. The system CPU and
workspace setup changes match the predicted savings from directory cloning.

Repeating the serial no-op control with clones reduced median workspace setup
from 0.858 to 0.125 s and median system CPU from 0.990 to 0.307 s. Median command
elapsed time stayed at 0.003 s. In the separate native-cache fixture, median
cold and warm times were 0.782 and 0.087 s with the candidate, compared with
0.784 and 0.086 s with the copy runner. This isolates the setup savings from
the command startup and cache differences. Repeating the three-suite external
compiler trace with clones preserved the seed and suite compiler-work, query,
and make counts exactly.

Both candidate runs recorded 89 clones. All four runs passed the same 89 suite
IDs with the same exit codes, 90 coverage labels, and 1,749 explicit success
markers. The ordered inventory of `(suite ID, status, exit code, coverage)`
has SHA-256 `0b561c5d497b28019b322ef3ffe7e5fe939b38be02847cfe4a3a82d4624a6f56`
in all four reports. Seed and checkout proof inputs passed their integrity
checks. The full-profile timing claim covers the tested macOS filesystem and
toolchain. Linux exercised the private-copy fallback in the representative suites.

## Local environment

Measurements on 2026-10-18 use Mac15,3, ARM64, eight physical/logical CPUs,
16 GiB RAM, macOS 26.6.2, LLVM/clang 23.1.2, libgc 8.2.12, and Chez 10.4.1
where explicitly required. Native baseline PATH excludes Chez; native builds
use explicit matching CC/CXX/LLVM_CONFIG and libgc include/library paths.
Dependencies were already installed. Queue/provisioning time is not applicable
locally and remains separate from project build and tests.

The immutable pre-change checkout is commit
`a6238520b38551b1042e9f35a5768e0bcdd29d36`. Initial detailed macOS `time -l`
returned nonzero after a successful build because sandboxed clockrate access was
denied; no test result was taken from that attempt. Portable `time -p` is used
for the retained baseline logs. Lightweight implementation checks overlapped
parts of the baseline; record the observed variation rather than assuming a
quiet host or comparing isolated single best samples.

### Cache-state correction

The first two legacy samples used the ambient macOS user-cache location, outside
the sandbox's writable roots. The new runner instead supplies writable isolated
caches. Large per-suite differences exposed this mismatch (for example, import
sets took 197-200 s in those legacy samples versus 35.380 s in the first new
sample, with the same 74 passing assertions). These initial legacy samples are
ambient-sandbox evidence, not the accepted equal-coverage speed comparison.

Controlled legacy samples must explicitly provide a fresh writable `EMIT_CACHE`
per invocation. The legacy runner may share that cache across its suites, while
the new runner deliberately isolates suites; both begin with writable empty
caches. Record this policy difference, which favors legacy cross-suite reuse,
and do not attribute cache availability to scheduling improvement.

## Completed checks

- Both pre-change full-native baselines passed all 53 suites without Chez:
  2,553.87 and 2,410.48 s wall (median 2,482.175 s, range 2,410.48-2,553.87 s),
  with dependencies already installed. User/system times were 2,435.81/47.46 s
  and 2,338.88/38.74 s. These cache-mismatched samples are excluded from the
  accepted comparison below.
- Both new-runner full-native samples passed all 53 suites without Chez:
  report durations were 682.665 and 682.890 s. The first took 682.90 s external
  wall time, 4.084 s seed build, 675.108 s worker execution, and
  1,200.32/95.15 s user/system time. Both ran
  immutable checkpoint `cbd2e55f6c7708b33bc97d5682cbc9a9753a987a` with two
  workers, writable per-suite caches, and unchanged seeds.
- Final three-sample documentation policy durations were 0.330, 0.313, and
  0.315 s (median 0.315), with no build or suites selected. All 15 compiler
  source units passed in 6.414, 6.367, and 6.347 s (median 6.367) after the
  recorded harmless compiler comment fixture; no native build or regen ran.
- Runtime comment-fixture feedback passed in 71.941, 72.112, and 71.770 s
  (median 71.941); each sample used the changed-runtime development selection,
  not the full-native profile.
- Native-host comment-fixture feedback passed in 94.548, 94.059, and 94.235 s
  (median 94.235), retaining configuration, toolchain-discovery, installation,
  CLI/doctor, and native execution checks in its focused selection.
- Runner regressions cover GNU `timeout` descendants in separate process
  groups, a SIGTERM-ignoring child, failed aggregate reports on interruption,
  private home/cache roots, and inherited install-destination overrides.
- Classifier regressions retain independent staged/unstaged obligations and
  compiler dependencies aliased into otherwise allowlisted Markdown. Source
  fingerprints include internal symlink target bytes and reject unsafe aliases.
- The three selected native configuration, VERSION, and installation suites
  passed concurrently with two workers: 79.248 s wall, 4.410 s seed build,
  72.475 s worker execution. No tracked compiler/bootstrap bytes changed.
- The first focused native development selection passed all three suites:
  37.263 s wall, 4.084 s seed build, 29.095 s worker execution. This is focused
  feedback, not equivalent coverage to the 53-suite full profile.
- All 15 direct source units passed in every comparison sample. Per-unit
  repository copies took 14.520, 14.619, and 14.422 s (median 14.520). Shared
  immutable inputs with private temporary/cache roots took 9.034, 6.310, and
  6.097 s (median 6.310). Before/after seed hashes matched. Coverage tests pin
  all 15 groups, including REPL import transactions, to the source-unit profile.
- Targeted reference selection passed self-emission, dump parity, and datum
  rendering: 25.205 s wall, with all three explicitly selected groups retained.
- [R7RS assembly evidence](VALIDATION-SETUP.md) compares byte-identical programs
  for all 21 sections and records setup-only process counts/timings. This is not
  a full-native speedup measurement.

Raw local reports/logs are retained under `/private/tmp/emit-streamline-*`,
`/private/tmp/emit-units-*`, and their printed per-invocation log directories.
These temporary paths are evidence locations on the measurement host, not
portable project inputs. Reproduce them using the documented harness and retain
the emitted JSON and logs alongside future measurements.

## Controlled equal-coverage comparison

Both controlled legacy runs used baseline commit
`a6238520b38551b1042e9f35a5768e0bcdd29d36`, the same installed dependencies and
hardware recorded above, no Chez, and a distinct initially empty writable
`EMIT_CACHE` per invocation. Both full-native logs end with 53 suites and zero
failures; both reports have `test_returncode: 0`. The new-runner samples above
also passed all 53 registered native suites without Chez. The legacy runner
shares its invocation cache across suites; the new runner isolates each suite.
The inventory consistency check retains every legacy native group.

| Measured phase | Legacy sample 1 | Legacy sample 2 | New sample 1 | New sample 2 |
| --- | ---: | ---: | ---: | ---: |
| Project build | 3.910 s | 3.824 s | 4.084 s | 3.865 s |
| Full-native test execution | 977.047 s | 960.798 s | 675.108 s | 675.300 s |
| External invocation wall time | 983.05 s | 966.74 s | 682.90 s | 683.08 s |
| User CPU time | 915.24 s | 897.09 s | 1,200.32 s | 1,202.62 s |
| System CPU time | 33.79 s | 32.05 s | 95.15 s | 94.52 s |

Full-native test execution has a legacy median of 968.9225 s (range
960.798-977.047 s) and a new median of 675.204 s (range 675.108-675.300 s):
30.31% less elapsed test time. The slowest new sample is 285.498 s faster than
the fastest legacy sample, exceeding either observed within-pair range.
This measures the combined setup/isolation/scheduling implementation with equal
native coverage; it does not attribute the gain to a single optimization or
profile reduction. Each sample builds once and invokes one full runner.
External compiler counts were not instrumented in these timing runs and remain
unknown; separate telemetry runs must not be mixed into this timing comparison.
Local queue and dependency provisioning are not applicable (`null` in reports).

The wall-time gain has a CPU cost: median user+system CPU rises from 939.085 to
1,296.305 s (38.04%). The new runner uses two workers and private suite copies
and caches, while legacy suites share a checkout and invocation cache. These
measurements establish shorter elapsed feedback, not lower aggregate CPU use.
Further safe setup reuse needs separate measurement and must preserve isolation
and invalidation assertions.

Raw controlled reports are `/private/tmp/emit-streamline-controlled-baseline-1.json`
and `-2.json`; each identifies its retained build and full-native logs. New
reports are `/private/tmp/emit-streamline-modern-1.json` and `-2.json`.

## Proof reuse and rehearsal findings

The 11 runner-source checks pass, including source/bootstrap/toolchain hash
invalidation, failed/cancelled/missing proof rejection, invocation-local lifetime,
and duplicate selection running a source proof only once. All 22 source-proof
fixtures and 15 classifier checks pass. Contributor obligations are documented
in `AGENTS.md` and `docs/DEVELOPMENT.md`.

Non-publishing [rehearsal 39174934899](https://github.com/bwbensonjr/emit/actions/runs/39174934899)
uses commit `f1ee629bf32a00c20dcb49b0fd4740e2153b97d9` on the change branch.
Its canonical Linux source proof passed in 630.073 s, reproducing all five
bootstrap modules with no differences. Both exact offline archives, packaging
identity/retry guards, policy checks, and all four candidate preparation jobs
passed. This is partial rehearsal evidence; native and reference acceptance
remain open.

All four Linux/macOS LLVM 22/23 full-native cells each passed 51/53 suites.
The cyclic-datum and printer suites timed out during cold REPL library setup,
before their evaluated regression forms. Their legacy cross-suite cache had
hidden that setup cost. The tests now prepare their own private REPL cache in
a separately bounded setup step, preserving the 30-second termination/recovery
checks. Setup failure and timeout remain fatal with retained diagnostics.
Four dedicated setup checks cover this propagation and verbosity, plus the
CI Chez wrapper's boot-name and argument handling.

The corrected cyclic-datum and printer suites pass locally with fresh private
caches: 18/18 and 21/21 assertions, respectively (25.727 and 22.448 s suite
time). Each measured startup setup took 16 s; subsequent regression sessions
retain their original 30-second limits. The two-suite report is
`/private/tmp/emit-apply-repl.json`. These are focused correction checks,
not a replacement for the four-cell CI rehearsal.

The source-unit job failed because the renamed Debian `scheme` symlink selected
`chez.boot`, which is not installed. The workflow now executes `scheme` through
a wrapper preserving its executable name. Full reference verification was not
reached in that attempt. No compiler-source or bootstrap files changed for
these infrastructure corrections; regeneration in the developer checkout is
not required.

The ten policy checks and classifier fixtures cover compiler/bootstrap/assembly
source selection, host-only omission, canonical targeted reference selection,
weekly/manual full verification, and failed/missing/cancelled proof rejection.
The real rehearsal's required aggregator failed after unavailable Chez units
and native timeouts; publication was skipped. Passing source consistency did
not conceal unavailable independent-host verification. A successful corrected
full/reference rehearsal is still required for tasks 6.4 and 7.2.

Downloaded diagnostic artifacts are retained at
`/private/tmp/emit-apply-rehearsal.8CqMWt` on the measurement host.

## Dependency preparation acceptance

All four preparation jobs in that rehearsal succeeded and transferred their
same-run candidates to isolated native consumers. Every native consumer's
restore/re-probe step succeeded, as did canonical verification and both archive
consumers' restore/re-probe steps. For LLVM 23, the macOS candidate was
51,249,107 bytes (2.13 s extraction), and the Linux candidate was 76,198,945
bytes (2.48 s extraction). Consumers only restore and re-probe; no LLVM source
build runs there. Producer caches were warm; consumer transfer is independent
of those caches. This proves candidate transport, not a seeded trusted-main
channel or complete native correctness.

All 14 bundle/resolver/preparation tests pass. They include approved
main/push/schedule/manual policy, rejected PR/fork/failed producers,
missing/expired artifacts, digest/identity/stamp rejection, safe extraction,
and cache-free approved artifact restoration. The new forced-miss fixture
executes the actual preparation and bundle code for both recipe majors. It
stubs the expensive source-build boundary and observes exactly one build and
four probes per recipe: preparation plus three initially empty
native/archive/verification consumers. It does not claim real cold LLVM build
durations. Actual provisioning probe fixtures separately retain exact version,
SDK, dylib normalization/signing, LTO, C-API, and runtime checks.

Trusted default-branch seeding remains the documented post-merge follow-up in
`docs/TOOLCHAIN.md`; no PR-controlled artifact is published into that channel.

## Measurement report checks

All 14 baseline-harness checks pass. Scenario runs now retain the child runner
report and its separate project-build/test phases, selected coverage and native
telemetry, rather than only an aggregate wall time. Missing child reports fail
measurement. Documentation policy explicitly records no build or tests, while
legacy unobserved phase values and local queue/provisioning remain unknown.
Native tracing is rejected for direct source-unit scenarios.
Scenario and selected-suite runner invocations are counted explicitly, and
quiet metadata runs preserve JSON while suppressing stderr narration.

## Representative edit feedback

Fresh three-sample runs use immutable implementation commit
`c754dc58dc67edd8c2646d0d6f48ad5fb701f47a` and the same machine/dependencies
recorded above. Each disposable snapshot receives the harness's exact recorded
comment/prose fixture. The compiler scenario alone includes Chez on PATH;
runtime, host and prose scenarios exclude it. Every invocation starts a fresh
runner seed and private suite caches. All 12 samples pass. Some native samples
overlap the separate compiler-counting runs; these are observed local feedback
times, not quiet-host component benchmarks.

| Fixture | Wall samples (s) | Wall median (range), s | Median build / worker test (s) | Selection |
| --- | --- | --- | --- | --- |
| Compiler pass comment | 6.616, 6.395, 6.421 | 6.421 (6.395-6.616) | 0 / 3.123 | 15 direct current-source units |
| Runtime C comment | 74.223, 74.813, 72.789 | 74.223 (72.789-74.813) | 4.033 / 66.712 | 9 focused runtime/execution/CLI groups |
| Native host comment | 97.978, 95.659, 102.228 | 97.978 (95.659-102.228) | 4.056 / 90.569 | 6 discovery/configuration/install/CLI/execution groups |
| Prose addition | 0.282, 0.265, 0.271 | 0.271 (0.265-0.282) | 0 / 0 | Policy only; zero suites and no LLVM work |

Each scenario report records three runner invocations. Raw reports are
`/private/tmp/emit-apply-scenario-{compiler,runtime,host,documentation}.json`;
each retains the exact fixture, command, runner JSON and logs for every sample.
Local queue/provisioning remain `null` independently of build/test phases.
Wall time also includes snapshot, fingerprint, cleanup and command overhead;
it is not simply build plus worker time.

All four retained pre-change fixture plans select `bash run-all-tests.sh`.
The two controlled complete legacy invocations above take 966.74-983.05 s wall
(median 974.895 s). Those measure the common old native obligation, not twelve
additional fixture-specific baseline runs; compiler acceptance previously also
required developer verification. Every focused sample is shorter than the
fastest complete legacy run, but the selections establish narrower claims.
Compiler units are pre-regen feedback, not acceptance of a semantic compiler
change; source/native/reference obligations still follow the contributor
workflow. Harmless comment fixtures measure selection/build overhead, not the
correctness of a changed compiler algorithm.

The separate controlled 53-suite comparison establishes the equal-coverage
elapsed improvement. Neither this smaller selection nor moving reference
checks to different triggers is counted as that speedup. Documentation policy
fixtures and CI plan tests establish zero toolchain provisioning, while ordinary
code policy selects two LLVM 23 full and two LLVM 22 focused cells. Cold
dependency consumption is covered separately by candidate transfer and the
forced-miss transport fixtures.

Separate one-sample native counting runs at commit `3558d9b` exercise the same
runtime and host fixtures with transparent proxies. They are not timing samples.
The runtime selection observes four seed compiler-work calls plus five suite
calls, 11 compiler queries, and ten Make calls total; `src/emit.cpp` and
`src/runtime/runtime.c` each compile once. The host selection observes four
seed compiler-work calls plus 21 suite calls, 12 queries, and 15 Make calls;
each of those source files compiles five times across the seed and intentional
configuration/prefix fixtures. These are observed external calls/object
compiles, not in-process Scheme/LLVM counts or inferred rebuilds from Make.
The source-unit profile launches no native build, and documentation launches
neither a build nor suites. Uninstrumented counts stay unknown in timing runs.
Raw counting reports are `/private/tmp/emit-apply-count-runtime.json` and
`/private/tmp/emit-apply-count-host.json`, with retained child reports and raw
JSONL paths. A missing trace file for a zero-observed-call suite is the
telemetry contract's zero, not a failed build or a silently omitted assertion.

## Integrated non-publishing rehearsal

[Run 39182790264](https://github.com/bwbensonjr/emit/actions/runs/39182790264)
manually validates commit `c754dc58dc67edd8c2646d0d6f48ad5fb701f47a` on the
change branch. All four cells run `full`, not the ordinary LLVM 22 focused
profile. Each report records 53 selected/passing suites, unchanged immutable
seed and proof inputs, and no failures.

| Cell | LLVM version | Seed build (s) | Native worker execution (s) | Native runner wall (s) |
| --- | --- | ---: | ---: | ---: |
| Linux x86_64 / 22 | 22.1.0 | 8.814 | 1,243.933 | 1,254.995 |
| Linux x86_64 / 23 | 23.1.0 | 11.242 | 1,240.967 | 1,254.735 |
| macOS arm64 / 22 | 22.1.0 | 6.814 | 1,084.161 | 1,094.206 |
| macOS arm64 / 23 | 23.1.0 | 9.913 | 1,185.870 | 1,200.573 |

These are runner phases, not whole-job timings: checkout, dependency restore
and probes, and the CI entry point's preliminary build remain separate.
Workflow creation at 00:53:23 UTC and policy start at 00:55:03 UTC on
2026-10-19 give 100 s initial queue/concurrency wait; later dependency waits
are not counted as native execution. All four preparation jobs and all
consumer restore/probe steps pass. Producer caches are warm; consumers use
the transferred immutable candidates without rebuilding LLVM.

Packaging identity/determinism/retry guards and both exact Linux/macOS offline
archive validations pass. The isolated canonical source workflow step passes
in 842 s (841.126 s runner report), followed by all 15 direct Chez units in
6.410 s. Complete reference verification finishes in 1,099.042 s with 20/25
groups passing. Its independent-host fixed-point group passes in 449.446 s,
but five other groups fail, so the required aggregate fails and publication is
skipped. Manual dispatch creates no tag.

Reports are retained under
`/private/tmp/emit-apply-rehearsal.8CqMWt/final-native/compatibility-*`.
Later commit `3558d9b` changes only baseline narration, its local regression
test, and CPU-cost documentation; all 14 baseline-harness checks pass locally.
It changes no native/compiler/bootstrap/library code or archive/reference
validation commands. The rehearsed source archive remains the exact `c754dc5`
payload; any future tag must validate its own exact payload.

### Remaining acceptance blockers

[Issue #137](https://github.com/bwbensonjr/emit/issues/137) records the incomplete
reference prerequisites: the LLVM distribution omits backend commands used by
the Chez driver, and Debian's installed Chez lacks `path-build`. The binding
parity suite passes locally with Chez 10.4.1. The demo backend harness also
overwrote inherited/exported `CC` with its Scheme driver; it now uses a dedicated
argument array, preserving the native compiler environment. All five local
verification-setup tests pass, including that exported-CC regression. The LLVM
distribution and compatible CI Chez provisioning still need correction.

[Issue #136](https://github.com/bwbensonjr/emit/issues/136) records the SRFI 227
interface mismatch reproduced on Linux and local Chez 10.4.1. The full suite
passes 38 checks but fails export byte parity; its runtime values, cache checks
and emitted IR agree. Retaining a full-suite fixture shows 7,068 native export
bytes versus 6,944 Chez bytes, with `equal?` returning `#t` for the parsed data.
Compiler-owned `(lambda core (builtin core lambda) lambda)` descriptors have
different aliasing, so the shared renderer assigns different graph labels.
A smaller direct compilation produces identical bytes; compilation/cache
history exposes the difference. The existing byte comparison has not been
weakened or removed.

The user approved extending this change to canonicalize compiler-owned
interface metadata and cross the explicit regeneration barrier. The retained
byte comparison remains unchanged. Tasks 6.4, 7.2 and 7.3 remain unchecked
pending a successful corrected rehearsal.

Failed reference reports are retained at
`/private/tmp/emit-apply-rehearsal.8CqMWt/final-proofs`; the complete job log is
`/private/tmp/emit-apply-reference.log`. The retained local full-suite fixture is
`/private/tmp/emit-exports-parity.KzQv0Z`, with its failed native interface under
the printed temporary directory in `full.log`. The original compiler/bootstrap
sources remained unchanged at that checkpoint.

### Approved acceptance fixes

The shared export renderer now rebuilds schema-owned metadata without
incidental spine sharing and interns complete binding descriptors, including
their spelling and lexical keys. Transformer aliases share a payload by origin;
user syntax graphs retain explicit identity and cycles, without structural
hash-consing of user datums. Both retained mismatching SRFI 227 artifacts render
as the same 8,229-byte canonical datum under Chez. Added unit assertions cover
allocation/restoration history, idempotence, distinct lexical keys/aliases,
identifier fallbacks, forged reader-vector tags, and user pair/string sharing
and cycles. Existing full-suite export byte comparisons are unchanged.

Recipe 6 adds exact-version `llvm-as`, `llvm-link`, and `lli`, plus a two-module
assembly/link/JIT execution probe on every provision/restore. Failure-injection
tests exercise all four subprocess steps; the real probe also passes with local
LLVM 23.1.2. Relative-root joining no longer requires Chez's newer `path-build`;
the actual driver helpers are tested by the binding source units.

Pre-regeneration validation passed all 15 direct source-unit suites (5.932 s)
and the Chez-only Snow package checks (4/4). Reports/logs are retained at
`/private/tmp/emit-fix-pre-regen-final-units.json` and
`/private/tmp/emit-fix-pre-regen-snow.log`. These are current-source checks, not
evidence that native bootstrap artifacts include the fixes.

Explicit `make regen` then completed in 472 s, with four self-compiles and a
fixed point at iteration 1 (234 s fixed-point stage, 231 s final emission stage).
All five declared bootstrap modules were regenerated or verified stable;
the two baked modules stayed byte-identical. The resulting `build/emit` is
2,857,352 bytes and `build/schemec` is 963,768 bytes. The log is retained at
`/private/tmp/emit-fix-regen.log`. Compiler inputs were frozen before regeneration
and remain unchanged during subsequent acceptance validation.

Post-regeneration source units passed 15/15 in 6.341 s. The full cross-host Snow
suite passed 39/39, including the unchanged SRFI 227 export byte comparison;
complete backend equivalence also passed. Native, source, and reference
acceptance profiles run concurrently for correctness evidence, not as additional
samples of the controlled performance comparison above.

All required local post-regeneration profiles passed:

| Profile | Result | Runner elapsed |
| --- | --- | ---: |
| Full native, without Chez | 53/53 suites | 768.047 s |
| Direct source units | 15/15 suites | 6.341 s |
| Isolated source consistency, without Chez | All five modules identical | 673.206 s |
| Complete reference | 25/25 suites | 797.905 s |

The reference fixed-point group independently re-derived the committed modules
from Chez; the source profile separately reproduced all five bootstrap modules,
including the matching uncommitted source/IR pair. Native cyclic-datum and printer
regressions also passed. Compiler/bootstrap inputs and isolated seeds stayed
unchanged throughout validation. Raw JSON reports are retained as
`/private/tmp/emit-fix-{full,units,source,reference}.json`, with corresponding logs.

The restricted Chez-free PATH selected LLVM clang 23.1.2 rather than the Apple
clang default used for the initial regeneration. Accordingly, those native
reports conservatively retain a toolchain-mismatched local fingerprint label;
the successful independent source comparison, not that hint, establishes current
source/bootstrap consistency. CI will use its explicit pinned CC/CXX throughout.
Policy, bundle, version, runner, classification, coverage, source/fingerprint,
telemetry, measurement-harness, prerequisite, archive-isolation, discovery, and
range-assembly self-tests all passed. Strict OpenSpec validation also passed.

### Corrected non-publishing CI rehearsal

[Run 39243651510](https://github.com/bwbensonjr/emit/actions/runs/39243651510)
tests commit `112d9a7a11345f8004aa96fe49756da1a939ed89`. Recipe 6 invalidated
the previous installations, so each tuple performed one exact source build.
All four preparations passed their native and new bitcode backend probes:

| Tuple | LLVM source build | Provision through probes | Bundle bytes |
| --- | ---: | ---: | ---: |
| Linux LLVM 22.1.0 | 6,033 s | 6,104 s | 74,893,709 |
| Linux LLVM 23.1.0 | 6,449 s | 6,510 s | 76,321,143 |
| macOS LLVM 22.1.0 | 4,071 s | 4,175 s | 49,444,456 |
| macOS LLVM 23.1.0 | 3,264 s | 3,371 s | 51,330,837 |

These are cold dependency costs, not Emit test durations or speedup samples.
Provisioning includes fetch/configure/install/probes; bundle packaging, upload,
runner setup, and queue time are separate. Logs are retained at
`/private/tmp/emit-fix-ci-{linux,macos}{22,23}-prepare.log`.

Both exact offline archive jobs passed. Isolated Linux/macOS consumers restored
the new LLVM 23 candidate bundles in 2.48/3.58 s, reran the backend probes, and
performed no LLVM source build. The offline source builds took 46/65 s,
respectively, with network and checkout reads denied. Logs are retained at
`/private/tmp/emit-fix-ci-{linux,macos}-archive.log`.

All four full-native cells passed 53/53 suites, with unchanged bootstrap inputs
and isolated seeds:

| Tuple | Runner elapsed | Seed build | Suite execution |
| --- | ---: | ---: | ---: |
| Linux LLVM 22 | 1,232.290 s | 11.774 s | 1,217.898 s |
| Linux LLVM 23 | 1,208.401 s | 11.125 s | 1,194.626 s |
| macOS LLVM 22 | 1,390.256 s | 10.602 s | 1,374.426 s |
| macOS LLVM 23 | 1,266.751 s | 7.730 s | 1,255.172 s |

The complete CI proof set passed on LLVM 23.1.0 and Ubuntu Chez 9.5.8:

| Proof | Result | Runner elapsed |
| --- | --- | ---: |
| Chez-free source consistency | All five bootstrap modules identical | 907.062 s |
| Direct source units | 15/15 suites | 6.685 s |
| Complete reference | 25/25 suites | 1,254.145 s |

The independent-host fixed-point group passed in 468.226 s. All five previously
failing reference groups passed, including the complete Snow cross-host artifact
parity suite (89.441 s); its byte comparisons remain unchanged. The source and
bootstrap digests match the locally validated inputs, and every report retains
unchanged-seed/input checks. This verifies both canonicalization and the backend
prerequisite/older-Chez fixes on the actual CI host.

`Required validation` passed. The manual rehearsal's `publish` job was skipped;
it created no public tag or release. All 29 OpenSpec implementation tasks are
complete. Trusted default-branch channel seeding remains the documented
post-merge rollout, not a simulated publication from this branch.

Native reports/logs and source/unit/reference reports are retained under
`/private/tmp/emit-fix-ci-evidence.nqlO0L/{compatibility-*,compiler-verification}`.
The verification job log is `/private/tmp/emit-fix-ci-verification.log`; final
run/gate metadata is `/private/tmp/emit-fix-ci-final.json`. The tested compiler
and bootstrap remain committed at `112d9a7`; subsequent acceptance bookkeeping
changes only documentation and task status.

## Distribution channels: first release 0.1.1

Change `low-cost-distribution-channels`, recorded 2026-10-23.

**Source release.** Tag `v0.1.1` is on merge commit `4d7ac42`. Release run
[39951247509](https://github.com/bwbensonjr/emit/actions/runs/39951247509)
passed all four full native cells, source, units, and reference verification,
and both offline archives. It published
[v0.1.1](https://github.com/bwbensonjr/emit/releases/tag/v0.1.1):
`emit-0.1.1.tar.gz`, SHA-256
`882be3ccca53f9cd8c61d8825bcff38ee09ad72c13898b309ac2f8e745440e5c`. `v0.1.0`
is unchanged.

**Channel promotion.** That release's success triggered channel run
[39956760742](https://github.com/bwbensonjr/emit/actions/runs/39956760742).
Promotion was single-step, which the maintainer chose: each channel runs its own
acceptance against the published archive, and only then promotes.

- Attempt 1 passed identity, both Nix systems, and OCI. It failed in two pull
  request steps, both caused by permission settings:
  - The tap token had read-only Contents, so the push was rejected with 403.
  - The repository did not allow Actions to create pull requests, so PR
    creation failed after the branch was pushed. That PR was opened by hand
    from the same branch.
- Attempt 2 reran only the failed jobs, after the token was granted
  Contents: Read and write and the Actions setting was enabled. Every job
  passed, and the reruns were idempotent: the OCI job was not rerun, and the
  flake job found its existing branch and pull request.

| Channel | Promotion | Merged |
| --- | --- | --- |
| OCI | `ghcr.io/bwbensonjr/emit:0.1.1` and `:latest`, digest `sha256:3c5308b898f01a63308556c276a94b95c57d0a91350bd5edc9bd35a85c2b5278`, publicly pullable | (direct push) |
| Homebrew | `Formula/emit.rb` for the release URL and SHA-256 above; `brew test-bot` passed on `macos-26` and Ubuntu | [homebrew-emit#2](https://github.com/bwbensonjr/homebrew-emit/pull/2) |
| Nix | `packaging/release.json` pinning `v0.1.1` | [emit#143](https://github.com/bwbensonjr/emit/pull/143) |

**Installed checks from the public channels, after merge:**

| Channel | Command | Result |
| --- | --- | --- |
| Homebrew | `brew install bwbensonjr/emit/emit` (Apple Silicon, maintainer's Mac) | installs and runs; a stale `~/.local` source install first had to be removed with the new `make uninstall` |
| OCI | fresh `docker pull --platform linux/amd64 ghcr.io/bwbensonjr/emit:0.1.1` | digest `sha256:3c5308b…`; labels version `0.1.1`, revision `4d7ac42`; `emit 0.1.1 (LLVM 22.1.2)`; doctor ok with the pinned `/usr/lib/llvm-22/bin/clang`; `tools/channel-accept.sh` 11/11 with `--network none --read-only --user 12345:12345` |
| Nix | `nix run github:bwbensonjr/emit -- --version` on `x86_64-linux` (emulated) | `emit 0.1.1 (LLVM 22.1.8)`; `packages.x86_64-linux.default.version` is `0.1.1`; doctor ok with the pinned Nix clang; acceptance 11/11 outside any shell with networking unshared |

**Documented rehearsal dispatch.** `gh workflow run channels.yml -f tag=v0.1.1
-f publish=false`, as written in `docs/RELEASE-PIPELINE.md`, produced run
[40011418618](https://github.com/bwbensonjr/emit/actions/runs/40011418618).
Identity, Homebrew, both Nix systems, and OCI passed against the published
archive. `nix-promote` and every promotion step were skipped. No tap or emit
pull request was created, and no image tag was pushed.

**Findings fixed during the rollout:**

- The OCI promotion now pushes from an unpacked `oci:` layout, because
  `skopeo`'s `oci-archive:` transport needs root to unpack.
- The Homebrew formula test now clears inherited compiler variables.

**Open follow-up:**

- The Homebrew credential preflight checks `permissions.push`, which reports
  the account's role rather than the fine-grained token's scope. It passed for
  a token that could not push. An authenticated `git push --dry-run` would
  catch this before building.

### Spec scenario reconciliation (task 11.1)

Each of the 18 scenarios in the `distribution` delta, with the evidence that
satisfies it:

| Scenario | Evidence |
| --- | --- |
| Initial channel metadata is prepared | The first channel release is `v0.1.1`, newer than `v0.1.0`. It passed the unchanged source-release gates (run 39951247509). The `v0.1.0` tag and assets are unchanged. |
| Package source identity disagrees | `tools/channel-identity.sh verify` rejects a wrong digest, a different version, a missing field, a missing file, and a `file://` URL outside rehearsal (`test/release-source-tests.sh`). `emit.nix` checks `VERSION`. The Containerfile checks `sha256sum -c` and `VERSION`. Homebrew verifies the formula's `sha256`. None of them falls back to a branch. |
| A package build has another clang on PATH | The installed toolchain pin selects LLVM 22. The local Homebrew rehearsal picked `llvm@22` clang with `llvm` 23 installed. `test/llvm-discovery-tests.sh` shows the pin beating a different-major clang and `llvm-config` on PATH. |
| Independent verification is requested | `bash tools/test.sh units` without Chez fails with "requested units/reference verification requires chez on PATH". Every channel's acceptance ran with Chez absent or hidden. |
| A user installs through the tap | homebrew-emit#2 installs the binary, libraries, support files, `LICENSE`, and the Unicode license. `brew test` and the maintainer's `brew install bwbensonjr/emit/emit` pass through the linked command. |
| The LLVM keg is not on PATH | CI Homebrew acceptance runs with PATH limited to Homebrew `bin` and the system directories: 11/11, with `cc` set to `llvm@22/bin/clang-22 [package pin]`. |
| A sandbox builds the package | CI `nix build` of `packages.<system>.default` and `.candidate` on `x86_64-linux` and `aarch64-darwin`. It uses a `path:` source (no Git metadata), has no Chez, and builds from committed bootstrap IR. The Linux sandbox has no network. |
| An installed Nix package runs outside a development shell | `channel-accept.sh` passes 11/11 against the store path outside any shell, offline, on both advertised systems (CI) and from `nix run github:bwbensonjr/emit` on `x86_64-linux`. |
| A developer selects a shell | `devShells.default` has no `chez`, builds, and can `emit build`. `devShells.verify` adds `chez` and passes `tools/test.sh units` 15/15. `bootstrap/` is unchanged afterwards. Verified on `aarch64-linux` and, from `main`, on `x86_64-linux`. |
| A user runs the final image offline | The published `ghcr.io/bwbensonjr/emit:0.1.1` passes 11/11 with `--network none` and no checkout mounted, including a non-baked import and AOT build and run. The image has no Chez, Git, Python, or source tree. |
| A caller supplies a host user identity | The image runs as UID 12345 with `--read-only`, writable `/work` and `/cache`, and an unchanged payload digest. The entrypoint forwards `--version` and a program's `(exit 3)` status. |
| A package candidate is tested | Every channel report records the source digest, platform, `emit --version` (including LLVM), the toolchain selection, `cc` version and libgc version, all 11 checks, and the result. Source and build directories were hidden or absent, and networking was denied. |
| A package tries to write beside installed sources | The payload-unchanged check covers the read-only prefix (`ci-installed-smoke.sh`), the Nix store, and `--read-only` images. A wrapper that writes into the payload is caught (`test/install-layout-tests.sh`). |
| A rehearsal completes | PR rehearsals and dispatch run 40011418618 (`publish=false`) produced reports and no tap PR, flake PR, or image tag. |
| An OCI publication is retried | `test/channel-promote-tests.sh`: a same-digest retry succeeds unchanged, and a different digest for an existing version fails visibly. On the real rerun, the OCI job was not repeated. |
| One channel update fails | Run 39956760742 attempt 1: Homebrew and flake PR creation failed while OCI promoted. `gh run rerun --failed` retried only those jobs, with no retag and no OCI change. Rollback re-points `latest` only (`oci-latest`, tested) or reverts a tap or flake PR. |
| A downstream maintainer packages a release | `docs/PACKAGING.md`'s offline build, staging, and smoke sequence ran as written under `tools/offline-run.sh` from an extracted archive, without Chez or network. Chez-requiring checks have their own section and fail when Chez is missing. |
| A user chooses a channel | The channel sections in `docs/INSTALLATION.md` give each channel's release identity check (`emit --version`), its platform, and its dependency model. They link the current limitations and state that no channel produces standalone static executables. |
