# Insomnia colors for PowerShell 7
# Add this to your $PROFILE (open it with: code $PROFILE)

$e = [char]27

# Input highlighting (PSReadLine)
Set-PSReadLineOption -Colors @{
    Command   = "$e[38;2;140;199;243m"   # blue
    Keyword   = "$e[38;2;140;199;243m"   # blue
    Parameter = "$e[38;2;126;126;126m"   # grey
    Operator  = "$e[38;2;160;212;255m"   # light blue
    String    = "$e[38;2;199;146;234m"   # purple
    Number    = "$e[38;2;143;212;196m"   # mint
    Variable  = "$e[38;2;245;245;245m"   # white
    Type      = "$e[38;2;200;232;255m"   # pale blue
    Member    = "$e[38;2;224;224;224m"   # light grey
    Comment   = "$e[3;38;2;126;126;126m" # grey italic
}

# File listing colors (ls / Get-ChildItem)
$PSStyle.FileInfo.Directory = "$e[1;38;2;140;199;243m"   # bold blue
foreach ($ext in '.ps1', '.psm1', '.psd1') {
    $PSStyle.FileInfo.Extension[$ext] = "$e[38;2;143;212;196m"   # mint
}
