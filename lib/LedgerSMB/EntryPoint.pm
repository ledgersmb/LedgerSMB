
use v5.36;
use warnings;

package LedgerSMB::EntryPoint;

=head1 NAME

LedgerSMB::EntryPoint - Entry point whitelisting for dispatch from LedgerSMB::Middleware::DynamicLoadWorkflow

=head1 SYNOPSIS


  package My;

  use LedgerSMB::EntryPoint qw(get_entrypoint);

  sub your_action :ENTRYPOINT {
     ...;
  }

  get_entrypoint('My::do_action')->(@args);


=head1 DESCRIPTION


=cut

use Symbol qw(qualify_to_ref);
use Sub::Util qw(subname);

my %entrypoint;

my %exportable = (
    get_entrypoint => \&get_entrypoint,
);


=head1 FUNCTIONS

=head2 import

  use LedgerSMB::EntryPoint qw(get_entrypoint);

Defines the C<MODIFY_CODE_ATTRIBUTES> and C<get_entrypoint> functions
in the calling package.

=cut

sub import {
    my ($class, @requested) = @_;
    my $package = caller;

    for my $name (@requested) {
        my $code = $exportable{$name} or die qq{"$name" is not exported by $class};
        *{ qualify_to_ref($name, $package) } = $code;
    }

    *{ qualify_to_ref('MODIFY_CODE_ATTRIBUTES', $package) } = sub {
        my ($pkg, $coderef, @attrs) = @_;
        my @unknown;

        for my $attr (@attrs) {
            if ($attr eq 'ENTRYPOINT') {
                my $fqname = subname($coderef);
                die "ENTRYPOINT requires a named sub in $package"
                    if $fqname =~ /::__ANON__$/;
                $entrypoint{$fqname} = $coderef;
            }
            else {
                push @unknown, $attr;
            }

            return @unknown;
        }
    };
}

=head2 get_entrypoint

  my $fn = get_entrypoint('My::do_action');

Returns the entry point registered as registered in the synopsis.

=cut

sub get_entrypoint {
    my ($fqname) = @_;
    return $entrypoint{$fqname};
}

1;

=head1 LICENSE AND COPYRIGHT

Copyright (C) 2026 The LedgerSMB Core Team

This file is licensed under the GNU General Public License version 2, or at your
option any later version.  A copy of the license should have been included with
your software.

=cut
