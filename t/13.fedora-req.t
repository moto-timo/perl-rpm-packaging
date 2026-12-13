#!/usr/bin/perl
use strict;
use warnings;
use Test::More;
use FindBin '$Bin';

# Test data from Fedora's perl-generators 1.16
# (https://github.com/jplesnik/generators, t/data), expected output
# adapted to the perl >= E:V format used here.

my $req = "$Bin/../scripts/perl.req";
my $data = "$Bin/data/req/fedora";

my %exp = (
    basic => <<'EOM',
perl >= 0:5.006_001
perl >= 1:5.010
perl >= 1:5.6.1
perl(Alpha) >= 0.12
perl(Alpha::One)
perl(Alpha::Two)
perl(Beta)
perl(Epsilon)
perl(Eta)
perl(ExtUtils::MM_Unix)
perl(Gamma)
perl(Iota)
perl(Kappa)
perl(Lambda)
perl(Replace::Slash::Colon)
perl(Theta)
EOM
    heredoc => <<'EOM',
perl(Bitwise::Operator)
perl(More::Then::Two::MarkR)
perl(Not::Hang)
perl(Not::In::HeredocR)
perl(THATR)
perl(constant)
EOM
    list => <<'EOM',
perl(Alpha)
perl(Another::Crazy::Module)
perl(Beta)
perl(Class::Accessor::Fast)
perl(Delta)
perl(Epsilon)
perl(Gamma)
perl(Kappa::Lambda)
perl(Mu::Nu)
perl(One)
perl(Some::Crazy::Module)
perl(TARGET_CLASS)
perl(Theta)
perl(This)
perl(Try)
perl(XML::XQL::Element)
perl(aliased)
perl(base)
perl(constant)
perl(parent)
EOM
    multiline => <<'EOM',
perl(At::The::End)
perl(overload)
EOM
    variables => '',
    whitespace => <<'EOM',
perl(Use::WhiteSpace)
EOM
);

for my $name (sort keys %exp) {
    my $out = qx{$^X $req $data/$name.pm};
    is $out, $exp{$name}, "perl.req $name output as expected";
}

done_testing;
