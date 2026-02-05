package DarkInsane::Model;
use utf8;
use Moo;
with qw(
    DarkInsane::Role::HasApp
);
use Teng::Schema::Loader;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

has [
    qw(
        connect_info
        db
        )
] => (is => 'lazy');

sub _build_connect_info { shift->app->config->{connect_info} }

# 属性dbを作成する
sub _build_db {
    Teng::Schema::Loader->load(
        connect_info => shift->connect_info,
        namespace    => 'DarkInsane::Database'
    );
}

# 丸投げ
sub insert {
    my $self = shift;

    $self->db->insert($self->table_name, @_);
}

# 丸投げ検索
sub single {
    my $self = shift;

    $self->db->single($self->table_name, @_);
}

# 丸投げ検索
sub search {
    my $self = shift;

    $self->db->search($self->table_name, @_);
}

# 丸投げ検索
sub search_by_params {
    my $self = shift;

    my $args = shift || +{};
    my $opts = +{
        rows => delete $args->{rows} || 20,
        page => delete $args->{page} || 1
    };
    $self->db->search_with_pager($self->table_name, $args, $opts);
}

1;
__END__
