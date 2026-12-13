#!/usr/bin/perl
use strict;
use warnings;
use Test::More;
use FindBin '$Bin';

# Test data from Fedora's perl-generators 1.16
# (https://github.com/jplesnik/generators, t/data/provides). Expected
# output differs from Fedora's in two places: Omega keeps its "_65"
# development suffix, as elsewhere in perl.prov, and Zeta is 1.01, the
# static assignment, not 0.05 from "$VERSION = $VERSION + 0.05".

my $prov = "$Bin/../scripts/perl.prov";
my $data = "$Bin/data/prov/fedora";

my $out = qx{$^X $prov $data/provides.pm};
is $out, <<'EOM', 'perl.prov version assignments as expected';
perl(Alpha)
perl(Alpha::Beta123) = 1.23
perl(Beta) = 1.00
perl(CGI::Apache) = 1.7
perl(Config::General)
perl(DBI) = 1.633
perl(Delta) = 0.50
perl(DynaLoader) = 1.03
perl(ExtUtils::Install) = 1.8
perl(ExtUtils::MM_Unix)
perl(FindBin) = 1.9
perl(Gamma) = 2.00
perl(IRI) = 0.004
perl(Iota) = 1
perl(Kappa::Lambda) = 5.43
perl(Module::ExtractUse) = 0.33
perl(Module::Info)
perl(Omega) = 9.87_65
perl(Template) = 3.45
perl(Test::Kwalitee::Extra) = 0.3.0
perl(Test::Pod::No404s) = 0.02
perl(Theta)
perl(XML::Grove) = 0.46
perl(Xi)
perl(Zeta) = 1.01
EOM

$out = qx{$^X $prov $Bin/data/req/fedora/heredoc.pm};
is $out, <<'EOM', 'perl.prov skips heredocs and q{} strings';
perl(More::Then::Two::MarkP)
perl(Not::In::HeredocP)
perl(THATP)
EOM

# Not in Fedora's test data: shifts and a regex that are not heredocs,
# and a package declared on the line that opens a q{} string
$out = qx{$^X $prov $data/quoting.pm 2>&1};
is $out, <<'EOM', '<< shifts and regexes are not heredocs';
perl(Not::Heredoc) = 1.00
perl(Quoted::Start)
EOM

done_testing;
