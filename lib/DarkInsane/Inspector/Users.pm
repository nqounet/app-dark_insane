package DarkInsane::Inspector::Users;
use utf8;
use Moo;
with qw(
    DarkInsane::Role::AsInspector
);
use Carp;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

# ユーザーを取ってくる
sub fetch {
    my $self = shift;

    my $validation = $self->c->validation;
    $validation->required('id')->like(qr/\A[a-zA-Z0-9]+\z/);
    $validation->required('pw')->size(4, 32);
    $validation;
}

# ユーザーを作成する
sub create {
    my $self = shift;

    my $validation = $self->c->validation;
    $validation->required('id')->like(qr/\A[a-zA-Z0-9]+\z/);
    $validation->required('name')->like(qr/\A\w+\z/);
    $validation->required('pw')->size(4, 32);
    $validation->required('pw_confirm')->equal_to('pw');
    $validation;
}

1;
__END__
