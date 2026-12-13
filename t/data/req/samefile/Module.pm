package Module;

use Module::Inner;
use Other::Module;
use Inner::Versioned 1.5;

package Module::Inner;

sub new { bless {}, shift }

package Inner::Versioned;

1;
