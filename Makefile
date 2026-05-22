.PHONY: check check-js check-html serve

check: check-js check-html
	@echo "check ok"

check-js:
	@files=$$(find . \( -name '*.js' -o -name '*.mjs' \) \
	  -not -path './node_modules/*' \
	  -not -path './.brr/*' \
	  -not -path './.git/*'); \
	if [ -z "$$files" ]; then echo "check-js: no js files"; exit 0; fi; \
	for f in $$files; do node --check "$$f" || exit 1; done; \
	echo "check-js: $$(echo $$files | wc -w | tr -d ' ') file(s) ok"

check-html:
	@files=$$(find . -name '*.html' \
	  -not -path './node_modules/*' \
	  -not -path './.brr/*' \
	  -not -path './.git/*'); \
	if [ -z "$$files" ]; then echo "check-html: no html files"; exit 0; fi; \
	for f in $$files; do \
	  node -e "const fs=require('fs');const s=fs.readFileSync('$$f','utf8');\
	    const openTags=(s.match(/<[a-zA-Z][^>]*>/g)||[]).length;\
	    const closeTags=(s.match(/<\\/[a-zA-Z][^>]*>/g)||[]).length;\
	    const selfClosing=(s.match(/<[a-zA-Z][^>]*\\/>/g)||[]).length;\
	    const voids=(s.match(/<(area|base|br|col|embed|hr|img|input|link|meta|param|source|track|wbr)\\b[^>]*>/gi)||[]).length;\
	    if(!/<html[\\s>]/i.test(s)) {console.error('$$f: missing <html>');process.exit(1)}\
	    if(!/<\\/html>/i.test(s)) {console.error('$$f: missing </html>');process.exit(1)}\
	    if(openTags - voids - selfClosing !== closeTags) {console.error('$$f: tag mismatch (open='+openTags+' close='+closeTags+' void='+voids+' self='+selfClosing+')');process.exit(1)}" \
	    || exit 1; \
	done; \
	echo "check-html: $$(echo $$files | wc -w | tr -d ' ') file(s) ok"

serve:
	@python3 -m http.server 8000
