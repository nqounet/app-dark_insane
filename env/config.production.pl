{
    hypnotoad => {    # production only
        accepts            => 1000,
        backlog            => 10,
        clients            => 10,
        graceful_timeout   => 20,
        heartbeat_interval => 5,
        heartbeat_timeout  => 20,
        listen             => [qq{http://*:$ENV{PORT}}],
        proxy              => 1,
        requests           => 25,
        upgrade_timeout    => 60,
        workers            => 4,
    },
    connect_info => [
        "dbi:mysql:database=heroku_5b7c64f4b6e575c:us-cdbr-iron-east-02.cleardb.net:3306",
        'b7e5915e998fc5',
        '2d337794',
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
        server => $ENV{REDISTOGO_URL},
        debug  => 0
    },
};
