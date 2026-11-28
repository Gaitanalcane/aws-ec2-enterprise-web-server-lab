# AWS EC2 Enterprise Lab - Validation Evidence

## 1. Environment

- AWS Region: us-east-1
- Operating System: Amazon Linux 2023
- Instance Type: t3.micro
- Root EBS Volume: 8 GiB gp3, encrypted

## 2. Operating System Validation

Command: uname -a

Results:
- Amazon Linux 2023
- Linux kernel 6.12
- Architecture: x86_64

## 3. Apache Service Validation

Command: sudo systemctl status httpd --no-pager

Results:
- Service state: active (running)
- Service enabled at startup: yes


## 4. HTTP Validation

Command: curl -I http://localhost

Results:
- HTTP response: 200 OK
- Apache HTTP Server responded successfully.

## 5. Storage Validation

Command: df -h

Results:
- Root filesystem: 8 GiB
- Used: approximately 1.8 GiB
- Available: approximately 6.2 GiB
- Usage: approximately 22%


## 6. Memory and CPU Inspection

Commands:
- free -h
- top -b -n 1

Observed results:
- Available memory: approximately 628 MiB
- CPU idle: approximately 96.8%
- Swap: 0 bytes configured

These measurements represent a single inspection session.
## 7. Process Inspection

Command: ps aux --sort=-%mem

Results:
- System processes inspected.
- Apache processes identified.
- No abnormal CPU or memory consumption observed during inspection.





## 8. Apache Log Inspection

Commands:
- sudo tail -n 10 /var/log/httpd/access_log
- sudo tail -n 10 /var/log/httpd/error_log

Results:
- Access log inspected.
- Error log inspected.
- Apache startup notices observed.
- An unusual TLS-looking request was sent to the HTTP port and returned HTTP 400.
- This observation alone does not establish malicious activity.

## 9. Security Validation

- SSH inbound access restricted to administrator IP /32.
- HTTP inbound access allowed on TCP port 80.
- IMDSv2 required.
- EBS encryption enabled.
- No unrestricted SSH rule configured.

## 10. Evidence Limitations

This report summarizes checks performed during one lab session.

It is not a complete security audit or a production readiness assessment.

Screenshots of the browser test page and terminal validation can be added to this directory.
