use utf8;
use strict;
use warnings;
use Test::More 0.98;
use File::Find;
use Test::Requires qw(Test::RedisServer);


find {
    wanted => sub {
        return unless /\.pm\z/;
        my $class = $_;
        $class =~ s/\.pm\z//ms;
        $class =~ s!/!::!msg;
        use_ok $class;
    },
    no_chdir => 1,
  },
  't';

done_testing;
