use utf8;
use strict;
use warnings;
use Test::More 0.98;
use File::Find;


find {
    wanted => sub {
        return unless /\.pm\z/;
        my $class = substr $_, length($File::Find::topdir) + 1;
        $class =~ s/\.pm\z//ms;
        $class =~ s!/!::!msg;
        use_ok $class;
    },
    no_chdir => 1,
  },
  'lib';

done_testing;
