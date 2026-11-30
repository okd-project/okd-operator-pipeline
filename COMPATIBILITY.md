# Operator compatibility

Which operator versions each [okderators catalog](https://github.com/okd-project/okderators-catalog-index) ships, and whether they work on the OKD release the catalog is for.

Each `okderators-catalog-index` branch is built for one OKD release:

| catalog branch | catalog image | OKD | Kubernetes | built by pipeline branch |
|---|---|---|---|---|
| `release-5.0` | `quay.io/okderators/catalog-index:5.0` | 5.0 | 1.36 | `main` |
| `release-4.22` | `quay.io/okderators/catalog-index:4.22` | 4.22 | 1.35 | `release-4.22` |
| `release-4.21` | `quay.io/okderators/catalog-index:4.21` | 4.21 | 1.34 | `release-4.21` |
| `release-4.20` | `quay.io/okderators/catalog-index:4.20` | 4.20 | 1.33 | `release-4.20` |

Only the latest release and candidate catalogs are kept up to date ([#31](https://github.com/okd-project/okd-operator-pipeline/issues/31)). Older catalogs are not updated; update the cluster instead.

## What each catalog ships

The version at the head of each package's default channel.

- ❌ The bundle's `olm.maxOpenShiftVersion` is lower than the catalog's OKD release. OLM reports it as incompatible, and the cluster cannot be upgraded while it is installed.
- ⚠️ The package is versioned like OKD releases (its head on some branch is that branch's release, e.g. `4.20.0-…` on `release-4.20`), and this head was built for an older release than the catalog's. OLM still installs it.

OKD 5.0 counts as 4.23 in both comparisons.

Do not edit this table by hand. Run `scripts/compatibility-matrix.sh` to regenerate it.

<!-- BEGIN GENERATED: scripts/compatibility-matrix.sh -->

Generated from okderators-catalog-index `release-4.20` c7a1427, `release-4.21` 53393ab, `release-4.22` 23c59dd, `release-5.0` 72eb5d9.

| package | `release-4.20` (OKD 4.20, K8s 1.33) | `release-4.21` (OKD 4.21, K8s 1.34) | `release-4.22` (OKD 4.22, K8s 1.35) | `release-5.0` (OKD 5.0, K8s 1.36) |
|---|---|---|---|---|
| cephcsi-operator | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| cert-manager-operator | 1.18.0-2025-12-25-214537 | 1.20.0-2026-10-22-132146 | 1.20.0-2026-10-22-132146 | 1.20.0-2026-10-22-132146 |
| cluster-kube-descheduler-operator | 5.4.0-2026-07-13-120312 | 5.3.0-2026-10-12-113655 | 5.3.0-2026-10-12-113655 | 5.3.0-2026-10-12-113655 ❌ max OKD 4.22 |
| cluster-logging | 6.5.0-2026-06-04-101319 | 6.3.0-2025-08-08-133408 ❌ max OKD 4.20 | 6.3.0-2025-08-08-133408 ❌ max OKD 4.20 | 6.3.0-2025-08-08-133408 ❌ max OKD 4.20 |
| cluster-observability-operator | 1.2.0-2025-08-05-110415 | 1.2.0-2025-08-05-110415 | 1.2.0-2025-08-05-110415 | 1.2.0-2025-08-05-110415 |
| csi-addons | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| external-secrets-operator | 1.0.0-2025-10-05-155251 | 1.0.0-2025-10-05-155251 | 1.0.0-2025-10-05-155251 | 1.0.0-2025-10-05-155251 |
| gitops-operator | 1.22.0-2026-11-08-225708 | 1.22.0-2026-11-07-050413 | 1.22.0-2026-11-06-221018 | 1.22.0-2026-11-06-212043 |
| ingress-node-firewall | 4.20.0-2026-02-06-171051 | 4.21.0-2026-05-19-130000 | 4.22.0-2025-12-14-152353 | 4.22.0-2025-12-14-152353 ⚠️ built for OKD 4.22 |
| kubernetes-nmstate-operator | 4.20.0-2025-12-27-212436 | 4.21.0-2026-05-05-165851 | 4.22.0-2025-12-14-152353 | 4.22.0-2025-12-14-152353 ⚠️ built for OKD 4.22 |
| local-storage-operator | 4.20.0-2026-02-06-141621 | 4.21.0-2026-06-19-101555 | 4.22.0-2025-12-14-152353 | 4.22.0-2025-12-14-152353 ⚠️ built for OKD 4.22 |
| loki-operator | 6.5.0-2026-06-04-101319 | 6.3.0-2025-08-08-133408 ❌ max OKD 4.20 | 6.3.0-2025-08-08-133408 ❌ max OKD 4.20 | 6.3.0-2025-08-08-133408 ❌ max OKD 4.20 |
| lvms-operator | 4.20.0-2025-11-01-182956 | 4.21.0-2026-05-12-144011 | 4.22.0-2025-12-14-152353 | 4.22.0-2025-12-14-152353 ⚠️ built for OKD 4.22 |
| metallb-operator | 4.20.0-2026-02-06-134723 | 4.21.0-2026-05-12-152918 | 4.22.0-2025-12-14-152353 | 4.22.0-2025-12-14-152353 ⚠️ built for OKD 4.22 |
| netobserv-operator | 1.10.0-2025-12-27-124453 | 1.10.0-2025-12-27-124453 | 1.10.0-2025-12-27-124453 | 1.10.0-2025-12-27-124453 |
| nfd | 4.20.0-2026-02-06-112514 | 4.21.0-2026-04-21-163640 | 4.22.0-2025-12-14-152353 | 4.22.0-2025-12-14-152353 ⚠️ built for OKD 4.22 |
| noobaa-operator | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| oadp-operator | 1.5.0-2026-01-05-165341 | 1.5.0-2026-01-05-165341 | 1.5.0-2026-01-05-165341 | 1.5.0-2026-01-05-165341 |
| observability-operator | 0.3.0-2024-09-02-163052 | 0.3.0-2024-09-02-163052 | 0.3.0-2024-09-02-163052 | 0.3.0-2024-09-02-163052 |
| ocs-client-operator | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| ocs-operator | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| odf-dependencies | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ❌ max OKD 4.22 |
| odf-external-snapshotter-operator | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| odf-operator | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ❌ max OKD 4.22 |
| odf-prometheus-operator | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| okd-pipelines-operator | 1.7.0-2025-02-11-151011 | 1.7.0-2025-02-11-151011 | 1.7.0-2025-02-11-151011 | 1.7.0-2025-02-11-151011 |
| okd-secondary-scheduler-operator | – | 1.5.0-2026-10-09-115141 | 1.5.0-2026-10-09-115141 | 1.5.0-2026-10-09-115141 ❌ max OKD 4.22 |
| pf-status-relay-operator | 4.20.0-2025-12-14-152353 | 4.21.0-2025-12-14-152353 | 4.22.0-2025-12-14-152353 | 4.22.0-2025-12-14-152353 ⚠️ built for OKD 4.22 |
| ptp-operator | – | 4.21.0-2026-06-15-11304 | 4.21.0-2026-06-15-11304 ⚠️ built for OKD 4.21 | 4.21.0-2026-06-15-11304 ⚠️ built for OKD 4.21 |
| recipe | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| rook-ceph-operator | 4.20.0-2026-02-09-114846 | 4.21.0-2026-09-24-105909 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 | 4.21.0-2026-09-24-105909 ⚠️ built for OKD 4.21 |
| servicemeshoperator | 2.6.1-0 | 2.6.1-0 | 2.6.1-0 | 2.6.1-0 |
| servicemeshoperator3 | 3.0.0-2025-07-08-135051 | 3.0.0-2025-07-08-135051 | 3.0.0-2025-07-08-135051 | 3.0.0-2025-07-08-135051 |
| sriov-network-operator | 4.20.0-2025-11-24-162458 | 4.21.0-2026-04-07-143140 | 4.22.0-2026-06-23-123716 | 4.22.0-2026-06-23-123716 ⚠️ built for OKD 4.22 |
| web-terminal | 1.15.0-2025-12-28-144735 | 1.15.0-2025-12-28-144735 | 1.15.0-2025-12-28-144735 | 1.15.0-2025-12-28-144735 |

<!-- END GENERATED -->

## Kubernetes support ranges

For projects that publish one. Maintained by hand.

| operator | version | Kubernetes | source |
|---|---|---|---|
| cert-manager | 1.18 | 1.29–1.33 | [cert-manager supported releases](https://cert-manager.io/docs/releases/) |
| cert-manager | 1.20 | 1.32–1.35 | [cert-manager supported releases](https://cert-manager.io/docs/releases/) |
| cert-manager | 1.21 | 1.33–1.36 | [cert-manager supported releases](https://cert-manager.io/docs/releases/) |

## Known problems

Problems the generated table does not show. Maintained by hand; remove an entry when the fixed bundle is in the catalog.

| package | catalogs | problem | fix |
|---|---|---|---|
| cert-manager-operator | `release-5.0` | 1.20 does not support Kubernetes 1.36. | 1.21 in [okderators-catalog-index#73](https://github.com/okd-project/okderators-catalog-index/pull/73) |
| kubernetes-nmstate-operator | all | The bundle ships an ImageStream, which OLM rejects, so the operator does not install ([okderators-catalog-index#47](https://github.com/okd-project/okderators-catalog-index/issues/47)). `release-5.0` serves the 4.22 bundle. | [#43](https://github.com/okd-project/okd-operator-pipeline/pull/43)–[#46](https://github.com/okd-project/okd-operator-pipeline/pull/46); catalog PRs [okderators-catalog-index#74](https://github.com/okd-project/okderators-catalog-index/pull/74)–[#77](https://github.com/okd-project/okderators-catalog-index/pull/77) |
| cluster-logging, loki-operator | `release-4.21`, `release-4.22`, `release-5.0` | 6.3 is capped at OpenShift 4.20 ([okderators-catalog-index#44](https://github.com/okd-project/okderators-catalog-index/issues/44)). | 6.6 from [#35](https://github.com/okd-project/okd-operator-pipeline/pull/35)–[#38](https://github.com/okd-project/okd-operator-pipeline/pull/38), waiting on [#57](https://github.com/okd-project/okd-operator-pipeline/issues/57) |
