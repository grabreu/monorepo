# Rollback: API

Roll the API back to the previous healthy revision on Azure Container Apps.

- **When:** a deploy causes errors or a failed smoke test.
- **Who:** anyone with `Contributor` on the product resource group.
- **Time:** ~5 minutes.

## Steps

1. List revisions and find the last healthy one:

   ```bash
   az containerapp revision list -n ca-monorepo-api-<env>-brs -g rg-monorepo-<env>-brs -o table
   ```

2. Send all traffic to that revision:

   ```bash
   az containerapp ingress traffic set -n ca-monorepo-api-<env>-brs -g rg-monorepo-<env>-brs \
     --revision-weight <healthy-revision>=100
   ```

3. Check health:

   ```bash
   curl -fsS https://<api-fqdn>/health
   ```

4. Deactivate the bad revision (optional):

   ```bash
   az containerapp revision deactivate -n ca-monorepo-api-<env>-brs -g rg-monorepo-<env>-brs --revision <bad-revision>
   ```

## Follow-up

- Revert or fix the change on `main` through a pull request.
- Record what happened in the PR or an incident note.
