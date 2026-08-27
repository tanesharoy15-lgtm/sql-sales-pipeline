# SQL Sales Pipeline Project

This is a mini data project I built while learning SQL. Instead of doing a basic Kaggle notebook, I wanted to build something closer to what a real company's data pipeline looks like — where a report runs automatically every day, and if something breaks, someone gets notified.

## What this project does

1. Takes a real sales dataset (Superstore dataset) and loads it into SQL Server.
2. Runs a set of business queries on it — total sales, city-wise sales, top products, top customers, etc.
3. The dataset has some intentional "dirty" data mixed in (missing values, text like "N/A" where a number should be) — just like real company data usually is.
4. The report runs automatically every day using Windows Task Scheduler (this is the same idea as a "cron job" on Linux).
5. If any query fails while running, the system automatically sends me an email alert so I know something went wrong — instead of me having to check manually every day.

## Why I built it this way

A lot of beginner projects just load clean data and run a few SELECT queries. But real company data is never fully clean, and real pipelines don't run themselves manually — someone (or something) has to trigger them and watch for failures. I wanted my project to actually show that, not just skip past it.

## Files in this repository

| File | What it's for |
|---|---|
| `daily_report.sql` | All the SQL queries — sales overview, city/region insights, product insights, customer insights, shipping insights, and data quality checks |
| `run_report.bat` | Runs the SQL file using `sqlcmd` and saves the result into a log file |
| `run_report_with_alert.bat` | Same as above, but also checks the log for errors and triggers an email if something failed |
| `send_alert.example.ps1` | A template for the email alert script (the real one with my password is not uploaded here — see note below) |
| `.gitignore` | Tells Git to not upload sensitive files (like my real email password) or log files |

## How the data was made

The original dataset is the well-known "Sample Superstore" sales dataset (orders, customers, products, cities, sales, profit, etc.). I intentionally added some data quality problems into a copy of it to simulate real-world messiness:
- Some `Sales` and `Discount` values replaced with the text `"N/A"` instead of a number
- Some missing `City` values
- A few duplicate order rows
- A few negative `Quantity` values (simulating returns)

This way, when I run normal SQL queries on it, some of them behave in interesting/broken ways — which is the whole point of the project.

## How the automation works

```
Windows Task Scheduler (runs daily at a set time)
        ↓
run_report_with_alert.bat
        ↓
Runs daily_report.sql using sqlcmd
        ↓
Saves result in output_log.txt
        ↓
Checks output_log.txt for the word "Error"
        ↓
If found → runs send_alert.ps1 → sends me an email
If not found → does nothing, everything is fine
```

## A note about the password file

`send_alert.ps1` is the real script that sends the email — it contains my Gmail app password, so I did NOT upload it here (it's excluded using `.gitignore`). Instead, I uploaded `send_alert.example.ps1`, which is the same script but with placeholder text instead of real credentials, so anyone can see how it works without me exposing my password.

## Some sample insights I found

- A few cities had ALL their sales values as "N/A" — meaning their sales total came out as blank instead of a number. This was a good example of how bad data can quietly hide real numbers if you don't check for it.
- The "Tables" sub-category was actually losing money overall, even though its total sales looked fine — the discounts being given were too high.
- Some cities that had high total sales were still not making a real profit.

## What I learned

- How to import messy real-world-style data into SQL Server and handle the errors it causes (using `TRY_CAST` / `TRY_CONVERT` instead of letting queries crash)
- How to automate a task on Windows using Task Scheduler + a `.bat` file (basically Windows' version of a cron job)
- How to add a simple alert system using PowerShell so failures don't go unnoticed
- How to keep sensitive information (like passwords) out of a GitHub repo using `.gitignore`

## Tools used
- SQL Server (Express edition) + SSMS
- Windows Task Scheduler
- PowerShell (for sending email alerts)
- Git & GitHub
