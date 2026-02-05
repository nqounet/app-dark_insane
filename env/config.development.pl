{
    connect_info => [
        "dbi:mysql:database=dark_insane:127.0.0.1:3306",
        'dark_insane',
        'fqw43ZTGEf3txsw4fj0un9JojUlUol7j',
        {
            AutoCommit           => 1,
            PrintError           => 0,
            RaiseError           => 1,
            ShowErrorStatement   => 1,
            AutoInactiveDestroy  => 1,
            mysql_enable_utf8    => 1,
            mysql_auto_reconnect => 0,
        }
    ],
    redis_server => +{
        debug  => 1
    },
};
