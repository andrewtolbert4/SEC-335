param($network, $server)

1..254 | ForEach-Object {
    $ip = "$network.$_"
    $result = Resolve-DnsName -Name $ip -Server $server -DnsOnly -ErrorAction Ignore
    if ($result) {
        Write-Host "$ip $($result.NameHost)"

        }
}