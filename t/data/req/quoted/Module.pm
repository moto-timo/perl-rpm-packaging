package Module;

my $curly = q{
use Ignored::Curly;
};

my $paren = qq(
use Ignored::Paren;
);

my $bang = q!
use Ignored::Bang;
!;

use Real::Module;

1;
