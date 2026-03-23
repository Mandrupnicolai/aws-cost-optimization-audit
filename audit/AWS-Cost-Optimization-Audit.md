# AWS Cost Optimization Audit

**Date:** [YYYY-MM-DD]  
**Auditor:** [Name]  
**Stakeholders:** [Names/teams]  
**Accounts / OUs:** [List]  
**Regions:** [List]  
**Time window:** [Last 30/90 days; specify dates]  
**Currency:** [USD/EUR/etc.]  

## 1) Executive summary

**Current monthly run-rate:** [Amount]  
**Primary cost drivers (top 5 services):** [Service + %]  
**Estimated savings potential (range):** [Low–High, % and currency]  
**Top 5 recommendations:**  
1. [Recommendation]
2. [Recommendation]
3. [Recommendation]
4. [Recommendation]
5. [Recommendation]

## 2) Scope & assumptions

- Included: [Accounts/regions/environments/services]
- Excluded: [Anything excluded]
- Constraints: [Change windows, compliance constraints, SLOs]
- Evidence sources: [Cost Explorer, CUR, CloudWatch, AWS Config, Trusted Advisor, Compute Optimizer, etc.]

## 3) Cost baseline (what we pay for)

### 3.1 Spend summary

| Metric | Value |
|---|---:|
| Total spend (30d) | [ ] |
| Total spend (90d) | [ ] |
| MoM change | [ ] |
| Forecast (next 30d) | [ ] |

### 3.2 Top services by spend (last 30d)

| Rank | Service | Cost | % | Notes |
|---:|---|---:|---:|---|
| 1 | [ ] | [ ] | [ ] | [ ] |
| 2 | [ ] | [ ] | [ ] | [ ] |
| 3 | [ ] | [ ] | [ ] | [ ] |
| 4 | [ ] | [ ] | [ ] | [ ] |
| 5 | [ ] | [ ] | [ ] | [ ] |

### 3.3 Spend by account / OU (if Organizations)

| Account/OU | Cost (30d) | % | Owner |
|---|---:|---:|---|
| [ ] | [ ] | [ ] | [ ] |

### 3.4 Cost anomalies

| Date | Service | Delta | Root cause | Fix |
|---|---|---:|---|---|
| [ ] | [ ] | [ ] | [ ] | [ ] |

## 4) Governance & FinOps foundations

### 4.1 Tagging & cost allocation

- Current tag coverage: [ ]%
- Required cost allocation tags: [List]
- Enforcement: [AWS Organizations Tag Policies / SCPs / IaC checks / none]

**Findings**
- [Finding]

**Recommendations**
- [Recommendation with owner + date]

### 4.2 Budgets, alerts, and anomaly detection

- AWS Budgets configured: [Yes/No]
- Alerts routed to: [Slack/Email/PagerDuty/etc.]
- Anomaly Detection configured: [Yes/No]

**Recommendations**
- [ ]

## 5) Commitments (Savings Plans / Reserved Instances)

### 5.1 Coverage & utilization

| Commitment type | Coverage | Utilization | Notes |
|---|---:|---:|---|
| Compute Savings Plans | [ ] | [ ] | [ ] |
| EC2 Instance Savings Plans | [ ] | [ ] | [ ] |
| Reserved Instances | [ ] | [ ] | [ ] |

**Recommendations**
- [Rightsize commitments; purchase plan; fix sharing; retire RIs]

## 6) Compute optimization

### 6.1 EC2

**What to check**
- Idle instances (low CPU + network)
- Oversized instances (CPU low but memory unknown unless using CW Agent)
- Old-generation instance families
- Spot suitability
- Graviton suitability (arm64)
- Auto Scaling and schedule-based scaling

**Evidence to capture**
- `DescribeInstances` exports
- CloudWatch CPU/network metrics (p50/p95)
- Instance uptime patterns

**Findings & recommendations**

| Instance/ASG | Issue | Impact | Recommendation | Est. savings | Risk |
|---|---|---|---|---:|---|
| [ ] | [ ] | [ ] | [ ] | [ ] | [ ] |

### 6.2 Containers (ECS/EKS)

**What to check**
- Cluster/node overprovisioning
- HPA/VPA usage
- Requests/limits alignment (avoid large over-requests)
- Spot nodes / Karpenter (EKS)
- Fargate vs. EC2 cost tradeoffs

**Recommendations**
- [ ]

### 6.3 Serverless (Lambda)

**What to check**
- Memory size tuning (duration vs memory)
- Provisioned concurrency usage
- Excessive log volume

**Recommendations**
- [ ]

## 7) Storage optimization

### 7.1 EBS

| Volume | Issue | Recommendation | Est. savings |
|---|---|---|---:|
| [ ] | [ ] | [ ] | [ ] |

Checks:
- Unattached volumes
- Overprovisioned gp3 IOPS/throughput
- Snapshot sprawl and retention

### 7.2 S3

Checks:
- Lifecycle policies (IA/Glacier)
- Intelligent-Tiering candidates
- Expired/old data deletion
- Incomplete multipart uploads

**Recommendations**
- [ ]

### 7.3 EFS / FSx

Checks:
- Infrequent Access policies and lifecycle
- Throughput mode/limits

## 8) Databases & data services

### 8.1 RDS/Aurora

Checks:
- Idle/underutilized instances
- Storage and IOPS tuning
- Multi-AZ where not needed
- Old snapshots, test DBs

### 8.2 DynamoDB

Checks:
- On-demand vs provisioned with auto scaling
- Reserved capacity
- Hot partitions causing over-provision

### 8.3 Redshift / Athena / Glue

Checks:
- Redshift pause/resume and right node types
- Athena data scan reduction (partitioning, compression, Parquet)
- Glue job runtimes and DPUs

## 9) Networking & data transfer

### 9.1 NAT Gateway

- Count: [ ]
- Cost (30d): [ ]
- Bytes processed hotspots: [ ]

Recommendations:
- Add VPC endpoints (S3/DynamoDB + Interface endpoints)
- Consider NAT instances for low-throughput use cases
- Reduce cross-AZ traffic patterns

### 9.2 Data transfer

| Path | Suspected driver | Recommendation | Est. savings |
|---|---|---|---:|
| [ ] | [ ] | [ ] | [ ] |

## 10) Observability cost

### 10.1 CloudWatch logs

- Default retention: [ ]
- Largest log groups: [ ]
- Ingestion/spend hotspots: [ ]

Recommendations:
- Set retention policies
- Filter noisy logs
- Export/archive when needed

### 10.2 Metrics & tracing

Recommendations:
- Reduce high-cardinality custom metrics
- Adjust sampling/retention

## 11) Cleanup opportunities (safe quick wins)

| Resource | Finding | Action | Owner | Date |
|---|---|---|---|---|
| Unused EIPs | [ ] | Release | [ ] | [ ] |
| Unused ALBs/NLBs | [ ] | Delete | [ ] | [ ] |
| Old AMIs | [ ] | Deregister | [ ] | [ ] |
| Stale snapshots | [ ] | Delete | [ ] | [ ] |

## 12) Recommendation backlog (prioritized)

Use this table to drive execution.

| Priority | Recommendation | Owner | Effort | Risk | ETA | Est. savings (monthly) |
|---:|---|---|---|---|---|---:|
| 1 | [ ] | [ ] | [S/M/L] | [Low/Med/High] | [ ] | [ ] |

## 13) Evidence register

Store exported data in `output/` and reference it here.

| Evidence item | Source | File path | Notes |
|---|---|---|---|
| [ ] | [Cost Explorer / CLI / CW] | `output/[file]` | [ ] |

## Appendix A) Suggested evidence queries

If you have the AWS CLI configured, see `scripts/collect-inventory.ps1`.

