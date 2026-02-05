package DarkInsane::Role::HasApp;
use utf8;
use Moo::Role;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

has app => (
    is       => 'ro',
    weak_ref => 1,
    required => 1
);

1;

__END__
