@ECHO OFF
REM ========================================================================
REM  Arrow Bridge I v1.40 & Arrow Bridge II v2.18 - Plain DOS Build Script
REM  Requires: Microsoft QuickBASIC 4.5 (BC.EXE, LINK.EXE, BCOM45.LIB, QB.LIB),
REM            TASM 3.0, LIB.EXE, Borland C++ 3.1 (BCC/TLINK for AB2EDIT),
REM            and PKLITE 1.15 (for release packing) on PATH.
REM ========================================================================
IF NOT EXIST OUT MD OUT

ECHO Building AB2EDIT.EXE (Borland C++ 3.1 small model)...
CD SRC\AB2EDIT
BCC -ms -c AB2EDIT.CPP
IF ERRORLEVEL 1 GOTO FAIL
TLINK /c C0S AB2EDIT, ..\..\OUT\AB2EDIT.EXE, , CS.LIB
IF ERRORLEVEL 1 GOTO FAIL
CD ..\..

ECHO Assembling ABASM.ASM (TASM 3.0)...
CD SRC\ASM
TASM ABASM.ASM
IF ERRORLEVEL 1 GOTO FAIL
CD ..\..

ECHO Building REGISTER.EXE (QuickBASIC 4.5)...
CD SRC\REGISTER
BC /O REGISTER.BAS;
IF ERRORLEVEL 1 GOTO FAIL
LINK /EX REGISTER, ..\..\OUT\REGISTER.EXE, NUL, BCOM45.LIB;
IF ERRORLEVEL 1 GOTO FAIL
CD ..\..

ECHO Note: Multi-module QB 4.5 targets (ABRIDGE, ABTOOLS, AB2, WILD, SETTLE,
ECHO AB2TOOLS) link ABASM.OBJ + third-party libs and pack with PKLITE 1.15.
ECHO See README.md or run python3 build.py for full byte-exact verification.
GOTO END
:FAIL
ECHO *** BUILD FAILED ***
:END
