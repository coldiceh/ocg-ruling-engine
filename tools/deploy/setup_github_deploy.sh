#!/usr/bin/env bash
# One-time setup: let the GitHub Actions workflow of coldiceh/ocg-ruling-engine (main branch only) deploy
# the engine to the Cloud Run service ocgrepro, without storing any key anywhere
# (Workload Identity Federation with a deploy-only service account).
#
# Run it once where gcloud is logged in as the project owner (Google Cloud Shell works):
#   bash tools/deploy/setup_github_deploy.sh           # only prints what it would do
#   bash tools/deploy/setup_github_deploy.sh --apply   # does it (safe to run again)
#
# What --apply creates or grants in project gen-lang-client-0209272999:
#   - APIs iamcredentials and sts (needed for the keyless login)
#   - workload identity pool "github", OIDC provider "ocg-ruling-engine": accepts only tokens of the
#     repository coldiceh/ocg-ruling-engine on refs/heads/main
#   - service account engine-deployer, allowed to:
#       roles/run.developer               deploy revisions and move traffic (Cloud Run only)
#       roles/iam.serviceAccountUser      on the service's runtime account (a new revision runs as it)
#       roles/artifactregistry.writer     on the Artifact Registry repository ocgrepro (push the image)
#       roles/secretmanager.secretAccessor on the ENGINE_SHARED_SECRET secret (the post-deploy checks)
#   - roles/iam.workloadIdentityUser on engine-deployer for that repository's tokens
# It changes nothing on the running service. Afterwards set the repository variable DEPLOY_ENABLED=true
# (the script does it when the gh CLI is logged in) and run the ci workflow on main once.
set -euo pipefail

PROJECT=gen-lang-client-0209272999
EXPECTED_NUMBER=69754994145      # .github/workflows/ci.yml names the provider by this number
REGION=us-east4
SERVICE=ocgrepro
AR_REPO=ocgrepro
REPO=coldiceh/ocg-ruling-engine
POOL=github
PROVIDER=ocg-ruling-engine
SA_NAME=engine-deployer
SA="$SA_NAME@$PROJECT.iam.gserviceaccount.com"

APPLY=""
[ "${1:-}" = "--apply" ] && APPLY=1
gc() { gcloud --project="$PROJECT" --quiet "$@"; }
step() {   # print, then run only with --apply
  echo "+ gcloud $*"
  if [ -n "$APPLY" ]; then gc "$@"; fi
}

command -v jq >/dev/null || { echo "jq is needed"; exit 1; }
NUMBER="$(gcloud projects describe "$PROJECT" --format='value(projectNumber)')"
if [ "$NUMBER" != "$EXPECTED_NUMBER" ]; then
  echo "project number is $NUMBER, the workflow expects $EXPECTED_NUMBER: update .github/workflows/ci.yml first"
  exit 1
fi
svc="$(gc run services describe "$SERVICE" --region="$REGION" --format=json)"
RUNTIME_SA="$(jq -r '.spec.template.spec.serviceAccountName // empty' <<<"$svc")"
[ -n "$RUNTIME_SA" ] || RUNTIME_SA="$NUMBER-compute@developer.gserviceaccount.com"
SECRET="$(jq -r '.spec.template.spec.containers[0].env[]? | select(.name=="ENGINE_SHARED_SECRET") | .valueFrom.secretKeyRef.name // empty' <<<"$svc")"
[ -n "$SECRET" ] || { echo "the service does not read ENGINE_SHARED_SECRET from Secret Manager; stopping"; exit 1; }
echo "project $PROJECT ($NUMBER); service $SERVICE runs as $RUNTIME_SA; shared secret $SECRET"
[ -n "$APPLY" ] || echo "(dry run: nothing below is executed; add --apply)"

step services enable iamcredentials.googleapis.com sts.googleapis.com

if gc iam workload-identity-pools describe "$POOL" --location=global >/dev/null 2>&1; then
  echo "= pool $POOL exists"
else
  step iam workload-identity-pools create "$POOL" --location=global --display-name="GitHub Actions"
fi
if gc iam workload-identity-pools providers describe "$PROVIDER" --location=global --workload-identity-pool="$POOL" >/dev/null 2>&1; then
  echo "= provider $PROVIDER exists"
else
  step iam workload-identity-pools providers create-oidc "$PROVIDER" --location=global \
    --workload-identity-pool="$POOL" --display-name="ocg-ruling-engine main" \
    --issuer-uri="https://token.actions.githubusercontent.com" \
    --attribute-mapping="google.subject=assertion.sub,attribute.repository=assertion.repository,attribute.ref=assertion.ref" \
    --attribute-condition="assertion.repository == '$REPO' && assertion.ref == 'refs/heads/main'"
fi

if gc iam service-accounts describe "$SA" >/dev/null 2>&1; then
  echo "= service account $SA exists"
else
  step iam service-accounts create "$SA_NAME" --display-name="ocg-ruling-engine deploys (GitHub Actions, main)"
fi
step projects add-iam-policy-binding "$PROJECT" --member="serviceAccount:$SA" --role=roles/run.developer --condition=None
step iam service-accounts add-iam-policy-binding "$RUNTIME_SA" --member="serviceAccount:$SA" --role=roles/iam.serviceAccountUser
step artifacts repositories add-iam-policy-binding "$AR_REPO" --location="$REGION" --member="serviceAccount:$SA" --role=roles/artifactregistry.writer
step secrets add-iam-policy-binding "$SECRET" --member="serviceAccount:$SA" --role=roles/secretmanager.secretAccessor
step iam service-accounts add-iam-policy-binding "$SA" --role=roles/iam.workloadIdentityUser \
  --member="principalSet://iam.googleapis.com/projects/$NUMBER/locations/global/workloadIdentityPools/$POOL/attribute.repository/$REPO"

[ -n "$APPLY" ] || exit 0
if command -v gh >/dev/null && gh auth status >/dev/null 2>&1; then
  gh variable set DEPLOY_ENABLED --body true --repo "$REPO"
  echo "DEPLOY_ENABLED=true set on $REPO"
else
  echo "Now set the variable by hand: https://github.com/$REPO/settings/variables/actions -> New repository variable DEPLOY_ENABLED = true"
fi
echo "Then run the first deployment: https://github.com/$REPO/actions/workflows/ci.yml -> Run workflow (main)"
