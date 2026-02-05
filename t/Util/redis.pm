package t::Util::redis;
use strict;
use Test::More;
use Test::RedisServer;
use Path::Tiny qw(path tempdir);

use Data::Printer {deparse => 1};


# グローバルにしておくとテスト中は有効になる
my $REDIS;

sub load {
    diag "Checking for explicit REDIS_SERVER";

    if ($ENV{REDIS_SERVER}) {
        diag "REDIS_SERVER explicitly set.";
        return;
    }

    $REDIS = Test::RedisServer->new(
        auto_start => 0,
        tmpdir     => tempdir(),
    );
    $ENV{REDIS_SERVER} = $REDIS->connect_info;
    $REDIS->start;
}

1;
