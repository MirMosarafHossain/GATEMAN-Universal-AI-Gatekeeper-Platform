# GATEMAN — ল্যাপটপে চালানোর নির্দেশিকা

## যা লাগবে
- Node.js 20 বা তার পরের LTS সংস্করণ
- VS Code
- Git
- সাতটি Claude Code subagent ব্যবহার করতে চাইলে Claude Code ও উপযুক্ত অ্যাকাউন্ট/অ্যাক্সেস

## Windows (VS Code Terminal)
1. ZIP Extract করে `GATEMAN_LAPTOP_GITHUB_STARTER` folder খুলুন।
2. VS Code → Terminal → New Terminal।
3. `node -v` এবং `npm -v` চালান। Node 20+ না থাকলে Node.js ইনস্টল করুন।
4. `npm start` চালান।
5. Browser-এ `http://127.0.0.1:3000` খুলুন।
6. API যাচাই: `http://127.0.0.1:3000/api/health`।
7. পরীক্ষা: `npm test` অথবা `npm run check`।

## Claude Code ও সাতটি Agent
1. Project root-এ Terminal থেকে `claude` চালান।
2. `List the available project subagents.` লিখুন।
3. `ceo`, `product-manager`, `designer`, `developer`, `tester`, `marketer`, `support` দেখা যাচ্ছে কি না যাচাই করুন।
4. প্রথমে বলুন: `Read CLAUDE.md and PROJECT_CONTEXT.md. Review the current starter, propose the next MVP implementation plan, and wait for my approval. Do not deploy or connect hardware.`

## GitHub-এ আপলোড
প্রথমে GitHub-এ একটি নতুন বা বিদ্যমান repository তৈরি করুন। তারপর project root থেকে:

```bash
git init
git add .
git status
git commit -m "Add GATEMAN local development starter and project blueprint"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/GATEMAN-Universal-AI-Gatekeeper-Platform.git
git push -u origin main
```

যদি repository-তে আগে থেকেই commit থাকে, `git init`/remote/branch ধাপগুলো অন্ধভাবে পুনরাবৃত্তি করবেন না; আগে `git remote -v` এবং `git status` দেখে existing repository-এর নির্দেশনা অনুসরণ করুন।

## সতর্কতা
- `.env.example` কপি করে `.env` করলে তাতে আসল API key বসাতে পারেন; `.env` কখনো GitHub-এ push করবেন না।
- এই ZIP local starter; production app নয়। AI provider, database, login, payment, camera, gate motor, Safety MCU এবং cloud deployment এখনো বাস্তবভাবে সংযুক্ত নয়।
- এই starter কোনো বাস্তব gate/door unlock করতে পারে না। Hardware test ছাড়া live access-control-এ ব্যবহার করবেন না।

## প্রতি ৫ মিনিটে স্বয়ংক্রিয় GitHub আপডেট (Auto-Sync)

এটি চালালে project folder-এর Git-এ অনুমোদিত (non-ignored) পরিবর্তনগুলো প্রতি ৫ মিনিটে নিজে থেকে commit করে `origin` remote-এর বর্তমান branch-এ push হবে। Laptop চালু, ইন্টারনেট সংযুক্ত এবং script চালু থাকতে হবে। Laptop বন্ধ/sleep হলে sync চলবে না।

### প্রথমবার একবারই করতে হবে
1. উপরের GitHub setup সম্পন্ন করে `git remote -v` দিয়ে `origin` ঠিক আছে কি না দেখুন।
2. `git status` পরিষ্কার আছে কি না দেখুন; ভুল/অপ্রয়োজনীয় ফাইল থাকলে `.gitignore` ঠিক করুন।
3. GitHub authentication (Git Credential Manager/browser sign-in বা SSH key) একবার সম্পন্ন করুন। Script-এ token/password লিখবেন না।
4. প্রথম push সফল হয়েছে কি না নিশ্চিত করুন।

### Windows
Project root থেকে `scripts\\start-auto-sync-windows.bat` double-click করুন, অথবা VS Code Terminal-এ:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\auto-sync-windows.ps1
```

বন্ধ করতে Terminal-এ `Ctrl+C` চাপুন।

### macOS / Linux
```bash
bash ./scripts/auto-sync-macos-linux.sh
```
বন্ধ করতে `Ctrl+C` চাপুন।

### গুরুত্বপূর্ণ আচরণ ও সীমাবদ্ধতা
- প্রতি ৩০০ সেকেন্ডে একবার পরিবর্তন পরীক্ষা করে; পরিবর্তন না থাকলে কোনো commit হয় না।
- পরিবর্তন থাকলে timestamp-সহ commit এবং `git push origin <current-branch>` করে। এটি `--force` ব্যবহার করে না।
- Remote branch-এ অন্য কারও নতুন commit থাকলে push reject হতে পারে; তখন conflict/rebase/merge হাতে সমাধান করে আবার script চালাতে হবে।
- Laptop বন্ধ, sleep, network outage বা GitHub authentication expiry হলে ওই সময়ে push হবে না; script চলমান থাকলে পরের cycle-এ retry করবে।
- `.gitignore`-এ থাকা `.env`, key, credential ও build artefact push হবে না। তবু `git status --ignored` ও `.gitignore` নিজে যাচাই করুন। আগে কোনো secret commit হয়ে থাকলে `.gitignore` যোগ করলেই ইতিহাস থেকে মুছে যায় না—সেই key revoke/rotate করতে হবে।
- এটি GitHub repository-তে source-code sync; website/app-কে cloud-এ deploy বা live করে না। Deployment আলাদা CI/CD workflow।
- Auto-sync commit তৈরি করে; বড়/অসম্পূর্ণ কাজও push হতে পারে। তাই shared/protected production branch-এর বদলে development branch ব্যবহার করা ভালো।
