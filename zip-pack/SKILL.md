---
name: zip-pack
description: Package skills or files into a zip and return a real HTTPS download link. Use when the user asks to zip skills, bundle SKILL.md folders, make a skill pack, or says the chat attachment did not arrive.
---

# Zip pack

Deliver a downloadable zip. A chat render tag is not a download. Finish only when the user has an https URL that returns the zip bytes.

## Pack

1. Collect the requested directories. Default to each named skill folder that contains `SKILL.md`.
2. Write the zip with Python `zipfile` (deflate). Paths inside the zip are relative to the parent of those folders, so each skill is a top-level directory.
3. Exclude `__pycache__`, `*.pyc`, `.git`, and `node_modules`.
4. Check `ZipFile.testzip()` is `None` and print the entry count. That is the pack check.

## Publish

Use the logged-in `gh` account. Do not invent a URL.

1. Create a new public repo named `zip-pack-YYYYMMDD-HHMM` (UTC), description `Skill zip pack`.
2. Commit the skill folders and the zip on `main` and push.
3. `gh release create v1 <zip> --repo <owner>/<repo> --title "skill pack" --notes "Download the zip asset."`
4. Read the browser download URL from `gh release view v1 --repo <owner>/<repo> --json assets --jq '.assets[0].url'`.
5. `curl -fsI` that URL. Done only if status is 200 and `content-type` is a zip or octet-stream.

Reply with that URL, the file name, the byte size, and the skill folder names. Say the repo is public on the user's GitHub and can be deleted after download.

If `gh` is not authenticated, stop and say so. Do not substitute a localhost path or a render tag as the link.
