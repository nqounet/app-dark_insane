use Redis;
use Test::More;
use Test::Requires qw(Test::RedisServer);


my $redis_server;
eval { $redis_server = Test::RedisServer->new; } or plan skip_all => 'redis-server is required to this test';

my $redis = Redis->new($redis_server->connect_info);

is $redis->ping, 'PONG', 'ping pong ok';

done_testing;
