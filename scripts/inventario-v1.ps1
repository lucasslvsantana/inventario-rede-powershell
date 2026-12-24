# Inventario V1 - Coleta local no DC-CORPORATIVO
$so = Get-CimInstance -ClassName Win32_OperatingSystem
$disco = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='C:'"

$relatorio = [PSCustomObject]@{
    DataColeta   = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    Computador   = $so.CSName
    Sistema      = $so.Caption
    DiscoC_Livre = "$([math]::Round($disco.FreeSpace / 1GB, 2)) GB"
    DiscoC_Total = "$([math]::Round($disco.Size / 1GB, 2)) GB"
}

# Garante que a pasta output existe e exporta o CSV
New-Item -ItemType Directory -Path ".\output" -Force | Out-Null
$relatorio | Export-Csv -Path ".\output\inventario.csv" -NoTypeInformation -Encoding UTF8 -Delimiter ";"

Write-Host "Inventario gerado em .\output\inventario.csv" -ForegroundColor Green
