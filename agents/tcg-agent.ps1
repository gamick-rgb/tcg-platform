
$cpu = Get-CimInstance Win32_Processor
$os = Get-CimInstance Win32_OperatingSystem

$data = @{
computer = $env:COMPUTERNAME
cpuLoad = $cpu.LoadPercentage
ramFree = $os.FreePhysicalMemory
}

Invoke-RestMethod `
 -Uri "https://your-netlify-site.netlify.app/.netlify/functions/agentHeartbeat" `
 -Method POST `
 -Body ($data | ConvertTo-Json)
