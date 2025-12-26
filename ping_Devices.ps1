$devices = Import-Csv "C:\Temp\Ofc-16\devices.csv"

$result = foreach ($device in $devices) {

    $ping = Test-Connection -ComputerName $device.ComputerName -Count 1 -Quiet -ErrorAction SilentlyContinue

    [PSCustomObject]@{
        ComputerName = $device.ComputerName
        Status       = if ($ping) { "Pingable" } else { "Unreachable" }
    }
}

$result | Format-Table -AutoSize

#Note : while uploading the device.csv file, ensure it has a header named 'ComputerName' with the list of device names.
