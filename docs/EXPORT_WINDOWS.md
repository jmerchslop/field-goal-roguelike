# Export Overtime 2000 for Windows

These steps make a Windows `.exe` you can share.

1. Open the project in Godot 4.7.
2. One time only: Editor > Manage Export Templates, then Download and Install. The templates must match 4.7.
3. Project > Export, pick `Windows Desktop`, click Export Project, leave Export With Debug off, and save as `export/Overtime2000.exe`.
4. Share or upload the whole `export` folder. `Overtime2000.exe` needs `Overtime2000.pck` next to it.
5. To change the version text, edit `BUILD_LABEL`. To set the feedback link, edit `FEEDBACK_FORM_URL`. Both are in `scripts/KickConstants.gd`.
6. The app icon is set to the Overtime 2000 icon in Project Settings and in the Windows Desktop export preset. Leave it as it is.
