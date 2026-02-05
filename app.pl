#!/usr/bin/env perl
use utf8;
use strict;
use warnings;
use Proclet;
use Furl;
require EV;
require IO::Socket::Socks;
require IO::Socket::SSL;


system q{vendor/bin/carton exec -- tools/migration.pl};

my $proclet = Proclet->new;
$proclet->service(
    code => ['vendor/bin/carton exec -- hypnotoad -f script/app'],
    tag  => 'web'
);
$proclet->run;
