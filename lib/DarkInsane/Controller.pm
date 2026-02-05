package DarkInsane::Controller;
use utf8;
use Moo;
extends 'Mojolicious::Controller';
with qw(
    DarkInsane::Role::CanLogger
);
use Carp;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

has [qw(module_loader)] => (is => 'lazy');

sub collection {
    my $self = shift;

    my $class_name = shift or croak '`class_name` mandatory';
    return $self->load($class_name, 'DarkInsane::Collection', @_);
}

sub inspector {
    my $self = shift;

    my $class_name = shift or croak '`class_name` mandatory';
    return $self->load($class_name, 'DarkInsane::Inspector', @_);
}

# loader は app で定義済み
sub _build_module_loader { shift->app->module_loader }

# モジュールを呼び出してインスタンスを作成する
sub load {
    my $self = shift;

    # args
    my $class_name = shift or croak '`class_name` mandatory';
    my $root_class_name = shift || ref $self or croak '`load` is instance method';
    my $params = +{
        c => $self,
        %{shift || +{}}
    };

    if ($root_class_name) {
        unless ($class_name =~ s/\A\+//ms or $class_name =~ /\A$root_class_name/ms) {
            $class_name = join '::', $root_class_name, $class_name;
        }
    }

    # logic
    $self->module_loader->load($class_name);
    my $loaded = $class_name->new($params) or croak 'new failed : ' . $class_name;
    p $loaded;

    # returns
    return $loaded;
}

1;
__END__
