package NGCP::Schema::Result::timezones 2.007;

use v5.40;

use Scalar::Util qw(blessed);
use parent qw/DBIx::Class::Core/;


__PACKAGE__->load_components(
  "InflateColumn::DateTime",
  "Helper::Row::ToJSON",
  "+NGCP::Schema::InflateColumn::DateTime::EpochMicro",
);

__PACKAGE__->table("billing.v_timezones");

__PACKAGE__->add_columns(
  "name",
  {
    data_type => "char",
    size      => 64,
    is_nullable => 0,
  },
);

__PACKAGE__->set_primary_key("name");

sub TO_JSON {
    my ($self) = @_;
    return {
        map { blessed($_) && $_->isa('DateTime') ? $_->datetime : $_ } %{ $self->next::method }
    };
}

1;
