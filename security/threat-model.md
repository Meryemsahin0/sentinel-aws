
# SENTINEL-AWS Threat Model

## Assets

- AWS infrastructure
- Application workloads
- Audit logs
- Encryption keys
- IAM identities

## Threats

| Threat | Security Control |
|---|---|
| Public S3 exposure | S3 Block Public Access |
| Unauthorized network access | Security Groups |
| Data exposure | KMS encryption |
| HTTP communication | TLS enforcement |
| Privilege escalation | IAM least privilege |
| Missing network isolation | Private subnets |
| Infrastructure misconfiguration | Checkov |

## Trust Boundaries

1. Internet to AWS VPC
2. Public subnet to private subnet
3. Application to AWS services
4. IAM identities to protected resources

## Security Strategy

Defense in Depth and Least Privilege.
