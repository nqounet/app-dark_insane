{
    connect_info => [
        qq{dbi:mysql:database=$ENV{WERCKER_MYSQL_DATABASE}:$ENV{WERCKER_MYSQL_HOST}:$ENV{WERCKER_MYSQL_PORT}},
        $ENV{WERCKER_MYSQL_USERNAME},
        $ENV{WERCKER_MYSQL_PASSWORD},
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
        server => $ENV{WERCKER_REDIS_URL},
        debug  => 0
    },
};
