# Linux Mirror Ranker (IRAN,Global) / رتبه‌بندی مخازن لینوکس (ایران،جهان)

[English](#-english) | [فارسی](#-فارسی)

---

## 🇬🇧 English

### Overview

**Linux Mirror Ranker** is a lightweight Bash script designed to test and rank Linux distribution mirrors based on their download speed and latency. It helps users find the fastest and most reliable mirror for their specific location and network connection.

### Features

- Support for multiple distributions: **Ubuntu**, **Debian**, **Alpine**, **CentOS**, **Fedora**, and **Arch Linux**.
- Measures **Latency** (response time) and **Download Speed**.
- Sorts results automatically from fastest to slowest.
- easy-to-use interactive menu.
- Customizable mirror lists using text files.

### Prerequisites

Ensure you have the following installed on your system (usually pre-installed on most Linux distros):

- `bash`
- `curl`
- `awk`

### Installation

1. Clone the repository or download the script:

   ```bash
   git clone https://github.com/aminnez/linux-mirror-ranker.git
   cd linux-mirror-ranker
   ```

2. Make the script executable:

   ```bash
   chmod +x rank_mirrors.sh
   ```

### Usage

1. Run the script:

   ```bash
   ./rank_mirrors.sh
   ```

2. Select your Linux distribution from the menu (e.g., type `1` for Ubuntu).
3. The script will test each mirror in the corresponding list and display the results sorted by speed.

### Customizing Mirrors

To add or remove mirrors, simply edit the corresponding text file for your distribution:

- `mirrors_Ubuntu.txt`
- `mirrors_Debian.txt`
- `mirrors_Alpine.txt`
- etc.

Add one mirror URL per line. Lines starting with `#` are ignored.

### About Developer

Developed by **Amin Nezampour**

- Website: [aminnez.com](https://aminnez.com)
- Persian Website: [fa.aminnez.com](https://fa.aminnez.com)

## License

This project is licensed under the MIT License - see the [LICENSE](./LICENSE) file for details.

---

## 🇮🇷 فارسی

### معرفی

**Linux Mirror Ranker** اسکریپتی سبک و کاربردی به زبان Bash است که برای تست و رتبه‌بندی مخازن (Mirror) سیستم‌عامل‌های لینوکس طراحی شده است. این ابزار با اندازه‌گیری سرعت دانلود و تأخیر (Latency)، به شما کمک می‌کند تا سریع‌ترین و پایدارترین مخزن را برای اینترنت خود پیدا کنید.

### ویژگی‌ها

- پشتیبانی از توزیع‌های مختلف: **Ubuntu**, **Debian**, **Alpine**, **CentOS**, **Fedora**, و **Arch Linux**.
- اندازه‌گیری **تأخیر** (Latency) و **سرعت دانلود**.
- مرتب‌سازی خودکار نتایج از سریع‌ترین به کندترین.
- منوی تعاملی و استفاده آسان.
- قابلیت ویرایش لیست مخازن از طریق فایل‌های متنی ساده.

### پیش‌نیازها

مطمئن شوید که ابزارهای زیر روی سیستم شما نصب باشند (معمولاً به‌صورت پیش‌فرض نصب هستند):

- `bash`
- `curl`
- `awk`

### نصب

۱. مخزن را کلون کنید یا اسکریپت را دانلود نمایید:

   ```bash
   git clone https://github.com/aminnez/linux-mirror-ranker.git
   cd linux-mirror-ranker
   ```

۲. مجوز اجرایی به اسکریپت بدهید:

   ```bash
   chmod +x rank_mirrors.sh
   ```

### نحوه استفاده

۱. اسکریپت را اجرا کنید:

   ```bash
   ./rank_mirrors.sh
   ```

۲. توزیع لینوکس مورد نظر خود را از منو انتخاب کنید (مثلاً برای اوبونتو عدد `1` را وارد کنید).
۳. برنامه تمام مخازن موجود در لیست مربوطه را تست کرده و نتایج را بر اساس سرعت نمایش می‌دهد.

### ویرایش لیست مخازن

برای اضافه یا حذف کردن مخازن، کافیست فایل متنی مربوط به توزیع خود را ویرایش کنید:

- `mirrors_Ubuntu.txt`
- `mirrors_Debian.txt`
- `mirrors_Alpine.txt`
- و غیره.

در هر خط تنها یک آدرس URL وارد کنید. خطوطی که با `#` شروع شوند نادیده گرفته می‌شوند.

### درباره توسعه‌دهنده

توسعه‌دهنده: **امین نظام‌پور**

- وب‌سایت: [aminnez.com](https://aminnez.com)
- وب‌سایت فارسی: [fa.aminnez.com](https://fa.aminnez.com)

## مجوز

این پروژه تحت مجوز ام‌آی‌تی منتشر شده است - برای جزئیات بیشتر به فایل [مجوز](./LICENSE) مراجعه کنید.
