"""Make plain URLs in exported HTML clickable without changing visible text."""
from html import escape, unescape
from html.parser import HTMLParser
from pathlib import Path
import re
import sys

URL = re.compile(r'https?://[^\s<>]+', re.I)


class Linkifier(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.parts = []
        self.skipped = []

    def handle_starttag(self, tag, attrs):
        self.parts.append(self.get_starttag_text())
        if tag in ('a', 'code', 'pre', 'script', 'style'):
            self.skipped.append(tag)

    def handle_startendtag(self, tag, attrs):
        self.parts.append(self.get_starttag_text())

    def handle_endtag(self, tag):
        self.parts.append(f'</{tag}>')
        if tag in self.skipped:
            self.skipped.remove(tag)

    def handle_data(self, data):
        if self.skipped:
            self.parts.append(data)
            return
        pos = 0
        for match in URL.finditer(data):
            raw = match.group()
            url = raw.rstrip('.,;:!?)|')
            if not url:
                continue
            self.parts.append(escape(data[pos:match.start()]))
            self.parts.append(f'<a href="{escape(url, quote=True)}">{escape(url)}</a>')
            self.parts.append(escape(raw[len(url):]))
            pos = match.end()
        self.parts.append(escape(data[pos:]))

    def handle_entityref(self, name):
        self.parts.append(f'&{name};')

    def handle_charref(self, name):
        self.parts.append(f'&#{name};')

    def handle_comment(self, data):
        self.parts.append(f'<!--{data}-->')

    def handle_decl(self, decl):
        self.parts.append(f'<!{decl}>')


path = Path(sys.argv[1])
parser = Linkifier()
parser.feed(path.read_text(encoding='utf-8'))
path.write_text(''.join(parser.parts), encoding='utf-8')
