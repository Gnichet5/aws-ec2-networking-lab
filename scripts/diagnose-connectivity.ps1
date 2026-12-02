[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$TargetHost,

    [int]$Port = 80,
    [int]$TimeoutMs = 4000
)

$client = [System.Net.Sockets.TcpClient]::new()
try {
    $iar = $client.BeginConnect($TargetHost, $Port, $null, $null)
    $ok = $iar.AsyncWaitHandle.WaitOne($TimeoutMs, $false)
    if (-not $ok) {
        Write-Host "RESULT: Connection TIMED OUT (${TargetHost}:${Port}). Check Route Table, IGW, Security Group, or NACL."
        exit 2
    }
    $client.EndConnect($iar)
    Write-Host "RESULT: TCP connection SUCCEEDED (${TargetHost}:${Port}). Testing HTTP..."
    $resp = Invoke-WebRequest -Uri "http://${TargetHost}:${Port}/" -TimeoutSec 5 -UseBasicParsing
    Write-Host "HTTP Status: $($resp.StatusCode)"
} catch [System.Net.Sockets.SocketException] {
    Write-Host "RESULT: Connection REFUSED (${TargetHost}:${Port}). Network reached host, but httpd is not listening."
    exit 1
} finally {
    $client.Dispose()
}
