package DarkInsane::Role::CanLogger;
use utf8;
use Moo::Role;
use Data::Dumper ();

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

requires qw(app);

# ログ用のラベルを生成
sub _generate_label {
    my $class = ref shift;
    return qq{[$class]};
}

# ログを組み立て
sub build_message {
    my $self = shift;

    my $args = @_ > 1 ? +[@_] : shift;
    my $msg = Data::Dumper->new([$args])->Indent(0)->Sortkeys(1)->Terse(1)->Useqq(0)->Dump;

    # クラス名をラベルとして追加
    my $log = join ' ', $self->_generate_label, $msg;
    return $log;
}

# ログを出力する
sub logger {
    my $self = shift;

    my $level = shift or return;
    $self->app->log->$level($self->build_message(@_));
    return;
}

1;
__END__
