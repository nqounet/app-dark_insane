package t::Util;
use Mojo::Base -base;
use Test::Mojo;
use Path::Tiny qw(path tempdir);
use Test::mysqld;
use DBI;
use Teng::Schema::Loader;

use Data::Printer {deparse => 1};


has mojo => sub { Test::Mojo->new('DarkInsane') };
has mysqld => \&_build_mysqld;

sub _build_mysqld {
    my $self = shift;

    # Test::mysqldの設定
    my $mysqld = Test::mysqld->new(
        base_dir => tempdir(),
        my_cnf   => {'skip-networking' => ''}
    ) or die $Test::mysqld::errstr;

    # データベースを作成
    {
        my $dbh = DBI->connect($mysqld->dsn(dbname => 'mysql'));
        $dbh->do('create database if not exists `dark_insane`') or die $dbh->errstr;
    }

    # テスト用のDSNを作成
    $ENV{TEST_DSN} = $mysqld->dsn(dbname => 'dark_insane');

    # スキーマ流し込み
    my $dbh    = DBI->connect($ENV{TEST_DSN});
    my $t      = $self->mojo;
    my $source = path($t->app->home, 'sql/schema.sql')->slurp;
    for my $stmt (split /;/, $source) {
        next unless $stmt =~ /\S/;
        $dbh->do($stmt) or die $dbh->errstr;
    }

    # 値を保持する
    return $mysqld;
}

sub new {
    my $self = shift->SUPER::new(@_);

    # Test::mysqldを設定する
    $self->mysqld if $ENV{MOJO_MODE} eq 'testing';

    # mysqld設定後にアプリを起動
    $self->mojo;

    # 本体を返す
    $self;
}


1;
__END__
