package DarkInsane::Command::dump_schema;
use Mojo::Base 'Mojolicious::Command';
use DBI;
use Path::Tiny qw(path);
use Teng::Schema::Dumper;
use Test::mysqld;

has description => sub {'dump schema'};
has usage       => sub {'no options'};

sub run {
    my ($self, @args) = @_;

    my $MYSQLD = Test::mysqld->new(
        my_cnf => {
            'explicit_defaults_for_timestamp' => '1',
            'skip-networking'                 => '',
        },
    ) or die $Test::mysqld::errstr;
    my $dbh       = DBI->connect($MYSQLD->dsn);
    my $file_name = 'sql/schema.sql';
    my $source    = path($self->app->home, $file_name)->slurp_utf8;

    # SQL読み込み
    for my $stmt (split /;/, $source) {
        next unless $stmt =~ /\S/;
        $dbh->do($stmt) or die $dbh->errstr;
    }

    # schema書き出し
    my $file = path('var/Schema.pm');
    $file->parent->mkpath;
    $file->spew(
        Teng::Schema::Dumper->dump(
            dbh       => $dbh,
            namespace => 'DarkInsane::Database'
        )
    );
}

1;
__END__
