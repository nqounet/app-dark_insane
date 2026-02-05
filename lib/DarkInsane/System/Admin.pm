package DarkInsane::System::Admin;
use utf8;
use Moo;
extends 'DarkInsane::Controller';
use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

sub auth {
    my $self = shift;

    my $session = $self->x_session->data;
    return 1 if $session->{is_admin};
    $self->redirect_to('/login');
}

1;
__END__
