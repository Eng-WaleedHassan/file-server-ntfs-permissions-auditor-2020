# Export NTFS ACL matrix up to 2 folder levels deep
param([string]$RootPath='D:\Shares', [string]$OutCsv='.\ntfs-audit.csv')
Get-ChildItem -Path $RootPath -Directory -Depth 2 | ForEach-Object {
  $dir=$_.FullName; (Get-Acl $dir).Access | ForEach-Object {
    [PSCustomObject]@{ Folder=$dir; Identity=$_.IdentityReference; Rights=$_.FileSystemRights; Inherited=$_.IsInherited }
  }
} | Export-Csv $OutCsv -NoTypeInformation -Encoding UTF8
