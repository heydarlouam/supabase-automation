# Supabase Automation

این ریپو دو کار انجام می‌ده:

1. Keep-Alive: هر روز ساعت 06:00 UTC یک درخواست به rest/v1 می‌زنه تا پروژه رایگان Supabase Pause نشه.
2. Daily Backup: هر روز ساعت 00:00 UTC از roles، schema و data بک‌آپ می‌گیره.

## Secrets موردنیاز

- SUPABASE_PROJECTS_JSON — برای keep-alive
- SUPABASE_DB_URL — برای backup (Session Pooler)