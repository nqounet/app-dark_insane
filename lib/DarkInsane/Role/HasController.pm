package DarkInsane::Role::HasController;
use utf8;
use Moo::Role;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

has c => (
    is       => 'ro',
    weak_ref => 1,
    required => 1
);

has app => (
    is       => 'lazy',
    weak_ref => 1,
    default  => sub { shift->c->app },
);

1;

__END__
