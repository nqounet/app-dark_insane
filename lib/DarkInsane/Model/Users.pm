package DarkInsane::Model::Users;
use utf8;
use Moo;
with qw(
    DarkInsane::Role::AsModel
);
use Crypt::SaltedHash;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

has table_name => (is => 'ro', default => sub {'users'});

# DBからユーザーを取得
sub fetch {
    my $self   = shift;
    my $params = shift;
    my $row    = $self->single(+{id => $params->{user_id}});
    return unless $row;
    return unless Crypt::SaltedHash->validate($row->hash, $params->{pw});
    return $row;
}

# ユーザーを作成
sub create {
    my $self   = shift;
    my $params = shift;
    $params->{hash} = Crypt::SaltedHash->new->add($params->{pw})->generate;
    my $row = $self->app->db->insert($params);
    return $row;
}

1;
__END__
