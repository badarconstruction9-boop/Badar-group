# Badar Construction: habka loo dhigo (Supabase)

1. Ka samee akoon bilaash ah **supabase.com**, kadibna "New project".
2. **SQL Editor** → New query → ku dhaji dhammaan `schema.sql` → **Run**.
3. **Authentication → Providers → Email**: demi **"Allow new users to sign up"** (muhiim: si qof aan la rabin u samayn waayo akoon).
4. **Authentication → Users → Add user**: samee isticmaale: **Email** u qor `magac@badar.app` (tusaale `admin@badar.app`, `user@badar.app`), calaamadi Auto Confirm User. Gudaha app-ka waxay ku gelayaan **magaca kaliya** (`admin`) iyo password-ka. **Qofka ugu horreeya wuxuu noqonayaa Admin**; kuwa kale waa User (Admin ayaa beddeli kara qaybta Settings).
5. **Project Settings → API**: koobi **Project URL** iyo **anon public key**, ku dhaji `config.js`.
6. Geli folder-ka oo dhan hosting bilaash ah: **Netlify Drop** (app.netlify.com/drop, jiid folder-ka), Cloudflare Pages, ama Firebase Hosting. Waxay ku siinayaan link https ah.
7. Link-ga u dir shaqaalaha. Taleefanka: ka fur browser-ka → **Add to Home Screen** → waxay noqonaysaa app leh logo.

Xusuusin: User wuu arki karaa dhammaan xogta API ahaan; qarinta faa'iidada waa muuqaal (UI) kaliya. Backup: Excel export ayaa joogto u qaad.

## Cusboonaysiin (v2)
Haddii hore u run gareysay `schema.sql`: SQL Editor ku run garee **update.sql** (haddii aadan hore u run gareyn) kadibna **update2.sql**, kadibna **update3.sql**, **update4.sql**, **update5.sql**, **update6.sql**, **update7.sql**, **update8.sql**, **update9.sql**, **update10.sql**, **update11.sql** (mar keliya, hubi inaad run garaysay). Haddii cusub tahay, `schema.sql` oo kaliya ayaa ku filan.
Kadib faylasha ku beddel Vercel/Netlify, oo browser-ka ku sii **Ctrl+F5**.


## Sida loo cusboonaysiiyo (isla link, mid cusub lama sameeyo)
1. Soo deji zip-ka cusub oo furfur.
2. GitHub → repository-ga **hore** → Add file → Upload files → ku jiid faylasha cusub (waxay beddelayaan kuwii hore, isla magac).
3. Commit. Vercel wuu is-cusboonaysiiyaa, **link-gu isku mid yahay**. Wax la tirtiro ma jiraan.
4. Taleefannada furan: waxay arkayaan "Nooc cusub ayaa diyaar ah → Cusboonaysii". (Ama Settings → Cusboonaysii hadda.)
Ha samayn project Vercel cusub.
