# AD-HomeLab-FleetOps

Active Directory Home Lab (Windows Server 2022 on Hyper-V) and PowerShell automation suite for user lifecycle management (Onboarding/Offboarding) and remote fleet execution via WinRM.

## Lab Environment
- **Hypervisor**: Windows 11 Pro Hyper-V (`Internal` switch: `LabSwitch`, subnet `192.168.50.0/24`)
- **Domain**: `ybhlab.local`
- **DC01 (`192.168.50.10`)**: Active Directory Domain Controller + DNS

## Roadmap
- [x] Domain Controller (`DC01`) & isolated Hyper-V lab network setup
- [x] Idempotent OU & Security Group structure script (`scripts/Setup-ADStructure.ps1`)
- [ ] CSV-driven user Onboarding automation (`scripts/Invoke-ADOnboarding.ps1`)
- [ ] User Offboarding automation (`scripts/Invoke-ADOffboarding.ps1`)
- [ ] Second domain-joined host (`SRV02`) & WinRM remote `WinOps-Toolkit` fleet push