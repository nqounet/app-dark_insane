package DarkInsane::Collection;
use utf8;
use Moo;
with qw(
    DarkInsane::Role::AsCollection
);

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

1;
__END__
