# 72_Secure_Config_and_Secrets

> **Status:** Active
> **Owner:** Security Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Secure configuration baselines and secrets management practices to prevent exposure of sensitive data.

## Secrets Classification

| Type | Examples | Storage | Rotation | Access |
|------|----------|---------|----------|--------|
| **Critical** | Database passwords, API keys | Key Vault | 30 days | Managed Identity only |
| **High** | Service account tokens | Key Vault | 90 days | Service principals |
| **Medium** | Webhook secrets | Key Vault | 180 days | Application settings |
| **Low** | Feature flags | App Config | As needed | Read-only |

## Azure Key Vault Configuration

### Vault Structure

| Vault | Purpose | Access Policy | Network |
|-------|---------|---------------|---------|
| sigma-prod-kv | Production secrets | RBAC only | Private endpoint |
| sigma-staging-kv | Staging secrets | RBAC only | Private endpoint |
| sigma-dev-kv | Development secrets | RBAC | Service endpoint |

### Secret Naming Convention

Pattern: `{environment}-{service}-{type}-{name}`

Examples:
- `prod-api-db-password`
- `prod-stripe-api-key`
- `staging-slack-webhook-secret`

### Access Policies

| Principal | Permissions | Secrets |
|-----------|------------|---------|
| App Service MI | Get, List | Application secrets |
| Function App MI | Get, List | Integration secrets |
| DevOps SP | Get, List, Set | Deployment secrets |
| Developers | List only | Development only |

## Application Configuration

### Secure Settings

```json
{
  "ConnectionStrings": {
    "Database": "@Microsoft.KeyVault(VaultName=sigma-prod-kv;SecretName=prod-api-db-connection)"
  },
  "Authentication": {
    "JwtSecret": "@Microsoft.KeyVault(VaultName=sigma-prod-kv;SecretName=prod-api-jwt-secret)"
  },
  "Integrations": {
    "OpenAI": {
      "ApiKey": "@Microsoft.KeyVault(VaultName=sigma-prod-kv;SecretName=prod-openai-api-key)"
    }
  }
}
```

### Environment Variables

| Variable | Source | Sensitive | Rotation |
|----------|--------|-----------|----------|
| DATABASE_URL | Key Vault | Yes | Monthly |
| REDIS_CONNECTION | Key Vault | Yes | Quarterly |
| APP_INSIGHTS_KEY | Key Vault | Yes | Annual |
| ASPNETCORE_ENVIRONMENT | Config | No | Never |

## Secure Coding Practices

### DO's

✅ **Always use Key Vault references**
```csharp
// Good
var secret = Configuration["Database:Password"]; // Resolved from Key Vault
```

✅ **Use managed identities**
```csharp
// Good
var credential = new DefaultAzureCredential();
var client = new SecretClient(vaultUri, credential);
```

✅ **Validate certificates**
```csharp
// Good
ServicePointManager.ServerCertificateValidationCallback = ValidateCertificate;
```

✅ **Sanitize logs**
```csharp
// Good
logger.LogInformation("User {UserId} logged in", user.Id); // Not email
```

### DON'Ts

❌ **Never hardcode secrets**
```csharp
// Bad
var apiKey = "sk-abc123def456"; // NEVER DO THIS
```

❌ **Never log secrets**
```csharp
// Bad
logger.LogDebug($"Connection string: {connectionString}"); // NEVER
```

❌ **Never commit secrets**
```yaml
// Bad - .env file
DATABASE_PASSWORD=MyP@ssw0rd123 # NEVER COMMIT
```

❌ **Never expose in errors**
```csharp
// Bad
throw new Exception($"Failed to connect: {connectionString}");
```

## Secret Rotation Procedures

### Automated Rotation

| Secret Type | Tool | Schedule | Process |
|-------------|------|----------|---------|
| Database passwords | Azure automation | Monthly | Key Vault rotation policy |
| API keys | Custom function | Quarterly | Regenerate and update |
| Certificates | Key Vault | Before expiry | Auto-renewal |

### Manual Rotation Process

1. **Generate new secret**
   - Use cryptographically secure generator
   - Meet complexity requirements

2. **Update Key Vault**
   ```powershell
   az keyvault secret set --vault-name sigma-prod-kv --name prod-api-db-password --value $newPassword
   ```

3. **Update service**
   - Restart app service to pick up new secret
   - Verify connectivity

4. **Revoke old secret**
   - Wait for propagation
   - Disable old credential

5. **Audit trail**
   - Document rotation in audit log
   - Update rotation schedule

## Configuration Baselines

### Web Application

| Setting | Required Value | Validation |
|---------|---------------|------------|
| HTTPS Only | Enabled | Enforced |
| TLS Version | 1.2+ | Minimum |
| HTTP/2 | Enabled | Performance |
| Client Certificates | Optional | For admin endpoints |
| Custom domains | SSL binding | Required |

### Database

| Setting | Required Value | Validation |
|---------|---------------|------------|
| SSL Mode | Required | Enforced |
| Encryption at rest | Enabled | Default |
| Connection encryption | TLS 1.2 | Minimum |
| Public access | Disabled | Network isolation |

### Storage

| Setting | Required Value | Validation |
|---------|---------------|------------|
| Encryption | AES-256 | Default |
| HTTPS only | Enabled | Enforced |
| Public access | Disabled | Private endpoints |
| SAS tokens | Time-limited | Max 24 hours |

## Security Headers

### Required Headers

```json
{
  "X-Content-Type-Options": "nosniff",
  "X-Frame-Options": "DENY",
  "X-XSS-Protection": "1; mode=block",
  "Strict-Transport-Security": "max-age=31536000; includeSubDomains",
  "Content-Security-Policy": "default-src 'self'",
  "Referrer-Policy": "strict-origin-when-cross-origin"
}
```

## Monitoring & Alerts

### Key Vault Monitoring

| Alert | Condition | Action |
|-------|-----------|--------|
| Failed access | > 5 in 5 min | Investigate |
| Secret near expiry | < 7 days | Rotate |
| Unauthorized access | Any | Security incident |
| Configuration change | Any | Audit |

### Configuration Drift

| Check | Frequency | Tool | Action on Drift |
|-------|-----------|------|-----------------|
| TLS settings | Daily | Azure Policy | Auto-remediate |
| Network rules | Hourly | Azure Monitor | Alert |
| Access policies | Real-time | Activity log | Investigate |

## Compliance Requirements

| Requirement | Implementation | Evidence |
|-------------|---------------|----------|
| Encryption at rest | Azure default | Compliance report |
| Encryption in transit | TLS 1.2+ enforced | SSL Labs scan |
| Secret rotation | Automated/scheduled | Audit logs |
| Access logging | Activity logs | Log Analytics |
| Separation of duties | RBAC + Key Vault | Access reviews |

## Emergency Procedures

### Secret Compromise

1. **Immediate**
   - Rotate affected secret
   - Revoke compromised credential
   - Check audit logs for usage

2. **Investigation**
   - Determine exposure window
   - Identify affected systems
   - Review access patterns

3. **Remediation**
   - Update all dependent services
   - Force re-authentication if needed
   - Document incident

### Key Vault Unavailable

1. **Failover**
   - Switch to DR region vault
   - Use cached credentials (short-term)

2. **Recovery**
   - Investigate root cause
   - Restore service
   - Sync secrets if needed

## Cross-References

- [Security Threat Model](70_Security_Threat_Model) — Threat analysis
- [Security Controls](71_Security_Controls_and_Standards) — Control framework
- [Key Vault](43_Architecture_Deployment#azure-resources) — Infrastructure
- [Incident Response](86_Oncall_Escalation) — Security incidents


---
← **Back:** [Security & Privacy Controls](71_Security_Controls_and_Standards)
↑ **Up:** [Home](Home)
→ **Next:** [73_Error_Catalogue](73_Error_Catalogue)
