package DarkInsane;
use Moo;
extends 'Mojolicious';
use Redis;
use DBIx::QueryLog;
require MojoX::Session;
require MojoX::Session::Store::Redis;
use Module::Loader;
use Teng::Schema::Loader;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

has [
    qw(
        module_loader
        redis
        db
        )
] => (is => 'lazy');

# 属性dbを作成する
sub _build_db {
    my $app = shift;

    Teng::Schema::Loader->load(
        connect_info => $app->config->{connect_info},
        namespace    => 'DarkInsane::Database'
    );
}

sub _build_redis {
    my $app = shift;

    my $config = $app->config;

    if (exists $ENV{REDIS_SERVER}) {
        return Redis->new(%{$config->{redis_server}});
    }
    my $redis_server = $config->{redis_server};
    my $redis_url    = Mojo::URL->new($redis_server->{server});
    $redis_server->{server} = $redis_url->host_port;
    my ($name, $pw) = split /:/, $redis_url->userinfo;
    $redis_server->{name}     = $name || undef;
    $redis_server->{password} = $pw   || undef;
    return Redis->new(%{$redis_server});
}
sub _build_module_loader { Module::Loader->new }

sub startup {
    my $app = shift;

    # 環境変数の補完
    $ENV{PORT} ||= 5000;

    # config
    my $config = $app->plugin(Config => +{file => 'env/config.pl'});

    # secrets
    $app->secrets(
        [
            $config->{app_key},                                                 #
            $app->b($config->{app_key})->sha1_sum->to_string,                   #
            $app->b(scalar reverse $config->{app_key})->sha1_sum->to_string,    #
        ]
    );

    # commands
    push @{$app->commands->namespaces}, 'DarkInsane::Command';

    # plugins
    push @{$app->plugins->namespaces}, 'DarkInsane::Plugin';
    $app->plugin('Util');

    # session
    $app->plugin(
        session => +{
            stash_key => 'mojox-session',
            store     => MojoX::Session::Store::Redis->new(
                +{
                    redis => $app->redis,
                    %{$config->{store_redis}}
                }
            ),
            transport     => 'cookie',
            expires_delta => 86400,
            init          => sub {
                my ($self, $session) = @_;
                my $transport = $session->transport;
                $transport->name($config->{app_name});
                $transport->httponly(1);
                if ($self->req->is_secure) {
                    $transport->secure(1);
                }
                $session->load or $session->create;
            },
        }
    );
    $app->helper(x_session => sub { shift->stash('mojox-session') });

    # helpers

    # routes
    my $r = $app->routes->namespaces(['DarkInsane']);
    $r->hide(qw(does));

    # guest routes
    $r->any(
        [qw(GET POST)] => '/:controller/:action',
        [controller => [qw(index login register)]]
        )->to(
        namespace  => 'DarkInsane::Web',
        layout     => 'default',
        controller => 'index',
        action     => 'start'
        );

    # user routes
    my $user = $r->under('/user')->to('system-user#auth');
    $user->any(
        [qw(GET POST)] => '/:controller/:action/:id',
        [controller => [qw(index)]]
        )->to(
        namespace  => 'DarkInsane::Web::User',
        layout     => 'user',
        controller => 'index',
        action     => 'start',
        id         => 0
        );

    # admin routes
    my $admin = $r->under('/admin')->to('system-admin#auth');
    $admin->any(
        [qw(GET POST)] => '/:controller/:action/:id',
        [controller => [qw(index)]]
        )->to(
        namespace  => 'DarkInsane::Web::Admin',
        layout     => 'admin',
        controller => 'index',
        action     => 'start',
        id         => 0
        );
}

1;
__END__
