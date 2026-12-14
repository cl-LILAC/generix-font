#!/usr/bin/env bash
set -euo pipefail

# Build Generix CADR Mono and Generix CADR UI (Regular, Bold, Italic, BoldItalic)
# inside the reproducible Iosevka container image.
#
# Environment overrides:
#   IMAGE_TAG   Container image tag (default: localhost/generix-iosevka-build:v1)
#   JOBS        Iosevka verda --jCmd concurrency (default: 3)
#   MEM_LIMIT   Container memory ceiling (default: 7g)
#   OUT_DIR     Output directory (default: <repo>/dist)

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE_TAG="${IMAGE_TAG:-localhost/generix-iosevka-build:v1}"
JOBS="${JOBS:-3}"
MEM_LIMIT="${MEM_LIMIT:-7g}"
OUT_DIR="${OUT_DIR:-${ROOT_DIR}/dist}"

if ! command -v podman >/dev/null 2>&1; then
  echo "ERROR: podman is required to run the reproducible Iosevka build container." >&2
  exit 1
fi

if ! podman image exists "${IMAGE_TAG}"; then
  echo "[generix-font] Building ${IMAGE_TAG} from Containerfile..."
  podman build -t "${IMAGE_TAG}" -f "${ROOT_DIR}/Containerfile" "${ROOT_DIR}"
fi

mkdir -p "${OUT_DIR}/TTF" "${OUT_DIR}/WOFF2"
WORK_OUT="$(mktemp -d "${TMPDIR:-/tmp}/generix-font-out.XXXXXX")"
trap 'rm -rf "${WORK_OUT}"' EXIT

echo "[generix-font] Compiling GenerixCADRMono & GenerixCADRUI (jCmd=${JOBS}, mem=${MEM_LIMIT})..."
podman run --rm \
  --memory="${MEM_LIMIT}" \
  -v "${ROOT_DIR}/private-build-plans.toml:/work/private-build-plans.toml:ro,Z" \
  -v "${WORK_OUT}:/work/out:Z" \
  "${IMAGE_TAG}" \
  bash -euo pipefail -c "
    cp /work/private-build-plans.toml /iosevka/private-build-plans.toml
    for plan in GenerixCADRMono GenerixCADRUI; do
      echo \"=== Building \${plan} ===\"
      npm run build -- --jCmd=${JOBS} ttf::\${plan} woff2::\${plan}
      mkdir -p /work/out/\${plan}/TTF /work/out/\${plan}/WOFF2
      cp -a /iosevka/dist/\${plan}/TTF/*.ttf /work/out/\${plan}/TTF/
      cp -a /iosevka/dist/\${plan}/WOFF2/*.woff2 /work/out/\${plan}/WOFF2/
    done
  "

rm -f "${OUT_DIR}/TTF/"*.ttf "${OUT_DIR}/WOFF2/"*.woff2
cp -a "${WORK_OUT}"/GenerixCADR*/TTF/*.ttf "${OUT_DIR}/TTF/"
cp -a "${WORK_OUT}"/GenerixCADR*/WOFF2/*.woff2 "${OUT_DIR}/WOFF2/"

echo "[generix-font] Done! Built fonts in ${OUT_DIR}:"
ls -lh "${OUT_DIR}/TTF/" "${OUT_DIR}/WOFF2/"
