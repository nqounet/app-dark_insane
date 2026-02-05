package DarkInsane::Web::Admin::Index;
use utf8;
use Moo;
extends 'DarkInsane::Controller';
use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

sub start { shift->render }

1;
__END__
