"""Deterministic offline Markdown/catalog compiler for original Lua 5.1."""
from __future__ import annotations

import argparse
from lazy_localization import split_runtime
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'Source/ElvUI_PlayerAlias'
LOCALES = ['enUS', 'huHU', 'deDE', 'frFR', 'esES', 'esMX', 'ruRU', 'koKR', 'zhCN', 'zhTW']


def quote(value: str) -> str:
    return '"' + value.replace('\\', '\\\\').replace('"', '\\"').replace('\r', '\\r').replace('\n', '\\n').replace('\t', '\\t') + '"'


def read_chapter(path: Path) -> tuple[str, str]:
    text = path.read_text('utf-8-sig').strip()
    heading, separator, body = text.partition('\n')
    if not heading.startswith('# ') or not separator or not body.strip():
        raise ValueError('Chapter needs a title and body: ' + str(path))
    return heading[2:], body.strip()


def render(body: str) -> str:
    # Supported subset: headings, paragraphs, lists, inline code and links.
    # Keep copyable URLs; never evaluate markup, HTML or Lua from documentation.
    body = re.sub(r'\[([^\]]+)\]\(([^)]+)\)', r'\1 (\2)', body)
    body = re.sub(r'(?m)^#{1,6} (.+)$', r'|cffd7b56d\1|r', body)
    body = body.replace('**', '').replace('`', '')
    return body


def compile_files(root: Path = ROOT, allow_incomplete: bool = False) -> dict[str, str]:
    catalog = json.loads((root / 'docs/messages.json').read_text('utf-8'))
    index = json.loads((root / 'docs/guide-index.json').read_text('utf-8'))
    if catalog['locales'] != LOCALES or index['locales'] != LOCALES:
        raise ValueError('Locale inventory differs from the original-client contract')
    messages = catalog['messages']
    ids = set()
    for chapter in index['chapters']:
        if not re.fullmatch(r'[a-z][a-z0-9_-]*', chapter['id']) or chapter['id'] in ids:
            raise ValueError('Invalid or duplicate chapter ID')
        ids.add(chapter['id'])
    english_index = {}
    lines = ['-- Generated from docs/messages.json; run Development/localization.py.', 'local _,A=...', 'local L=A.Locale']
    for code in LOCALES:
        lines.append('L.catalogs[' + quote(code) + ']={')
        for key, values in sorted(messages.items()):
            if not isinstance(values.get(code), str) or not values[code]:
                raise ValueError('Missing translation: ' + code + '/' + key)
            if not re.fullmatch(r'[A-Z][A-Z0-9_]*', key):
                raise ValueError('Invalid message ID: ' + key)
            if code == 'enUS':
                if values[code] in english_index:
                    raise ValueError('Duplicate English lookup: ' + values[code])
                english_index[values[code]] = key
            signature = re.findall(r'%(?:\d+\$)?[-+ #0]*\d*(?:\.\d+)?[cdeEfgGiouxXqs]', values[code].replace('%%', ''))
            original = re.findall(r'%(?:\d+\$)?[-+ #0]*\d*(?:\.\d+)?[cdeEfgGiouxXqs]', values['enUS'].replace('%%', ''))
            if signature != original:
                raise ValueError('Changed format placeholders: ' + code + '/' + key)
            lines.append(' [' + quote(key) + ']=' + quote(values[code]) + ',')
        lines.append('}')
    lines.append('L.englishIndex={')
    for english, key in sorted(english_index.items()):
        lines.append(' [' + quote(english) + ']=' + quote(key) + ',')
    lines.append('}')
    guide = ['-- Generated from docs/*/*.md; run Development/localization.py.', 'local _,A=...', 'A.Guide={order={},locales={}}']
    guide.append('A.Guide.order={' + ','.join(quote(c['id']) for c in index['chapters']) + '}')
    missing = []
    for code in LOCALES:
        guide.append('A.Guide.locales[' + quote(code) + ']={')
        for chapter in index['chapters']:
            path = root / 'docs' / code / (chapter['id'] + '.md')
            if not path.exists():
                missing.append(code + '/' + chapter['id'])
                continue
            title, body = read_chapter(path)
            if any(c in title + body for c in '→←↔⇒⇐⇔'):
                raise ValueError('Unsupported runtime arrow: ' + str(path))
            guide.append(' [' + quote(chapter['id']) + ']={title=' + quote(title) + ',text=' + quote(render(body)) + '},')
        guide.append('}')
    if missing and not allow_incomplete:
        raise ValueError('Untranslated guide chapters: ' + ', '.join(missing))
    return split_runtime({'Messages.lua': '\n'.join(lines) + '\n', 'Guide.lua': '\n'.join(guide) + '\n'}, 'ElvUI_PlayerAlias', root)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--allow-incomplete', action='store_true', help='Working draft only; never used by release CI')
    args = parser.parse_args()
    for name, text in compile_files(allow_incomplete=args.allow_incomplete).items():
        path = SOURCE / name
        if args.check:
            if not path.exists() or path.read_text('utf-8') != text:
                raise ValueError('Generated file is stale: ' + name)
        else:
            path.parent.mkdir(parents=True,exist_ok=True)
            path.write_text(text, 'utf-8', newline='\n')
    print('Localization generated files are current' if args.check else 'Localization generated files updated')


if __name__ == '__main__':
    main()
