# Translation QA Checklist

## Production rules
- Translate meaning-for-meaning; match the register the client requested (formal/casual).
- Preserve exactly: numbers, dates (convert format only if asked), units, names, brand/product names, placeholders like {name}, URLs, formatting/markup.
- Keep one consistent translation per key term — build a mini-glossary for jobs over 500 words and reuse it.
- Localize idioms; never translate them literally.

## QA pass (after a full draft)
1. Completeness: every source sentence has a target sentence; nothing skipped.
2. Numbers/dates/names: read both columns side by side and verify each one.
3. Terminology: key terms consistent throughout.
4. Register: consistent formality; correct pronouns/honorifics for the target language.
5. Fluency: read the target text alone — it should not sound translated.

## Flag, don't guess
List every ambiguous source phrase in the delivery note with the interpretation chosen, e.g. "'free delivery' read as no-cost shipping, not unrestricted delivery area."

## Deliverable
Same format as the source file. Offer a bilingual side-by-side table for review. Name: `Client_Translation_<source>-<target>_<date>`.
