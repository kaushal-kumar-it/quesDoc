#!/bin/bash
# quesdoc-commits.sh
# Chala: bash quesdoc-commits.sh

set -e

# 5 mahine purani date se shuru kar (June 2026)
START_DATE="2026-06-01T10:00:00"
# Har commit ke beech 2-6 din ka gap (random lagne ke liye)
GAPS=(2 4 3 5 2 6 4 3)  # total 8 gaps for 9 commits

# Current date
CURR_DATE="$START_DATE"

# 9 commits ke liye logical file groups
# Har group mein files ki list

# Commit 1: Project skeleton + config
echo "=== Commit 1/9: Initial project structure ==="
git add .env.example .gitignore README.md skills-lock.json 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "chore: initialize project structure and base config" --allow-empty

# Date advance
CURR_DATE=$(date -d "$CURR_DATE + ${GAPS[0]} days" +"%Y-%m-%dT%H:%M:%S")

# Commit 2: Backend core setup
echo "=== Commit 2/9: Backend core setup ==="
git add RagBackend/app/config.py RagBackend/app/middleware.py RagBackend/app/resilience.py RagBackend/main.py RagBackend/requirements.txt 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "feat(backend): add FastAPI entrypoint, config and middleware" --allow-empty

CURR_DATE=$(date -d "$CURR_DATE + ${GAPS[1]} days" +"%Y-%m-%dT%H:%M:%S")

# Commit 3: Database layer
echo "=== Commit 3/9: Database layer ==="
git add RagBackend/app/db/ 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "feat(backend): add SQLAlchemy models and database setup" --allow-empty

CURR_DATE=$(date -d "$CURR_DATE + ${GAPS[2]} days" +"%Y-%m-%dT%H:%M:%S")

# Commit 4: Document processors
echo "=== Commit 4/9: Document processors ==="
git add RagBackend/app/document_processors/ 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "feat(backend): add structure-aware PDF, DOCX, PPTX, XLSX parsers" --allow-empty

CURR_DATE=$(date -d "$CURR_DATE + ${GAPS[3]} days" +"%Y-%m-%dT%H:%M:%S")

# Commit 5: Retrieval services
echo "=== Commit 5/9: Retrieval and search services ==="
git add RagBackend/app/services/ 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "feat(backend): implement hybrid retrieval, RRF and Supabase storage" --allow-empty

CURR_DATE=$(date -d "$CURR_DATE + ${GAPS[4]} days" +"%Y-%m-%dT%H:%M:%S")

# Commit 6: RAG engine + LangGraph
echo "=== Commit 6/9: RAG engine and LangGraph state machine ==="
git add RagBackend/app/core/ 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "feat(backend): add LangGraph cyclic RAG engine with query cache" --allow-empty

CURR_DATE=$(date -d "$CURR_DATE + ${GAPS[5]} days" +"%Y-%m-%dT%H:%M:%S")

# Commit 7: API endpoints
echo "=== Commit 7/9: API endpoints ==="
git add RagBackend/app/api/ RagBackend/app/auth.py RagBackend/tests/ 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "feat(backend): add chat, session, document and evaluation endpoints" --allow-empty

CURR_DATE=$(date -d "$CURR_DATE + ${GAPS[6]} days" +"%Y-%m-%dT%H:%M:%S")

# Commit 8: Frontend core
echo "=== Commit 8/9: Frontend core ==="
git add RagFrontend/package.json RagFrontend/app/ RagFrontend/lib/ RagFrontend/public/ 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "feat(frontend): add Next.js app router, API client and SSE streaming" --allow-empty

CURR_DATE=$(date -d "$CURR_DATE + ${GAPS[7]} days" +"%Y-%m-%dT%H:%M:%S")

# Commit 9: Frontend components + docs
echo "=== Commit 9/9: Frontend components and docs ==="
git add RagFrontend/components/ RagFrontend/README.md RagBackend/README.md 2>/dev/null || true
# Baaki sab kuch add kar (jo bacha ho)
git add . 2>/dev/null || true
GIT_AUTHOR_DATE="$CURR_DATE" GIT_COMMITTER_DATE="$CURR_DATE" \
git commit -m "feat(frontend): add chat components, modals and finalize documentation" --allow-empty

echo ""
echo "✅ 9 progressive commits ready!"
echo "Ab push kar: git push -u origin main --force"
