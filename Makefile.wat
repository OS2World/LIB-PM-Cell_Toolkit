# Makefile.wat -- Cell Toolkit build (Open Watcom 2.x / wmake).
#
# Builds:
#   dll\cell.dll        -- Cell Toolkit 32-bit PM DLL
#   lib\cell.lib        -- Import library (OPTION IMPLIB side effect)
#   sample\entry.exe    -- minimal split view sample
#   sample\multibar.exe -- toolbar sample
#   sample\nbsample.exe -- notebook sample
#   sample\simple.exe   -- list + MLE split view sample
#   sample\status.exe   -- status bar sample
#
# Usage (run from the project root, where this file lives):
#   wmake -f Makefile.wat            # build everything
#   wmake -f Makefile.wat clean      # remove generated files

CC  = wpp386
RC  = wrc

# -bt=os2  target OS/2 32-bit protected mode
# -bd      build as DLL (defines __SW_BD, DLL runtime entry)
# -w3      warning level 3
# -i=h     project public headers
CFLAGS_DLL = -bt=os2 -w3 -bd -i=h
CFLAGS_EXE = -bt=os2 -w3 -i=h -i=sample

OBJ = obj
DLL = dll
LIB = lib

.BEFORE
    -mkdir $(OBJ) 2>NUL
    -mkdir $(DLL) 2>NUL
    -mkdir $(LIB) 2>NUL

all: $(DLL)\cell.dll sample\entry.exe sample\multibar.exe sample\nbsample.exe sample\simple.exe sample\status.exe .SYMBOLIC

# -----------------------------------------------------------------------
# Library DLL: dll\cell.dll (also produces lib\cell.lib via OPTION IMPLIB)
# -----------------------------------------------------------------------

$(OBJ)\cell.obj: src\cell.cpp h\cell.h
    $(CC) $(CFLAGS_DLL) -fo=$@ src\cell.cpp

$(DLL)\cell.dll: $(OBJ)\cell.obj
    wlink &
        system os2v2 dll initinstance terminstance &
        name $(DLL)\cell.dll &
        file $(OBJ)\cell.obj &
        export ToolkitInit_ &
        export ToolkitInit=ToolkitInit_ &
        export CreateCell_ &
        export CreateCell=CreateCell_ &
        export CellWindowFromID_ &
        export CellWindowFromID=CellWindowFromID_ &
        export CellParentWindowFromID_ &
        export CellParentWindowFromID=CellParentWindowFromID_ &
        export CreateToolbar_ &
        export CreateToolbar=CreateToolbar_ &
        export GenResIDStr_ &
        export GenResIDStr=GenResIDStr_ &
        export GetSplit_ &
        export GetSplit=GetSplit_ &
        export SetSplit_ &
        export SetSplit=SetSplit_ &
        export GetSplitType_ &
        export GetSplitType=GetSplitType_ &
        export SetSplitType_ &
        export SetSplitType=SetSplitType_ &
        export ShowCell_ &
        export ShowCell=ShowCell_ &
        option implib=$(LIB)\cell.lib &
        option map=$(DLL)\cell.map
    copy $(DLL)\cell.dll sample\cell.dll > NUL

# -----------------------------------------------------------------------
# Sample: ENTRY
# -----------------------------------------------------------------------

$(OBJ)\entry.obj: sample\entry.cpp h\cell.h sample\multibar.h
    $(CC) $(CFLAGS_EXE) -fo=$@ sample\entry.cpp

$(OBJ)\entry.res: sample\entry.rc sample\multibar.h
    $(RC) -q -r -bt=os2 -i=h -i=sample sample\entry.rc -fo=$@

sample\entry.exe: $(OBJ)\entry.obj $(OBJ)\entry.res $(DLL)\cell.dll
    wlink &
        system os2v2_pm &
        name sample\entry.exe &
        file $(OBJ)\entry.obj &
        option stack=65536 &
        option heap=8192 &
        library $(LIB)\cell.lib &
        option map=sample\entry.map
    $(RC) -q -bt=os2 $(OBJ)\entry.res sample\entry.exe

# -----------------------------------------------------------------------
# Sample: MULTIBAR
# -----------------------------------------------------------------------

$(OBJ)\multibar.obj: sample\multibar.cpp h\cell.h sample\multibar.h
    $(CC) $(CFLAGS_EXE) -fo=$@ sample\multibar.cpp

$(OBJ)\multibar.res: sample\multibar.rc sample\multibar.h
    $(RC) -q -r -bt=os2 -i=h -i=sample sample\multibar.rc -fo=$@

sample\multibar.exe: $(OBJ)\multibar.obj $(OBJ)\multibar.res $(DLL)\cell.dll
    wlink &
        system os2v2_pm &
        name sample\multibar.exe &
        file $(OBJ)\multibar.obj &
        option stack=65536 &
        option heap=8192 &
        library $(LIB)\cell.lib &
        option map=sample\multibar.map
    $(RC) -q -bt=os2 $(OBJ)\multibar.res sample\multibar.exe

# -----------------------------------------------------------------------
# Sample: NBSAMPLE
# -----------------------------------------------------------------------

$(OBJ)\nbsample.obj: sample\nbsample.cpp h\cell.h sample\multibar.h
    $(CC) $(CFLAGS_EXE) -fo=$@ sample\nbsample.cpp

$(OBJ)\nbsample.res: sample\nbsample.rc sample\multibar.h
    $(RC) -q -r -bt=os2 -i=h -i=sample sample\nbsample.rc -fo=$@

sample\nbsample.exe: $(OBJ)\nbsample.obj $(OBJ)\nbsample.res $(DLL)\cell.dll
    wlink &
        system os2v2_pm &
        name sample\nbsample.exe &
        file $(OBJ)\nbsample.obj &
        option stack=65536 &
        option heap=8192 &
        library $(LIB)\cell.lib &
        option map=sample\nbsample.map
    $(RC) -q -bt=os2 $(OBJ)\nbsample.res sample\nbsample.exe

# -----------------------------------------------------------------------
# Sample: SIMPLE
# -----------------------------------------------------------------------

$(OBJ)\simple.obj: sample\simple.cpp h\cell.h sample\multibar.h
    $(CC) $(CFLAGS_EXE) -fo=$@ sample\simple.cpp

$(OBJ)\simple.res: sample\simple.rc sample\multibar.h
    $(RC) -q -r -bt=os2 -i=h -i=sample sample\simple.rc -fo=$@

sample\simple.exe: $(OBJ)\simple.obj $(OBJ)\simple.res $(DLL)\cell.dll
    wlink &
        system os2v2_pm &
        name sample\simple.exe &
        file $(OBJ)\simple.obj &
        option stack=65536 &
        option heap=8192 &
        library $(LIB)\cell.lib &
        option map=sample\simple.map
    $(RC) -q -bt=os2 $(OBJ)\simple.res sample\simple.exe

# -----------------------------------------------------------------------
# Sample: STATUS
# -----------------------------------------------------------------------

$(OBJ)\status.obj: sample\status.cpp h\cell.h sample\multibar.h
    $(CC) $(CFLAGS_EXE) -fo=$@ sample\status.cpp

$(OBJ)\status.res: sample\status.rc sample\multibar.h
    $(RC) -q -r -bt=os2 -i=h -i=sample sample\status.rc -fo=$@

sample\status.exe: $(OBJ)\status.obj $(OBJ)\status.res $(DLL)\cell.dll
    wlink &
        system os2v2_pm &
        name sample\status.exe &
        file $(OBJ)\status.obj &
        option stack=65536 &
        option heap=8192 &
        library $(LIB)\cell.lib &
        option map=sample\status.map
    $(RC) -q -bt=os2 $(OBJ)\status.res sample\status.exe

# -----------------------------------------------------------------------
# Clean
# -----------------------------------------------------------------------

clean: .SYMBOLIC
    -rm -f $(OBJ)\*.obj $(OBJ)\*.res
    -rm -f $(DLL)\cell.dll $(DLL)\cell.map $(DLL)\cell.sym
    -rm -f $(LIB)\cell.lib
    -rm -f sample\cell.dll
    -rm -f sample\entry.exe sample\entry.map sample\entry.sym
    -rm -f sample\multibar.exe sample\multibar.map sample\multibar.sym
    -rm -f sample\nbsample.exe sample\nbsample.map sample\nbsample.sym
    -rm -f sample\simple.exe sample\simple.map sample\simple.sym
    -rm -f sample\status.exe sample\status.map sample\status.sym
