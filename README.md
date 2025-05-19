# Windows Debloater

A lightweight PowerShell script to remove bloatware, disable unwanted features, and optimize Windows.

## Features

- Removes pre-installed bloatware applications
- Disables AI features (Copilot, AI Recall)
- Disables Game DVR
- Disables PrintScreen for Snipping Tool
- Disables Search Box Suggestions
- Sets File Explorer to open to "This PC" instead of "Quick Access"
- Applies Dark Mode
- Replaces Start Menu with a cleaner version (no pinned apps)

## Usage

Run the following command in an elevated PowerShell prompt:

```powershell
irm https://codeberg.org/shm0rt/Win-Debloater/raw/branch/main/autorun.ps1 | iex
```

## Requirements

- Windows 11
- PowerShell 5.1 or later
- WinGet package manager
- Administrative privileges

## What it does

1. Removes bloatware apps listed in `CustomAppsList` using both WinGet and AppxPackage methods
2. Applies registry tweaks to disable unwanted features and improve usability
3. Replaces the Start Menu with a clean, minimal version without sponsored apps

## Customization

Edit the `CustomAppsList` file to modify which applications get removed.
