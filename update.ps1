cd "$HOME\Desktop\chatbot-rag-sanctoo"
Get-ChildItem ".\workflows\*.json", ".\pengujian\*.py" -ErrorAction SilentlyContinue | ForEach-Object { $c = (Get-Content $_.FullName -Raw) -replace 'AIza[0-9A-Za-z\-_]{35}|AQ\.[0-9A-Za-z\-_]+', 'ISI_API_KEY_GEMINI_ANDA'; Set-Content $_.FullName $c -Encoding UTF8 }
git add .
git commit -m "Tambah Workflow 3 Retrieval Wajib dan perbarui dokumentasi"
git push -u origin main