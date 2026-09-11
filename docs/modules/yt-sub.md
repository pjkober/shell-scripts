# Module Specification: `yt-sub.sh`

Authoritative module documentation and contract for [`scripts/yt-sub.sh`](../../scripts/yt-sub.sh).

---

## 1. Overview & Purpose

`yt-sub.sh` is an automated utility for downloading video metadata and subtitles from YouTube. It executes an optimized pipeline that:
1. Fetches full metadata in a single network request.
2. Extracts core fields into a slim JSON document (`<id>.json`).
3. Selects and downloads exactly ONE subtitle track according to language priority, favoring original language audio to circumvent YouTube's HTTP 429 rate limits on auto-translated captions.
4. Converts subtitles into SRT format.

---

## 2. Interface Contract

### 2.1. Usage
```bash
./scripts/yt-sub.sh [-b browser] <youtube_url> [output_dir]
```

### 2.2. Options & Parameters
| Parameter | Required | Description | Default |
| :--- | :--- | :--- | :--- |
| `<youtube_url>` | Yes | The URL of the YouTube video (must begin with `http://` or `https://`). | None |
| `[output_dir]` | No | Destination directory for downloaded artifacts. | Current working directory (`.`) |
| `-b <browser>` | No | Pass installed browser session cookies (`chrome`, `firefox`, `safari`, etc.) via yt-dlp `--cookies-from-browser` to prevent 429 errors. | None |

### 2.3. Output Artifacts
| Filename | Format | Description |
| :--- | :--- | :--- |
| `<video_id>.BIG.json` | JSON | Complete metadata payload dumped by `yt-dlp`. |
| `<video_id>.json` | JSON | Curated metadata (id, title, language, channel, description, chapters, subtitle manifests). |
| `<video_id>-<lang>.srt` | SRT | Subtitles track in SubRip format. |

---

## 3. Subtitle Selection & Language Priority

The script resolves subtitles with the following precedence:
1. **Manual Subtitles:** Author-uploaded subtitle tracks (if present).
2. **Automatic Captions:** Generated captions in the original spoken audio language.
3. **Fallback Languages:** English (`en`), Polish (`pl`), or first available language code.

### Rate-Limiting (HTTP 429) Strategy
YouTube applies strict rate limits to automatic captions that require translation on the fly. By prioritizing the video's original language over a hardcoded target language, `yt-sub.sh` avoids triggering translation-related 429 rate limit blocks.

---

## 4. Dependencies

### 4.1. Core System Tools
- `bash` (v4+ recommended, POSIX/Bash compatibility)
- `yt-dlp` (latest release recommended, e.g. via `brew install yt-dlp`)
- `jq` (JSON parsing and filtering, e.g. via `brew install jq`)

### 4.2. Recommended Python Dependencies
- `curl-cffi`: Required by `yt-dlp` to enable TLS client impersonation (e.g. Chrome/Safari fingerprints). Prevents connection timeouts (`Read timed out`) and circumvents aggressive YouTube HTTP 429 rate limits:
  ```bash
  python3 -m pip install --user --break-system-packages curl-cffi
  ```

