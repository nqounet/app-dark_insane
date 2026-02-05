package DarkInsane::Database;
use Moo;
extends 'Teng';
use Data::Page::Navigation;

use Data::Printer {deparse => 1, caller_info => 1};
use namespace::clean;

__PACKAGE__->load_plugin('Pager::MySQLFoundRows');

# insert時に作成日時、更新日時を追加
sub _before_do_insert {
    my ($self, $table_name, $args, $prefix) = @_;
    $args->{created_at} = $args->{updated_at} = time;
    $self->_columns_filter($table_name, $args);
}
before do_insert => \&_before_do_insert;

# update時に更新日時を追加
sub _before_do_update {
    my ($self, $table_name, $args, $where) = @_;
    $args->{updated_at} = time;
    $self->_columns_filter($table_name, $args);
}
before do_update => \&_before_do_update;

# カラムをフィルタリング
sub _columns_filter {
    my ($self, $table_name, $args) = @_;

    p $table_name;
    p $self;
    # カラムに定義されている項目だけを抽出する
    my %clone;
    my $columns = $self->schema->get_table($table_name)->columns;
    foreach my $col (@$columns) {
        next unless exists $args->{$col};    # 値がなければ無視する
        $clone{$col} = $args->{$col};
    }
    %{$args} = %clone;                       # $argsが示す本体を書き換える
}

1;
__END__
