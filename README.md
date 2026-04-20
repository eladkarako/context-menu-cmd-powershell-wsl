<img src="screenshot1.png" />


1. run `--_1_permissions.cmd` as administrator.  

it uses `PsExec64.exe` (https://learn.microsoft.com/en-us/sysinternals/downloads/psexec)  
to run as SYSTEM several `SetACL.exe` (https://helgeklein.com/setacl) commands.  
setting ownership of some registry keys from `TrustedInstaller` to `Administrators`.  

ignore any errors, as it tries to look for some entries that might not exists, to provide an extensive clean-up.

it will make those entries buggy.. so you must follow up removing all of them in the next step.  

2. run `--_2_cleanup.cmd` as administrator.  

it will (like normal admin, not SYSTEM) several reg import commands, removing all open in cmd, powershell, wsl entries.  

3. manually double click any of  

- `cmd_set.reg`
- `powershell_set.reg`
- `wsl_set.reg`

to recreate the entries.


notes:

- the context-menu entries are created, explicitly, to the current user.  
- they are created like normal registry keys, so you can edit then normally afterwards.  
- modification: I have added `--distribution Ubuntu` for `wsl` entry explicitly.  
- modification: I have added for each, an icon based on the exe (cmd, powershell, wsl).
- modification: I have removed (commented-out) `Extended` so plain right click will show the entries.  
- modification: I have removed (commented-out) `ShowBasedOnVelocityId` and `HideBasedOnVelocityId`, since sometimes they hide the entries.  

what YOU can do:  

- edit `set_...reg` files open them with a decent editor such as notepad++.  
- if you so wish, uncomment `Extended` lines, save, double click the file to apply it. it will make the entry only be shown when holding SHIFT.  
- manually change the lines `@="@shell32.dll,-8506"`, replacing `@shell32.dll,-8506` with your own text. in whatever language you want.
- change command lines, for example `@="wsl.exe --distribution Ubuntu --cd \"%V\""` you can re-remove `--distribution Ubuntu` or change the distribution name.  

