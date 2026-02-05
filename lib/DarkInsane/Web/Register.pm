package DarkInsane::Web::Register;
use utf8;
use Moo;
extends 'DarkInsane::Controller';

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

# 省略時
sub start {
    my $self = shift;

    if ($self->req->method eq 'POST') {
        return $self->_register;
    }
    $self->render;
}

# 登録
sub _register {
    my $self = shift;

    # validation
    my $validation = $self->inspector('Users')->create;
    p $validation;
    if ($validation->has_error) {
        my $error = +{
            message    => 'validation failed',
            validation => $validation,
        };
        $self->logger(error => $error);
        return $self->render;
    }

    # fetch
    my $params = $self->req->params->to_hash;
    my $user   = $self->collection('Users')->create($params);
    unless (defined $user) {
        my $error = +{
            message => 'create failed',
            params  => $params,
        };
        $self->logger(error => $error);
        return $self->render;
    }

    # returns
    $self->x_session->data(
        user_id  => $user->id,
        is_admin => $user->is_admin
    );
    return $self->redirect_to('/');
}

1;
__END__
