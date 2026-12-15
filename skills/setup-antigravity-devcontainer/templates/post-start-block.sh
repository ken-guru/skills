# --- Antigravity skill-sync ---
# Antigravity skills are wiped and reinstalled from the configured sources on
# every start, so the skill set stays current with upstream instead of
# persisting a stale copy across rebuilds. The `skills` CLI (1.9.0 and later)
# writes `-a antigravity-cli` installs to agy's own ~/.gemini/config/skills,
# which agy loads directly, so the wipe targets exactly that directory. This
# lives inside the shared config volume, so no separate volume is needed.
#
# Trust boundary: the source(s) below were named and accepted during this
# devcontainer's setup. Every start re-fetches and re-runs their skills
# unattended, with no per-skill review step — only as trustworthy as the
# source(s) chosen. The wipe itself is scoped to this one directory inside
# the container; nothing outside it is touched.
rm -rf /home/vscode/.gemini/config/skills/* 2>/dev/null || true
{{SKILLS_SOURCES_COMMANDS}}
