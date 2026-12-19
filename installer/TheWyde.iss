; Inno Setup script, built by the CI workflow (see .github/workflows/build.yml)
[Setup]
AppId={{7B15E6A3-D2F8-4C91-A0B4-5E83F1C97D26}
AppName=TheWyde
AppVersion=0.1.0
AppPublisher=uFx
DefaultDirName={autopf}\TheWyde
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=installer\Output
OutputBaseFilename=TheWyde-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin

[Types]
Name: "full"; Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin"; Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[Files]
Source: "dist\VST3\TheWyde.vst3\*"; DestDir: "{commoncf64}\VST3\TheWyde.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "dist\Standalone\TheWyde.exe"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist; Components: standalone

[Icons]
Name: "{autoprograms}\TheWyde"; Filename: "{app}\TheWyde.exe"; Components: standalone
