# bash_scripts

## automate.sh Scheduling with cron

`scripts/automate.sh` runs automatically every day at 9:00 AM through a cron job. It moves PDFs and images (`.pdf`, `.png`, `.jpg`, `.jpeg`) from `~/Downloads` into `~/Documents/pdfs&imgs`.

Crontab entry:

    0 9 * * * /home/bradyn/Documents/bash_scripts/scripts/automate.sh >> /home/bradyn/automate.log 2>&1

Output is appended to `~/automate.log`. The job only runs while the computer is on.

To edit the schedule, run `crontab -e`. To view it, run `crontab -l`.