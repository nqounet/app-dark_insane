package DarkInsane::Web::Login;
use utf8;
use Moo;
extends 'DarkInsane::Controller';

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

# 省略時
sub start {
    my $self = shift;

    if ($self->req->method eq 'POST') {
        return $self->_authentication;
    }
    $self->render;
}

# ログイン認証
sub _authentication {
    my $self = shift;

    # validation
    my $validation = $self->inspector('Users')->fetch;
    if ($validation->has_error) {
        $self->flash('invalid params');
        return $self->render;
    }

    # fetch
    my $params = $self->req->params->to_hash;
    my $user   = $self->collection('Users')->fetch($params);
    unless (defined $user) {
        $self->flash('user not found');
        return $self->render;
    }

    # returns
    $self->x_session->data(
        user_id  => $user->id,
        is_admin => $user->is_admin
    );
    return $self->redirect_to('/user');
}

1;
__END__
