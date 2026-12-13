#!/usr/bin/perl
use strict;
use warnings;
use Test::More;
use FindBin '$Bin';

my $req = "$Bin/../scripts/perl.req";
my $data = "$Bin/data/req/quoted";

my $out = qx{$^X $req $data/Module.pm};
is $out, <<'EOM', 'use inside multi-line q{}, qq() and q!! is skipped';
perl(Real::Module)
EOM

$out = qx{$^X $req $data/Shift.pm};
is $out, <<'EOM', '<< shifts and regexes are not heredocs';
perl(After::Shift)
EOM

done_testing;
