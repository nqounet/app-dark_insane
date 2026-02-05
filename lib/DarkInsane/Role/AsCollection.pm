package DarkInsane::Role::AsCollection;
use utf8;
use Moo::Role;
with qw(
    DarkInsane::Role::HasController
);
use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

1;

__END__
