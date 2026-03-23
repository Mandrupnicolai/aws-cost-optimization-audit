# Cost Optimization Checklist

Use this during the audit; mark items as you validate them and capture evidence paths in `output/`.

## Baseline & governance

- [ ] Confirm audit scope (accounts, regions, environments) and time window (last 30/90 days).
- [ ] Confirm tagging strategy exists and is enforced (Cost Allocation Tags / CUR / AWS Organizations tag policies).
- [ ] Verify Budgets + alerts exist (cost, usage, RI/SP utilization) and are routed to owners.
- [ ] Confirm chargeback/showback mapping (team/app/service).
- [ ] Confirm unused accounts/projects are closed and credentials rotated.

## Cost visibility

- [ ] Top services by spend (last 30/90 days) identified.
- [ ] Top linked accounts / OUs by spend identified (if using Organizations).
- [ ] Cost anomalies reviewed and explained.
- [ ] Forecast vs. budget delta reviewed.

## Commitments (Savings Plans / Reserved Instances)

- [ ] Coverage and utilization measured for compute.
- [ ] Underutilized commitments identified and remediation planned.
- [ ] Commitment strategy aligned to steady-state load and procurement policy.
- [ ] Consolidated billing / sharing configured appropriately.

## Compute

- [ ] EC2 rightsizing candidates identified (CPU/memory/IO).
- [ ] Idle instances found (low CPU + low network + low disk).
- [ ] Stopped instances and attached EBS volumes reviewed.
- [ ] Auto Scaling configured where appropriate; schedule-based scaling considered.
- [ ] Spot usage evaluated for fault-tolerant workloads.
- [ ] Graviton/AMD vs Intel price/perf evaluated for steady compute.

## Storage

- [ ] EBS volumes: unattached/oversized/low IOPS flagged.
- [ ] EBS snapshots: old/unreferenced snapshots flagged.
- [ ] S3: lifecycle policies, storage class transitions, and deletion policies reviewed.
- [ ] S3: incomplete multipart uploads cleaned.
- [ ] EFS: throughput mode and lifecycle/IA policies reviewed.

## Databases & analytics

- [ ] RDS: rightsizing, storage autoscaling, Multi-AZ necessity reviewed.
- [ ] RDS: idle DBs and old snapshots reviewed.
- [ ] Aurora: Serverless v2 vs provisioned evaluated; scaling policies reviewed.
- [ ] DynamoDB: on-demand vs provisioned vs reserved capacity; auto scaling reviewed.
- [ ] Redshift: pause/resume, concurrency scaling, node types reviewed.

## Networking

- [ ] NAT Gateway costs reviewed (bytes processed + hourly) and alternatives assessed.
- [ ] Data transfer hotspots identified (AZ/region/egress).
- [ ] VPC endpoints evaluated to reduce NAT/egress where appropriate.
- [ ] CloudFront use evaluated for static content / egress reduction.

## Observability

- [ ] CloudWatch log retention policies set; unused log groups cleaned.
- [ ] High-cardinality metrics / custom metric spend reviewed.
- [ ] Tracing/telemetry sampling and retention reviewed.

## Security & misc.

- [ ] KMS key count/usage reviewed (especially per-object encryption patterns).
- [ ] Unused load balancers / EIPs / AMIs cleaned up.
- [ ] Support plan cost reviewed vs. business needs.

## Deliverables

- [ ] Report completed: `audit/AWS-Cost-Optimization-Audit.md`
- [ ] Action plan created with owners + dates
- [ ] Quick wins executed (safe changes) and documented

