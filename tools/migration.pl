#!/usr/bin/env perl
use lib 'lib';
use Mojolicious::Lite;
use GitDDL::Migrator;
use Path::Tiny qw(path);

use Data::Printer {deparse => 1};


my $app = app;

# config
my $config = $app->plugin(Config => +{file => '../env/config.pl'});

# migration
my $gm = GitDDL::Migrator->new(
    work_tree     => path($app->home)->parent,
    ddl_file      => 'sql/schema.sql',
    dsn           => $config->{connect_info},
    ignore_tables => [qw()],
);

# upgrade_databaseを実行
eval {
    say 'eval database upgrade';
    $gm->upgrade_database;
};

app->start;
