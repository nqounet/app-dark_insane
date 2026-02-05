use Mojo::Base -strict;
use Test::More;
use Test::Pretty;
use t::Util;

use Data::Printer {deparse => 1, caller_info => 1};

my $util = t::Util->new;

my $t = $util->mojo;

subtest 'get' => sub {

    # index
    subtest '/' => sub {
        $t->get_ok('/');
        $t->status_is(200)->or(sub { diag explain $t->tx->res->headers });
        p $t->tx->res->body;
    };

    # register
    subtest '/register' => sub {
        $t->get_ok('/register');
        $t->status_is(200)->or(sub { diag explain $t->tx->res->headers });
        p $t->tx->res->body;
    };
};

subtest 'register' => sub {

    subtest 'registar' => sub {

        # register post
        my $params = +{
            id         => 'nqounet',
            name       => 'nqounet',
            pw         => 'password',
            pw_confirm => 'password',
        };
        $t->post_ok('/register', form => $params);
        $t->status_is(302)->or(sub { diag explain $t->tx->res->headers });
        my $next = $t->tx->res->headers->location;
        $t->get_ok($next);
        $t->status_is(200)->or(sub { diag explain $t->tx->res->headers });
        p $t->tx->res->body;
    };

    subtest 'login' => sub {

        # login get
        $t->get_ok('/login');
        $t->status_is(200)->or(sub { diag explain $t->tx->res->headers });
        p $t->tx->res->body;

        # login post
        my $params = +{
            id => 'nqounet',
            pw => 'password',
        };
        $t->post_ok('/login', form => $params);
        $t->status_is(200)->or(sub { diag explain $t->tx->res->headers });
        p $t->tx->res->body;
    };
};

done_testing();
__END__
