package DarkInsane::_Base;
use Mojo::Base -base;
use Carp         ();
use Scalar::Util ();
use Mojo::Loader qw(find_modules load_class);
use Mojo::Util qw(decamelize);


has app => undef;

# ログ用のラベルを生成
sub _generate_label {
    join '', '[', ref shift, ']';
}

# ログ
sub _log {
    my ($self, $level, $msg) = @_;

    # 自動的にダンプする
    $msg = ref $msg ? $self->app->dumper($msg) : $msg;

    # クラス名をラベルとして追加
    $msg = join ' ', $self->_generate_label, $msg;

    # アプリは$levelのメソッドを持つlogプロパティを持っている前提
    $self->app->log->$level($msg);
    return;
}

# API使用方法などプログラム上のエラー
sub invalid_usage {
    my $self = shift;
    $self->_log(fatal => '[INVALID USAGE]' . $_) for @_;
    return;
}

# ログのショートカット
sub debug { shift->_log_for_any_levels(debug => @_) }
sub info  { shift->_log_for_any_levels(info  => @_) }
sub warn  { shift->_log_for_any_levels(warn  => @_) }
sub error { shift->_log_for_any_levels(error => @_) }
sub fatal { shift->_log_for_any_levels(fatal => @_) }

sub _log_for_any_levels {
    my $self  = shift;
    my $level = shift;
    $self->_log($level => $_) for @_;
    return;
}

# create instance
sub new {
    my $proto = shift;
    my $class = ref $proto || $proto;

    # 直接呼ばれると死ぬ
    if ($class eq __PACKAGE__) {
        Carp::croak 'Do not call this method directly.';
    }
    my $self = $class->SUPER::new(@_);

    # appは必須項目
    unless (defined $self->app) {
        Carp::croak '`app` is mandatory.';
    }

    # 弱参照にする
    Scalar::Util::weaken $self->{app};

    # 初期設定を呼ぶ
    $self->init;
    $self;
}

# 初期設定
sub init {
    # サブモジュールを自動的に読み込む
    shift->load_submodules;
}

# サブモジュールを読み込む
sub load_submodules {
    my $self  = shift;
    my $class = shift || ref $self || $self;
    my $app   = $self->app;

    for my $module (find_modules $class) {
        if (my $e = load_class $module) {
            my $fatal = ref $e ? "Exception: $e" : 'Not found!';
            $self->fatal($fatal);
            die $fatal;
        }
        my $schema = $module;
        $schema =~ s/\A\Q$class\E:://;
        my $method = decamelize($schema);
        $self->attr(
            $method => sub {
                $module->new(app => $app);
            }
        );
        $self->debug(qq{generate method `$method`.});
    }
    return $self;
}

1;
__END__
