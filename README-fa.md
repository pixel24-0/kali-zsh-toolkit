# kali-zsh-toolkit

[![CI](https://github.com/pixel24-0/kali-zsh-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/pixel24-0/kali-zsh-toolkit/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-3fb950.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Kali%20%2F%20Debian-blue.svg)](#تست‌شده-روی)
[![Shell](https://img.shields.io/badge/shell-zsh%205.x-red.svg)](#پیش‌نیاز)
[![ShellCheck](https://img.shields.io/badge/lint-shellcheck-2088ff.svg)](#تست‌شده-روی)

**مجموعه‌ی عملی پیکربندی zsh و ابزارهای شل برای Kali و Debian** — پنج تم پرامپت (شامل تم اختصاصی **poison-tree**)، یک `zshrc` ماژولار با سه پروفایل بارگذاری، هفت اسکریپت مدیریت سیستم با پیش‌فرض‌های امن، نصاب تک‌دستوری و مجموعه تست آفلاین که با CI تضمین می‌شود.

> نسخه‌ی انگلیسی این توضیحات: [README.md](README.md)

```text
┌──(farbod@kali)──[~/projects/kali-lab]─(main ✗)─
└──➜  ./scan.sh -t lab.local
```

<p align="center"><img src="docs/screenshots/poison-tree.png" alt="تم poison-tree" width="720"></p>

## چرا این مجموعه؟

از سال ۲۰۲۰.۴ شل پیش‌فرض کالی zsh است، اما بیشتر پیکربندی‌ها یا یک فریم‌ورک سنگین هستند (oh-my-zsh با بیش از ۲۰۰ پلاگین که هیچ‌وقت از آن‌ها استفاده نمی‌کنید) یا یک `.zshrc` دست‌ساز که هیچ‌کس جرأت دست زدن به آن را ندارد. این ریپو راه میانه را می‌رود: **پیکربندی zsh کوچک، خوانا و بدون وابستگی** که واقعاً می‌شود بازبینی کرد، به‌اضافه‌ی چند اسکریپت bash برای کارهای خسته‌کننده‌ای که هر ماشین Kali/Debian لازم دارد — آپدیت، پاک‌سازی، بکاپ، نمای کلی شبکه — هر کدام با `--help`، خروجی رنگی و جایی که حذف فایل در میان است، حالت dry-run.

هر پوش، با CI چک می‌شود (سینتکس zsh، شل‌چک، تست عملکردی) تا کامیت خراب بی‌سروصدا جا نشود.

## نصب

```bash
git clone https://github.com/pixel24-0/kali-zsh-toolkit.git
cd kali-zsh-toolkit
./install.sh                       # پروفایل standard + تم poison-tree
exec zsh                           # یا: chsh -s "$(command -v zsh)" و لاگین مجدد
```

همین. نصاب از `~/.zshrc` قبلی بکاپ می‌گیرد (در `~/.zshrc.bak.<timestamp>`)، مجموعه را در `~/.config/kali-zsh-toolkit/` کپی می‌کند، یک لودر سبک در `~/.zshrc` می‌نویسد و همه‌ی اسکریپت‌ها را در `~/.local/bin` لینک می‌کند. تغییرات شخصی‌تان را در `~/.zshrc.local` بگذارید که آخرِ کار لود می‌شود و آپدیت‌ها هرگز دست به آن نمی‌زنند. `./uninstall.sh` هم همه‌چیز را برمی‌گرداند و بکاپ را بازیابی می‌کند.

```bash
./install.sh --profile full --theme kali-default   # سلیقه‌ی خودت
./install.sh --dry-run                             # اول نقشه را ببین
./install.sh --no-symlinks                         # بدون لینک اسکریپت‌ها
```

**پیش‌نیاز:** فقط zsh 5.x (`sudo apt install zsh`). بدون فریم‌ورک، بدون فونت پچ‌شده، بدون پلاگین.

## سه پروفایل — «چند نسخه» از یک کد

همان یک کد پایه در سه عمق مختلف بارگذاری می‌شود. پروفایل را موقع نصب یا هر زمان با `export ZSH_PROFILE=...` در `~/.zsh_profile` عوض کنید:

| پروفایل | چه چیزهایی لود می‌شود | مناسب برای |
|---|---|---|
| `minimal` | تاریخچه، ناوبری، پرامپت | سیستم‌های کم‌قدرت، کانتینرها |
| `standard` (پیش‌فرض) | + aliasها، توابع کمکی، کامپلیشن | استفاده‌ی روزمره |
| `full` | + اصلاح املای دستورها، شورتکات‌های امنیتی/شناسایی، همه‌ی رنگ‌ها | لب کالی اختصاصی |

## پنج تم پرامپت

| تم | ظاهر | تغییر با |
|---|---|---|
| **poison-tree** (اصلی) | پرامپت درختی دوخطی، سبز سمی + بنفش، وضعیت git، نشانگر قرمز خطا | `set-zsh-theme poison-tree` |
| **kali-default** | بازسازی دقیق پرامپت پیش‌فرض کالی | `set-zsh-theme kali-default` |
| **agnoster-lite** | حس پاورلاین بدون نیاز به فونت پچ‌شده | `set-zsh-theme agnoster-lite` |
| **minimal** | یک خط کوتاه | `set-zsh-theme minimal` |
| **dual-info** | دوخطی آرام با ساعت و مسیر | `set-zsh-theme dual-info` |

`set-zsh-theme <name>` بلافاصله اعمال می‌شود و انتخاب را در `~/.zsh_theme` ذخیره می‌کند؛ `list-themes` فهرست تم‌ها را نشان می‌دهد. پیش‌نمایش هر پنج تم در [`docs/themes.md`](docs/themes.md) هست.

<p align="center">
  <img src="docs/screenshots/kali-default.png" alt="kali-default" width="440">&nbsp;
  <img src="docs/screenshots/dual-info.png" alt="dual-info" width="440">
</p>

## هفت اسکریپت که واقعاً کار می‌کنند

| اسکریپت | کارش چیست | ایمنی |
|---|---|---|
| `sysinfo` | داشبورد رنگی: سیستم‌عامل، کرنل، CPU، نمودار رم/دیسک، گیت‌وی، IP محلی، پردازه‌های پر‌مصرف | فقط‌خواندنی، آفلاین |
| `netinfo` | کارت‌های شبکه، گیت‌وی و دسترسی‌پذیری، DNS، IP عمومی، پورت‌های شنونده | فقط‌خواندنی |
| `update` | آپدیت apt → لیست ارتقای‌ها → تأیید → full-upgrade → autoremove → لاگ | قبل از اقدام می‌پرسد، لاگ می‌نویسد |
| `cleanup` | کش apt، ژورنال، thumbnailها، کش pip — با تخمین حجم | **پیش‌فرض dry-run**، اجرای واقعی با `--apply` |
| `backup` | آرشیو چرخشی از کانفیگ‌ها + مانیفست شامل لیست بسته‌های نصب‌شده | ۵ نسخه‌ی آخر را نگه می‌دارد، هرگز به `~/.ssh` دست نمی‌زند |
| `sec-setup` | نصب **متاپکیج‌های رسمی کالی** به تفکیک گروه (`top10`، `recon`، `web`، `wifi`، …) و چک‌لیست سخت‌سازی ufw/fail2ban | فقط بسته‌های رسمی مخزن، اول تأیید می‌گیرد |
| `menu` | منوی متنی ساده روی همه‌ی موارد بالا | همان اسکریپت‌ها را اجرا می‌کند |

هر اسکریپت به `--help` جواب می‌دهد، بدون ترمینال به متن ساده افت می‌کند و عمل‌های مخرب پشت فلگ صریح هستند.

## توابع کمکی داخل شل

`mkcd`، `extract` (tar/zip/7z/rar/gz/zst)، `up n`، `myip`، `ports`، `serve`، `weather`، `psgrep`، `backup-file`، `colors`، `sysinfo`، `set-zsh-theme`، `list-themes`، `zhelp` — برای برگه‌ی تقلب `zhelp` را بزنید.

<p align="center"><img src="docs/screenshots/sysinfo.png" alt="sysinfo" width="720"></p>

## ساختار

```text
kali-zsh-toolkit/
├── install.sh / uninstall.sh     نصاب تک‌دستوری با پروفایل‌ها
├── zsh/
│   ├── zshrc                     لودر ماژولار با پشتیبانی پروفایل
│   ├── config/                   00-paths تا 50-completions و 99-prompt
│   └── themes/                   ۵ تم پرامپت (.zsh-theme)
├── scripts/                      sysinfo، netinfo، update، cleanup،
│                                 backup، sec-setup، menu
├── tests/run_tests.sh            bash -n + zsh -n + ShellCheck + عملکردی
├── docs/                         themes.md و اسکرین‌شات‌ها
└── .github/workflows/ci.yml      CI روی Ubuntu 22.04 و 24.04
```

## تست‌شده روی

* **CI** کل مجموعه را روی Ubuntu 22.04 و 24.04 اجرا می‌کند: `bash -n`، `zsh -n` روی همه‌ی کانفیگ‌ها و تم‌ها، ShellCheck (سطح warning) روی همه‌ی اسکریپت‌ها، تست عملکردی توابع zsh در HOME ایزوله، اجرای واقعی `install.sh` و تست دودِ `sysinfo`/`cleanup`.
* **طراحی‌شده برای** Kali Linux (rolling)، Debian 12/13 و Ubuntu 22.04+؛ هر سیستمی با zsh 5.x و coreutils کار می‌کند.

## پرسش‌های پرتکرار

**جایگزین oh-my-zsh است؟** جایگزینِ *نیازِ* به آن است. بدون پلاگین‌منیجر، بدون مالیات ۳۰۰ میلی‌ثانیه‌ای استارت‌آپ، بدون وابستگی تم — و هر خطش در همین ریپوست.

**تنظیمات فعلی‌ام خراب می‌شود؟** نصاب هرگز فایل موجود را ویرایش نمی‌کند: با بکاپ زمان‌دار کنار می‌گذارد و `uninstall.sh` جدیدترین را برمی‌گرداند.

**sec-setup ابزار هک حمل می‌کند؟** نه — فقط متاپکیج‌های رسمی کالی را از مخازن خود کالی نصب می‌کند و چک‌لیست سخت‌سازی چاپ می‌کند. خودش هیچ ابزاری حمل نمی‌کند.

**دسترسی root؟** نصب و اجرا به root نیاز ندارد؛ دو اسکریپتی که به بسته‌های سیستمی می‌رسند (`update`، `sec-setup`) در صورت وجود از `sudo` استفاده می‌کنند و در غیر این صورت می‌گویند چه دستوری بزنید.

## مجوز

MIT — [LICENSE](LICENSE). نویسنده: Farbod ([@pixel24-0](https://github.com/pixel24-0)).
