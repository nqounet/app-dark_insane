package DarkInsane::Collection::Users;
use utf8;
use Moo;
with qw(
    DarkInsane::Role::AsCollection
);
use Crypt::SaltedHash;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

has table_name => (is => 'ro', default => sub {'users'});

# DBからユーザーを取得
sub fetch {
    my $self = shift;

    my $params = shift;
    my $row = $self->app->db->single($self->table_name, +{id => $params->{user_id}});
    return unless $row;
    return unless Crypt::SaltedHash->validate($row->hash, $params->{pw});
    return $row;
}

# ユーザーを作成
sub create {
    my $self = shift;

    my $params = shift;
    $params->{hash} = Crypt::SaltedHash->new->add($params->{pw})->generate;
    my $row = $self->app->db->insert($self->table_name, $params);
    return $row;
}

1;
__END__
