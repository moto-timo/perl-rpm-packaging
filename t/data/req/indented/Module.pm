package Module;

require Top::Level;

sub open_file {
    require Lazy::Load;
    return Lazy::Load->new(@_);
}

if ($^O eq 'MSWin32') {
    require Win32::Only;
}

1;
