# Active Directory Management Scripts

A PowerShell tool to export all Active Directory users and groups to CSV files.

## Features
- Export all AD users with DisplayName, SamAccountName, Email, and Enabled status
- Export all AD groups with Name, Scope, and Description
- Quick reference for IT administrators and helpdesk staff

## Requirements
- Windows with RSAT / Active Directory PowerShell module installed
- Access to an Active Directory domain

## How to Run
Open PowerShell as Administrator and navigate to the folder:

```powershell
cd "C:\path\to\AD-Management-Scripts"
.\export_AD_users.ps1