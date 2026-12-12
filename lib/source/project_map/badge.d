module project_map.badge;

import std.process : environment;
import std.stdio : File, stdout;

/// Plain-text certification mark.
enum string certPlain = "{FreeCLI} Certified - freecli.org";

/// Truecolor `{FreeCLI} Certified - freecli.org` for TTY (on-dark palette, see AGENTS.md).
string certColored()
{
    enum gray = "\x1b[38;2;156;163;175m";
    return gray ~ "{"
         ~ "\x1b[38;2;142;202;230mF"
         ~ "\x1b[38;2;205;180;219mr"
         ~ "\x1b[38;2;149;213;178me"
         ~ "\x1b[38;2;244;162;97me"
         ~ "\x1b[38;2;231;111;81mC"
         ~ "\x1b[38;2;233;236;239mL"
         ~ "\x1b[38;2;72;202;228mI"
         ~ gray ~ "} \x1b[38;2;125;206;160mCertified"
         ~ gray ~ " - \x1b[38;2;59;110;165mfreecli.org\x1b[0m";
}

bool wantColor()
{
    if (environment.get("NO_COLOR").length)
        return false;
    // OSO_FORCE_COLOR is the pre-rename name, still read for one release.
    if (environment.get("SOS_FORCE_COLOR", environment.get("OSO_FORCE_COLOR")) == "1")
        return true;
    version (Windows)
    {
        import core.sys.windows.winbase : GetFileType, GetStdHandle, FILE_TYPE_CHAR, STD_OUTPUT_HANDLE;
        auto h = GetStdHandle(STD_OUTPUT_HANDLE);
        return GetFileType(h) == FILE_TYPE_CHAR;
    }
    else
    {
        import core.sys.posix.unistd : isatty;
        return isatty(stdout.fileno) != 0;
    }
}

string certLine(bool color = wantColor())
{
    return color ? certColored() : certPlain;
}

deprecated("use certPlain") alias osoCertPlain = certPlain;
deprecated("use certColored") alias osoCertColored = certColored;
deprecated("use certLine") alias osoCertLine = certLine;

unittest
{
    import std.algorithm.searching : canFind;
    assert(certPlain == "{FreeCLI} Certified - freecli.org");
    assert(!certLine(false).canFind("OSO"));
    assert(certColored().canFind("freecli.org"));
}

enum string lsgroupedHintPlain =
    "lsgrouped — directory listing by role (optional interactive ls override; not a PATH replacement)";
