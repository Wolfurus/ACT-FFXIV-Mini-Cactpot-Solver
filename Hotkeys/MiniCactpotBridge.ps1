# Mini Cactpot local hotkey bridge. PowerShell 5.1+, loopback only.
# No admin rights, no external traffic, no game process access.
$ErrorActionPreference = 'Stop'
$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 18764)
$listener.Start()
$events = [System.Collections.Generic.List[object]]::new()
$sequence = 0
$running = $true
$utf8 = [System.Text.UTF8Encoding]::new($false)
try {
  while ($running) {
    $client = $listener.AcceptTcpClient()
    try {
      $client.ReceiveTimeout = 1500
      $client.SendTimeout = 1500
      $stream = $client.GetStream()
      $reader = [System.IO.StreamReader]::new($stream, $utf8, $false, 1024, $true)
      $requestLine = $reader.ReadLine()
      if (-not $requestLine) { continue }
      # Consume headers; request bodies are not used.
      while ($true) {
        $header = $reader.ReadLine()
        if ($null -eq $header -or $header -eq '') { break }
      }
      $target = $requestLine.Split(' ')[1]
      $uri = [Uri]::new('http://127.0.0.1:18764' + $target)
      $route = $uri.AbsolutePath
      $argsMap = @{}
      foreach ($p in $uri.Query.TrimStart('?').Split('&')) {
        $kv = $p.Split('=', 2)
        if ($kv.Count -eq 2) {
          $argsMap[[Uri]::UnescapeDataString($kv[0])] = [Uri]::UnescapeDataString($kv[1])
        }
      }
      $response = '{"ok":true}'
      switch ($route) {
        '/health' { }
        '/send' {
          $cmd = [string]$argsMap['cmd']
          $allowed = @('digit','reset','undo','minimize')
          if ($allowed -contains $cmd) {
            $number = 0
            if ($cmd -ne 'digit' -or ([int]::TryParse([string]$argsMap['value'], [ref]$number) -and $number -ge 1 -and $number -le 9)) {
              $sequence++
              $events.Add(@{ seq = $sequence; cmd = $cmd; value = $number })
              while ($events.Count -gt 100) { $events.RemoveAt(0) }
            }
          }
        }
        '/events' {
          $after = 0
          [void][int]::TryParse([string]$argsMap['after'], [ref]$after)
          $pending = @($events | Where-Object { $_.seq -gt $after })
          $response = ConvertTo-Json -Compress -Depth 4 -InputObject @{ events = $pending; seq = $sequence }
        }
        '/quit' { $running = $false }
        default { $response = '{"ok":false}' }
      }
      $bytes = $utf8.GetBytes($response)
      $headers = "HTTP/1.1 200 OK`r`nContent-Type: application/json; charset=utf-8`r`nAccess-Control-Allow-Origin: *`r`nCache-Control: no-store`r`nConnection: close`r`nContent-Length: $($bytes.Length)`r`n`r`n"
      $headBytes = $utf8.GetBytes($headers)
      $stream.Write($headBytes, 0, $headBytes.Length)
      $stream.Write($bytes, 0, $bytes.Length)
      $stream.Flush()
    } catch { } finally {
      if ($reader) { $reader.Dispose(); $reader = $null }
      $client.Dispose()
    }
  }
} finally { $listener.Stop() }
