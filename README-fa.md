# kali-zsh-toolkit

[![CI](https://github.com/pixel24-0/kali-zsh-toolkit/actions/workflows/ci.yml/badge.svg)](https://github.com/pixel24-0/kali-zsh-toolkit/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-3fb950.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Kali%20%2F%20Debian-blue.svg)](#تست‌شده-روی)
[![Shell](https://img.shields.io/badge/shell-zsh%205.x-red.svg)](#پیش‌نیاز)
[![ShellCheck](https://img.shields.io/badge/lint-shellcheck-2088ff.svg)](#تست‌شده-روی)

**کیت zsh با تم XXXTENTACION مخصوص کالی** — همان `~/.zshrc` اصلی خودم (درخت قرمز خونی واکنش‌گرا، پرامپت تم‌شده با IP زنده و VPN-آگاه، `S Y S T E M  S T A T U S` و چیت‌شیت هک) که به یک کیت ماژولار، تست‌شده و CI-دار با اسکریپت‌های مدیریت سیستم و نصاب تک‌دستوری تبدیل شده.

> 🇬🇧 نسخه انگلیسی: [README.md](README.md)

<p align="center"><img src="docs/screenshots/xxx-cmds.png" alt="تم xxxtentacion — درخت، ادای احترام و چیت‌شیت" width="720"></p>

## تم اصلی

تم `xxxtentacion` قلب این کیته — **verbatim** (دست‌نخورده) از rc اصلی امده و به لودر ماژولار وصل شده:

* **بنر درخت قرمز خونی واکنش‌گرا** — سه اندازه بر اساس ابعاد ترمینال (`COLUMNS`/`LINES`)، گرادیان ۵۲ به ۱۹۶، همیشه زیرش فاصله می‌ذاره که پرامپت اسکرول نشه. با `Ctrl+L` یا `clear` برمی‌گرده بالا.
* **پرامپت تم‌شده** — ساختار خود کالی (`twoline` / `oneline` / `backtrack`، جابه‌جایی با `^P`)، دوباره رنگ‌آمیزی‌شده با bold و قرمز خونی (قاب ۸۸، user@host با ۱۲۴، مسیر ۹۷، `$` با ۱۹۶).
* **IP زنده توی پرامپت** — اینترفیس و آدرس مسیر پیش‌فرض، کش ۳۰ ثانیه؛ وصل شی به VPN، فوری `tun0` و IP جدید میاد. با `xip` روشن/خاموش می‌شه.
* **`st`** — `S Y S T E M  S T A T U S`: کاربر، سیستم‌عامل، کرنل، آپتایم، شل، IP، CPU، رم، دیسک (با `XXX_BANNER_WAN=1` خروجی WAN هم میاد).
* **`xxx`** — ادای احترام: BAD VIBES FOREVER، R.I.P. Jahseh (۱۹۹۸ — ۲۰۱۸)، چیت‌شیت هک و یک تکه متن رندوم.
* **هم‌رنگی syntax highlighting** — دستورها، رشته‌ها، مسیرها و خطاها هم‌خانواده‌ی تم می‌شن؛ دستور غلط قرمز خونی می‌شه و کد خطا به‌شکل `⨯` قرمز سمت راست میاد.

<p align="center">
  <img src="docs/screenshots/xxxtentacion.png" alt="نشست پرامپت تم‌شده" width="440">&nbsp;
  <img src="docs/screenshots/xxx-status.png" alt="وضعیت سیستم" width="440">
</p>

**کلیدهای خاموش/روشن** (توی `~/.zshenv` یا قبل از بلوک تم): `XXX_BANNER_OFF=1`، `XXX_BANNER_SIZE=s|m|l`، `XXX_BANNER_QUOTES=0`، `XXX_BANNER_CMDS=0`، `XXX_BANNER_WAN=1`، `XXX_PROMPT_IP=0`.

## نصب

```bash
git clone https://github.com/pixel24-0/kali-zsh-toolkit.git
cd kali-zsh-toolkit
./install.sh                       # پروفایل standard + تم xxxtentacion
exec zsh                           # یا: chsh -s "$(command -v zsh)" و لاگین مجدد
```

نصاب از `~/.zshrc` قبلی بکاپ می‌گیره (`~/.zshrc.bak.<timestamp>`)، کیت رو در `~/.config/kali-zsh-toolkit/` کپی می‌کنه، یه لودر سبک در `~/.zshrc` می‌نویسه و همه‌ی اسکریپت‌ها رو در `~/.local/bin` لینک می‌کنه. تغییرات شخصی در `~/.zshrc.local` — آخر لود می‌شه و هیچ‌وقت دست نمی‌خوره. `./uninstall.sh` همه‌چیز رو برمی‌گردونه.

```bash
./install.sh --profile full --theme kali-default   # سلیقه‌ی خودت
./install.sh --dry-run                             # اول نقشه رو ببین
```

**پیش‌نیاز:** فقط zsh 5.x (`sudo apt install zsh`). اختیاری روی کالی (اگه باشه خودکار لود می‌شه): `zsh-syntax-highlighting`، `zsh-autosuggestions`، `command-not-found`.

## برای هک و امنیت بهینه شده

پروفایل `full` ماژول `zsh/config/35-pentest.zsh` رو لود می‌کنه — شورتکات‌های مستند‌شده دور **ابزارهای رسمی کالی** برای گردش‌کار استاندارد شناسایی/ارزیابی روی سیستمی که مجاز به تستش هستی:

| کمکی | دور چه ابزاریه |
|---|---|
| `nmapq <host>` / `nmapall <host>` | اسکن سریع `-sV -sC -T4` / اسکن SYN همه‌ی پورت‌ها |
| `gobdir <url> [wl]` | جستجوی پوشه‌های مخفی با gobuster و وردلیست درست |
| `enumdns <domain>`، `hdr <url>` | dnsrecon / بازبینی هدرهای پاسخ |
| `listening`، `mywan`، `hosts-add` | بازبینی سوکت‌ها، IP عمومی، نگاشت hostname آزمایشگاه |
| `mon-start` / `mon-stop` | مود مانیتور aircrack-ng |
| `pentest-help` | چیت‌شیت، همیشه یک دستور فاصله داره |

هیچ ابزاری اینجا حمل نمی‌شه و هیچ حمله‌ای ساخته نمی‌شه — فقط بخش خسته‌کننده‌ی گردش‌کار استاندارد رو خودکار می‌کنه و دقیقاً می‌گه چی اجرا می‌کنه.

## سه پروفایل

| پروفایل | چی لود می‌شه | برای |
|---|---|---|
| `minimal` | تاریخچه، ناوبری، پرامپت | سیستم‌های کم‌قدرت، کانتینر |
| `standard` (پیش‌فرض) | + aliasها، توابع کمکی، کامپلیشن | روزمره |
| `full` | + اصلاح املا، شورتکات‌های پنتست، همه‌ی رنگ‌ها | لب کالی اختصاصی |

## پنج تم دیگر

کنار تم اصلی: `kali-default` (ظاهر خود کالی)، `poison-tree`، `agnoster-lite`، `minimal`، `dual-info` — با `set-zsh-theme <name>` عوض کن، با `list-themes` ببین. گالری در [`docs/themes.md`](docs/themes.md).

## هفت اسکریپت که واقعاً کار می‌کنن

| اسکریپت | کارش | ایمنی |
|---|---|---|
| `sysinfo` | داشبورد رنگی: سیستم‌عامل، کرنل، CPU، نمودار رم/دیسک، گیت‌وی، IP، پردازه‌های پرمصرف | فقط‌خواندنی، آفلاین |
| `netinfo` | کارت‌ها، گیت‌وی، DNS، IP عمومی، پورت‌های شنونده | فقط‌خواندنی |
| `update` | آپدیت apt → لیست → تأیید → full-upgrade → autoremove → لاگ | قبل از اقدام می‌پرسه |
| `cleanup` | کش apt، ژورنال، thumbnail، کش pip — با تخمین حجم | **پیش‌فرض dry-run**، اجرا با `--apply` |
| `backup` | بکاپ چرخشی کانفیگ + مانیفست لیست بسته‌ها | ۵ نسخه‌ی آخر، هرگز `~/.ssh` رو لمس نمی‌کنه |
| `sec-setup` | نصب **متاپکیج‌های رسمی کالی** گروه‌به‌گروه + چک‌لیست ufw/fail2ban | فقط بسته‌های رسمی، اول تأیید |
| `menu` | منوی متنی همه‌ی موارد بالا | همین اسکریپت‌ها رو اجرا می‌کنه |

توابع شل: `mkcd`، `extract`، `up n`، `myip`، `ports`، `serve`، `weather`، `psgrep`، `backup-file`، `colors`، `zhelp` — برگه‌ی تقلب: `zhelp`.

## بهبودها نسبت به rc خود کالی

rc اصلی هرجا مهمه دست‌نخورده موند (پرامپت، تم، کی‌بایندینگ‌ها، zstyleها). کیت ساختار و رفع نقطه‌ضعف‌ها رو اضافه می‌کنه:

* **تاریخچه ۱٬۰۰۰ → ۱۰۰٬۰۰۰** ورودی، با حفظ `hist_expire_dups_first` و `hist_verify` خود کالی
* کانفیگ ماژولار (`00-paths` تا `99-prompt`) به‌جای یک فایل یک‌تکه، با سه پروفایل بارگذاری
* کش کامپلیشن (حداکثر روزی یک بار rebuild) — استارت‌آپ سریع‌تر از `compinit` خام
* هفت اسکریپت سیستم با پیش‌فرض dry-run، به‌اضافه‌ی ۵۷ تست آفلاین و CI روی Ubuntu 22.04/24.04
* نصاب تک‌دستوری با بکاپ خودکار و مسیر پاک‌سازی تمیز

## ساختار

```text
kali-zsh-toolkit/
├── install.sh / uninstall.sh     نصاب تک‌دستوری با پروفایل‌ها
├── zsh/
│   ├── zshrc                     لودر ماژولار با پشتیبانی پروفایل
│   ├── highlight-base.zsh        استایل‌های syntax-highlight خود کالی
│   ├── config/                   paths، options، aliases، pentest (full)،
│   │                             keybindings، completions، plugins، prompt
│   └── themes/                   xxxtentacion (اصلی) + ۵ تم دیگر
├── scripts/                      sysinfo، netinfo، update، cleanup،
│                                 backup، sec-setup، menu
├── tests/run_tests.sh            bash -n + zsh -n + ShellCheck + عملکردی
└── .github/workflows/ci.yml      CI روی Ubuntu 22.04 و 24.04
```

## تست‌شده روی

* **CI** کل مجموعه رو روی Ubuntu 22.04 و 24.04 اجرا می‌کنه: `bash -n`، `zsh -n` روی همه‌ی کانفیگ‌ها و تم‌ها (شامل تمی که از rc اصلی اومده)، ShellCheck روی همه‌ی اسکریپت‌ها، تست عملکردی در HOME ایزوله، اجرای واقعی `install.sh` و تست دود.
* **طراحی‌شده برای** Kali Linux (rolling)، Debian 12/13 و Ubuntu 22.04+.

## پرسش‌های پرتکرار

**جای `.zshrc` فعلی کالی‌ام رو می‌گیره؟** دقیقاً برای همینه: تم و رفتار rc خودت به‌شکل دست‌نخورده به‌عنوان تم پیش‌فرض حفظ شده و بقیه دورش ماژول شده. نصاب هم از فایل فعلیت بکاپ می‌گیره.

**sec-setup ابزار هک حمل می‌کنه؟** نه — فقط متاپکیج‌های رسمی کالی رو از مخازن خود کالی نصب می‌کنه و چک‌لیست سخت‌سازی چاپ می‌کنه.

**root؟** نصب و اجرا به root نیاز نداره؛ دو اسکریپتی که به بسته‌های سیستمی می‌رسن در صورت وجود از `sudo` استفاده می‌کنن و در غیر این صورت می‌گن چه دستوری بزنی.

## مجوز

MIT — [LICENSE](LICENSE). نویسنده: Farbod ([@pixel24-0](https://github.com/pixel24-0)).
