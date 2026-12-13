#!/usr/bin/perl
use strict;
use warnings;
use Test::More;
use FindBin '$Bin';

my $req = "$Bin/../scripts/perl.req";
my $file = "$Bin/data/req/indented/Module.pm";

my $out = qx{$^X $req $file};
is $out, <<'EOM', 'indented require skipped by default';
perl(Top::Level)
EOM

$out = qx{$^X $req --indentedrequire $file};
is $out, <<'EOM', 'perl.req --indentedrequire reports indented require';
perl(Lazy::Load)
perl(Top::Level)
perl(Win32::Only)
EOM

$out = qx{echo $file | $^X $req --indentedrequire};
is $out, <<'EOM', 'perl.req --indentedrequire (STDIN) as expected';
perl(Lazy::Load)
perl(Top::Level)
perl(Win32::Only)
EOM

done_testing;
