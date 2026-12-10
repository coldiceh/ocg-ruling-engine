#!/usr/bin/env bash
# Put one engine image on Cloud Run, the same way every deployment so far was done by hand:
#   1. note the revision that serves 100% of the traffic now (the rollback point)
#   2. deploy the image as a new revision with no traffic, tagged test-<short commit>;
#      only the image changes (resources, environment, secrets and runtime account stay as they are)
#   3. check the tag URL: /health (ok, profile, source digest, build commit, request schemas),
#      a request without the shared secret gets 401, a request with it finds 灰流丽 (14558127),
#      and every frozen replay in tests/frozen passes (python3 -m tests.check_remote)
#   4. move 100% of the traffic to the new revision and check /health on the service URL
# A failure before step 4 leaves the traffic where it was. A failure after it moves the traffic back.
#
# Environment:
#   PROJECT REGION SERVICE      the Cloud Run service
#   IMAGE                       the pushed image to deploy
#   COMMIT                      the repository commit the image was built from
#   EXPECT_PROFILE EXPECT_SOURCE   profile and source_sha256 from the image's build/out/manifest.json
# Needs gcloud (logged in with run.developer on the service, actAs on its runtime account and
# secretAccessor on its ENGINE_SHARED_SECRET secret), curl, jq and python3. Makes no model calls.
set -euo pipefail
: "${PROJECT:?}" "${REGION:?}" "${SERVICE:?}" "${IMAGE:?}" "${COMMIT:?}" "${EXPECT_PROFILE:?}" "${EXPECT_SOURCE:?}"

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$HERE/../.." && pwd)"
TAG="test-${COMMIT:0:7}"
SUMMARY="${GITHUB_STEP_SUMMARY:-/dev/null}"
EXPECT_ACTIONS="$(sha256sum "$ROOT/schema/actions.schema.json" | cut -c1-12)"
EXPECT_SCENARIO="$(sha256sum "$ROOT/schema/scenario.schema.json" | cut -c1-12)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

gc() { gcloud --project="$PROJECT" --quiet "$@"; }
note() { echo "$*"; echo "$*" >> "$SUMMARY"; }
fail() { note "**失败**：$*"; exit 1; }

describe() { gc run services describe "$SERVICE" --region="$REGION" --format=json; }

svc="$(describe)"
OLD="$(jq -r '[.status.traffic[]? | select((.percent // 0) == 100) | .revisionName][0] // empty' <<<"$svc")"
[ -n "$OLD" ] || fail "找不到现在承接 100% 流量的 revision，不部署"
SECRET_NAME="$(jq -r '.spec.template.spec.containers[0].env[]? | select(.name=="ENGINE_SHARED_SECRET") | .valueFrom.secretKeyRef.name // empty' <<<"$svc")"
SECRET_VERSION="$(jq -r '.spec.template.spec.containers[0].env[]? | select(.name=="ENGINE_SHARED_SECRET") | .valueFrom.secretKeyRef.key // "latest"' <<<"$svc")"
[ -n "$SECRET_NAME" ] || fail "服务的 ENGINE_SHARED_SECRET 不是从 Secret Manager 读的，不部署"

# The secret stays in this process's memory and in files only this user can read: never in a
# command line, never in the log.
SECRET="$(gc secrets versions access "$SECRET_VERSION" --secret="$SECRET_NAME")"
[ -n "$SECRET" ] || fail "读不到 ENGINE_SHARED_SECRET"
if [ -n "${GITHUB_ACTIONS:-}" ]; then echo "::add-mask::$SECRET"; fi
umask 077
printf 'x-engine-secret: %s\n' "$SECRET" > "$WORK/secret-header"

note "## 部署 \`${COMMIT:0:7}\`"
note "- 镜像：\`$IMAGE\`"
note "- 回退点（部署前承接 100% 流量）：\`$OLD\`"

check_engine() {   # $1 = base URL; checks everything that needs no traffic switch
  local url="$1" health code cards
  health="$(curl -fsS --retry 6 --retry-all-errors --retry-delay 5 --max-time 60 "$url/health")" \
    || { echo "health request failed"; return 1; }
  jq -e --arg p "$EXPECT_PROFILE" --arg s "$EXPECT_SOURCE" --arg c "$COMMIT" \
        --arg a "$EXPECT_ACTIONS" --arg sc "$EXPECT_SCENARIO" '
      .ok == true and .versions.profile == $p and .versions.source_sha256 == $s
      and .build.commit == $c and .schemas.actions == $a and .schemas.scenario == $sc' <<<"$health" >/dev/null \
    || { echo "health differs: $health"; return 1; }
  code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 60 -X POST "$url/v1/cards" \
          -H 'content-type: application/json' -d '{"codes":[14558127]}')"
  [ "$code" = "401" ] || { echo "a request without the secret got HTTP $code, not 401"; return 1; }
  cards="$(curl -fsS --max-time 60 -X POST "$url/v1/cards" -H @"$WORK/secret-header" \
           -H 'content-type: application/json' -d '{"codes":[14558127]}')" \
    || { echo "card lookup with the secret failed"; return 1; }
  jq -e '.cards[0].exists == true and .cards[0].name == "灰流丽" and .cards[0].script != null' <<<"$cards" >/dev/null \
    || { echo "card lookup answered: $cards"; return 1; }
  (cd "$ROOT" && ENGINE_URL="$url" ENGINE_SHARED_SECRET="$SECRET" python3 -m tests.check_remote > "$WORK/remote.txt" 2>&1) \
    || { tail -n 40 "$WORK/remote.txt"; echo "frozen replays failed on $url"; return 1; }
  tail -n 3 "$WORK/remote.txt"
}

# 2. new revision, no traffic
gc run deploy "$SERVICE" --region="$REGION" --image="$IMAGE" --no-traffic --tag="$TAG"
svc="$(describe)"
NEW="$(jq -r --arg t "$TAG" '[.status.traffic[]? | select(.tag == $t) | .revisionName][0] // empty' <<<"$svc")"
TAG_URL="$(jq -r --arg t "$TAG" '[.status.traffic[]? | select(.tag == $t) | .url][0] // empty' <<<"$svc")"
SERVICE_URL="$(jq -r '.status.url' <<<"$svc")"
[ -n "$NEW" ] && [ -n "$TAG_URL" ] || fail "部署后找不到 tag $TAG"
[ "$NEW" != "$OLD" ] || fail "新 revision 和回退点相同（$NEW），不切流量"
note "- 新 revision：\`$NEW\`（测试地址 $TAG_URL ，流量 0%）"

# 3. checks on the tag URL
if ! check_engine "$TAG_URL"; then
  fail "测试地址上的核对没通过，正式流量仍在 \`$OLD\`"
fi
note "- 测试地址核对通过：健康检查（配置 \`$EXPECT_PROFILE\`、源码摘要 \`${EXPECT_SOURCE:0:12}\`、提交 \`${COMMIT:0:7}\`、请求格式 \`$EXPECT_ACTIONS\`/\`$EXPECT_SCENARIO\`）、无密钥 401、灰流丽查询、冻结回放全过"

# 4. switch, then check the service URL; move back on any failure
gc run services update-traffic "$SERVICE" --region="$REGION" --to-revisions="$NEW=100"
ok=""
for _ in 1 2 3 4 5 6; do
  if health="$(curl -fsS --max-time 60 "$SERVICE_URL/health")" \
     && jq -e --arg s "$EXPECT_SOURCE" --arg c "$COMMIT" '.ok == true and .versions.source_sha256 == $s and .build.commit == $c' <<<"$health" >/dev/null; then
    ok=1; break
  fi
  sleep 10
done
if [ -z "$ok" ]; then
  gc run services update-traffic "$SERVICE" --region="$REGION" --to-revisions="$OLD=100"
  fail "切流量后正式地址的健康检查不对，已切回 \`$OLD\`"
fi
note "- 已上线：\`$NEW\` 承接 100% 正式流量（$SERVICE_URL/health 显示提交 \`${COMMIT:0:7}\`）。要回退：\`gcloud run services update-traffic $SERVICE --region=$REGION --to-revisions=$OLD=100\`"
