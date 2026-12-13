#!/usr/bin/perl
use strict;
use warnings;
use Test::More;
use FindBin '$Bin';

my $req = "$Bin/../scripts/perl.req";
my $data = "$Bin/data/req/samefile";

# Unversioned requires of packages declared in the same file are dropped
my $out = qx{$^X $req $data/Module.pm};
is $out, <<'EOM', 'requires provided by the same file are dropped';
perl(Inner::Versioned) >= 1.5
perl(Other::Module)
EOM

# The filter is per file: another file requiring the package keeps it
$out = qx{$^X $req $data/Module.pm $data/User.pm};
is $out, <<'EOM', 'requires provided by another file are kept';
perl(Inner::Versioned) >= 1.5
perl(Module::Inner)
perl(Other::Module)
EOM

done_testing;
