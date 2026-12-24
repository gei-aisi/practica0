<?php
    $os = exec('. /etc/os-release && echo $NAME');
    $version = exec('. /etc/os-release && echo $VERSION');
    $id = trim(exec('uname -nmr'));
    $cpu = trim(exec('grep -m 1 "^model name" /proc/cpuinfo | cut -d ":" -f 2'));

    if (empty($cpu)) {
        $vendor = trim(exec('LC_ALL=C lscpu 2>/dev/null | grep "^Vendor ID:" | cut -d ":" -f 2'));
        $arch = trim(exec('uname -m'));
        $cpu = (!empty($vendor) && $vendor !== '-') ? "$vendor ARM Processor ($arch)" : "Generic ARM Processor ($arch)";
    }

    date_default_timezone_set('Europe/Madrid');
    $host_file = '/var/www/html/php/.host_id';
    $host_id = file_exists($host_file) ? trim(file_get_contents($host_file)) : 'N/A';
    $timestamp = file_exists('/etc/machine-id') ? date("D M d Y H:i:s \G\M\TO", filectime('/etc/machine-id')) : 'N/A';

    echo "<h4>$os $version $id</h4>\n";
    echo "<h4>$cpu</h4>\n";
    echo "<h4>$timestamp ($host_id)</h4>\n";
    include 'db-get-data.php' ;
?>
