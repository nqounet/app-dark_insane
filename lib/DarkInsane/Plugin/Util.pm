package DarkInsane::Plugin::Util;
use Mojo::Base 'Mojolicious::Plugin';
use Time::Moment;

sub register {
    my ($self, $app) = @_;

    # ログフォーマットを変更
    $app->log->format(
        sub {
            shift;
            my $time  = Time::Moment->now->strftime('%Y-%m-%dT%H:%M:%S');
            my $pid   = sprintf '#%-6s', $$;
            my $level = sprintf '%-5s', shift;
            my $line  = join '\n', @_;
            my $log   = qq{[$time $pid][$level] $line\n};
            return $log;
        }
    );
}

1;
__END__
