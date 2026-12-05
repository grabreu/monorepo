# Rollback: API

> **Status:** draft. Not tested yet: the API has no code or real deploy.

Roll the API back to the previous healthy image on Azure Container Apps.

- **When:** a deploy causes errors or a failed smoke test.
- **Who:** anyone with `Contributor` on the product resource group.
- **Time:** ~5 minutes.

The app runs with `revision_mode = "Single"`, so traffic can't be split between revisions. Rolling back means redeploying the previous image.

## Steps

1. Find the image tag of the last healthy deploy (short commit SHA), from the last green `api` workflow run or from the revision list:

   ```bash
   az containerapp revision list -n ca-monorepo-api-<env>-brs -g rg-monorepo-<env>-brs \
     --query "[].{name:name, created:properties.createdTime, image:properties.template.containers[0].image}" -o table
   ```

2. Redeploy that image:

   ```bash
   az containerapp update -n ca-monorepo-api-<env>-brs -g rg-monorepo-<env>-brs \
     --image ghcr.io/grabreu/monorepo-api:<healthy-sha>
   ```

3. Check health:

   ```bash
   curl -fsS https://<api-domain>/health
   ```

   `<api-domain>` is `api.dev.monorepo.grabreu.com` or `api.monorepo.grabreu.com`.

## Follow-up

- Revert or fix the change on `main` through a pull request.
- Record what happened in the PR or an incident note.
