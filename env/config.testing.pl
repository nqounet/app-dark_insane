{
    connect_info => [
        $ENV{TEST_DSN},
        '',
        '',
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
    redis_server => +{},
};
