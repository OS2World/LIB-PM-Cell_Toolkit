# LIB-PM-Cell_Toolkit

Cell Toolkit 0.8 is a small 32-bit OS/2 Presentation Manager library that
simplifies two common parts of a UI: **split views** and **toolbars**.

A split view divides a window into cells with a movable splitbar; cells can
be plain PM windows or nested split views.  The toolbar code supports
attached/floating toolbars, separators and bubble help.

This package rebuilds the original IBM VisualAge C++ sources with
**Open Watcom 2.x** as `cell.dll`, with an import library for linking your
own applications.  The original API names and BSD-style licence are kept.

![Cell ScreenShot](/doc/Cell_001.png)
![Cell ScreenShot](/doc/Cell_002.png)
![Cell ScreenShot](/doc/Cell_003.png)

## Requirements

* OS/2 Warp 4.52 / ArcaOS (32-bit PM)
* Open Watcom 2.x (`wcc386`/`wpp386`, `wlink`, `wrc`, `wmake`)
* The OS/2 toolkit headers on the `INCLUDE` path (`<os2.h>`)

## Layout

| Path | Contents |
| --- | --- |
| `Makefile.wat` | Open Watcom build file (run from the project root) |
| `compile_wat.cmd` | Sets up Watcom, runs `wmake`, writes `compile.log` |
| `dll\cell.dll` | Rebuilt 32-bit PM library DLL |
| `dll\cell.lnk` | WLINK directive file for the DLL (keeps the link command short) |
| `lib\cell.lib` | Import library for applications |
| `h\cell.h` | Public API header |
| `src\cell.cpp` | Library source |
| `sample\` | Sample applications, shared header and toolbar bitmaps |
| `doc\` | Original EDM/2 articles and toolkit notes |

## Build

From the project root:

```
compile_wat.cmd              :: full rebuild
wmake -f Makefile.wat        :: incremental build
wmake -f Makefile.wat clean  :: remove generated files
```

`compile_wat.cmd` expects Watcom in `C:\WATCOM` (override `WATCOM` in the
environment), and writes the full compiler/linker transcript to
`compile.log`.  A successful build produces:

```
dll\cell.dll        lib\cell.lib
sample\entry.exe    sample\multibar.exe   sample\nbsample.exe
sample\simple.exe   sample\status.exe
```

A copy of the DLL is also placed in `sample\`, so the samples can be run
from that directory without changing `LIBPATH`.

## Using the library

```c
#define INCL_WIN
#define INCL_GPI
#include <os2.h>
#include <cell.h>            /* also declares extern "C" for C++ callers */

int main( void )
{
    HAB hab = WinInitialize( 0 );
    ToolkitInit( hab );       /* register the toolkit window classes */
    ...
}
```

Compile with `-i=h`, link with `lib\cell.lib`, and ship `cell.dll` next to
your executable or on `LIBPATH`.  `CellDef`, `TbDef` and
`WindowCellCtlData` are defined in `h\cell.h`; the header is usable from
both C and C++.

### Exported API

| Function | Purpose |
| --- | --- |
| `ToolkitInit( HAB )` | Register toolkit window classes; call once at startup |
| `CreateCell( CellDef *, HWND parent, HWND owner )` | Create a cell/split view; returns the frame window |
| `CellWindowFromID( HWND cell, ULONG id )` | Find a cell window by ID |
| `CellParentWindowFromID( HWND cell, ULONG id )` | Find the owner frame of a cell by ID |
| `CreateToolbar( HWND cell, TbDef * )` | Attach a toolbar to a cell frame |
| `GenResIDStr( CHAR *, ULONG )` | Format a numeric resource ID into a string |
| `GetSplit( HWND, LONG id )` / `SetSplit( HWND, LONG id, LONG )` | Query/change the split position (percent) |
| `GetSplitType( HWND, LONG id )` / `SetSplitType( HWND, LONG id, LONG )` | Query/change cell type flags |
| `ShowCell( HWND, LONG id, BOOL show )` | Show or hide a cell at run time |

The DLL exports both the plain API names and the Watcom-decorated
`name_` aliases, so C and C++ callers can use the same import library.

## Samples

| Sample | Shows |
| --- | --- |
| `sample\entry.exe` | Minimal split view with an MLE and list box |
| `sample\multibar.exe` | Toolbars in several attachment positions |
| `sample\nbsample.exe` | Cells inside a notebook |
| `sample\simple.exe` | List/MLE split view with toolbar and bubble help |
| `sample\status.exe` | Cell containing a custom status window |

## Documentation

* `doc\article.eng` / `doc\article.rus` -- original EDM/2 articles
  (different texts, not translations)
* `doc\cell.txt` -- notes on this Open Watcom rebuild and the DLL API

## Build level

All binaries carry a BLDLEVEL signature of the form
`@#OS2World:0.800#@...`; check it with:

    bldlevel dll\cell.dll

## Licence and credits

BSD 2-clause; see `LICENSE` and `license.txt`.

Original author: Sergey I. Yevtushenko.
Project page: http://es.os2.ru/cell.html
OS2World repository: https://github.com/OS2World/LIB-PM-Cell_Toolkit
