Bash scripts 
A collection of simple Bash scripts for system administration and automation.

1.backup.sh
Creates compressed.tar.gz backups of specified directories.
Archive names include the directory name and the current date and time.
Usage 
./backup.sh <BACKUP_DIR> <DIR_1> [DIR_2 ...]
Example 
./backup.sh ./backups ./Documents ./Projects 

2.disk_check.sh
Checks disk partition usage and displays a warning when usage exceeds 80%.
Usage 
./disk_check.sh
Requirements

- Linux
- Bash
- tar
- df

Syntax Check

bash -n backup.sh
bash -n disk_check.sh

Features

- Automated directory backups
- Date and time in archive filenames 
- Disk usage monitoring 
- Configurable usage threshold
- Command-line arguments 
- Bash loops and conditional statements

License

This project is created for educational purposes.
