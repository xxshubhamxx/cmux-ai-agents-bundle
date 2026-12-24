# Fill a form and submit (browser automation)

Open a URL, fill two fields, click submit, snapshot the result. Useful for testing your own forms.

## Run

```bash
chmod +x recipe.sh
# First replace the three CSS selectors in recipe.sh with the ones your form uses.
./recipe.sh https://example.com/contact "Jane" "jane@example.com"   # use your own form URL
```

See [`recipe.sh`](./recipe.sh) for the full script.
