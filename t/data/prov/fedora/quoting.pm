package Not::Heredoc;

# Shifts and regexes that look like the start of a heredoc
my $num = 0;
$num |= (1<<index($flags, $_)) for split //, $on;
$num <<= 2;
my $x = 1 << 3;
/^TYPEMAP\s*:\s*<<\s*(?:(["'])(.+?)\1|([^\s'"]+?))\s*;?\s*$/;

our $VERSION = '1.00';

1;

package Quoted::Start; my $s = q{
package Inside::Quote;
};
