# AWS CloudWatch Billing Alarm Investigation

## 1. Project Overview

This investigation validates an AWS billing monitoring system using Amazon CloudWatch and Amazon SNS.

**Objective:** Receive an email notification when estimated AWS charges exceed $10 USD.

## 2. Monitoring Architecture

AWS Billing  
→ CloudWatch Metric: EstimatedCharges  
→ CloudWatch Alarm: billingAlarm  
→ Amazon SNS Topic: billingalarm  
→ Email Notification

## 3. Initial Problem

The CloudWatch alarm was initially in the following state:

- Alarm name: billingAlarm
- Metric namespace: AWS/Billing
- Metric name: EstimatedCharges
- Currency: USD
- Threshold: $10
- Evaluation period: 6 hours
- Initial state: INSUFFICIENT_DATA

CloudWatch returned no datapoints for the billing metric.

## 4. Root Cause

The AWS Billing preference **Receive CloudWatch billing alerts** was disabled.

As a result, AWS billing metrics were not being published to CloudWatch.

## 5. Troubleshooting Process

### Step 1: Verify the CloudWatch alarm

```powershell
aws cloudwatch describe-alarms --profile cloud-admin --region us-east-1 --alarm-names billingAlarm
```

### Step 2: Verify the SNS subscription

```powershell
aws sns get-subscription-attributes --profile cloud-admin --region us-east-1 --subscription-arn "<SNS_SUBSCRIPTION_ARN>"
```

The subscription was confirmed:

- Protocol: email
- PendingConfirmation: false

### Step 3: Enable billing metrics

Enabled **Receive CloudWatch billing alerts** in AWS Billing preferences.

### Step 4: Verify billing metric data

```powershell
aws cloudwatch get-metric-statistics --profile cloud-admin --region us-east-1 --namespace AWS/Billing --metric-name EstimatedCharges --dimensions Name=Currency,Value=USD --start-time "2026-11-26T00:00:00Z" --end-time "2026-11-29T00:00:00Z" --period 21600 --statistics Maximum
```

CloudWatch returned a datapoint:

- Estimated charges: $0.33
- Timestamp: 2026-11-28T00:00:00Z

### Step 5: Validate the alarm state

```powershell
aws cloudwatch describe-alarms --profile cloud-admin --region us-east-1 --alarm-names billingAlarm --query "MetricAlarms[0].[AlarmName,StateValue,StateReason,Threshold]" --output table
```

Final alarm state:

- Alarm name: billingAlarm
- State: OK
- Threshold: $10 USD
- Evaluated datapoint: $0.33 USD

## 6. Final Result

The billing metric is now available in CloudWatch.

The alarm successfully transitioned from INSUFFICIENT_DATA to OK because the estimated charges were below the configured threshold.

The SNS email subscription is confirmed.

## 7. Cost and Security Considerations

- The alarm is a notification mechanism, not a spending limit.
- AWS charges may continue even after an alarm is triggered.
- Billing metrics may be delayed.
- The EC2 lab instance was stopped after testing.
- The encrypted 8 GiB gp3 EBS volume remains attached and may continue to incur storage charges.
- No credentials, private keys, personal email addresses, or account identifiers are included in this report.

## 8. Skills Demonstrated

- AWS CloudWatch monitoring
- AWS Billing metrics
- Amazon SNS email notifications
- AWS CLI troubleshooting
- Root cause analysis
- Cloud cost awareness
- Technical documentation
