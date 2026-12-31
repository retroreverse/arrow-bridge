' ============================================================================
' ASTART2.BAS - Arrow Bridge II Main Entry, Maintenance, and Title Module
' ============================================================================
TYPE T12
    F0 AS STRING * 2
    F2 AS INTEGER
    F4 AS LONG
    F8 AS INTEGER
    F10 AS INTEGER
END TYPE
TYPE T47
    F0 AS INTEGER
    F2 AS INTEGER
    F4 AS LONG
    F8 AS LONG
    F12 AS LONG
    F16 AS INTEGER
    F18 AS STRING * 4
    F22 AS LONG
    F26 AS STRING * 21
END TYPE
TYPE T52
    F0 AS INTEGER
    F2 AS STRING * 10
    F12 AS INTEGER
    F14 AS LONG
    F18 AS LONG
    F22 AS LONG
    F26 AS LONG
    F30 AS STRING * 16
    F46 AS LONG
    F50 AS INTEGER
END TYPE
TYPE T58
    F0 AS STRING * 17
    F17 AS STRING * 17
    F34 AS INTEGER
    F36 AS INTEGER
    F38 AS STRING * 10
    F48 AS INTEGER
    F50 AS STRING * 8
END TYPE
TYPE T62
    F0 AS STRING * 50
    F50 AS INTEGER
    F52 AS LONG
    F56 AS LONG
    F60 AS INTEGER
END TYPE
TYPE T115
    F0 AS STRING * 20
    F20 AS INTEGER
    F22 AS INTEGER
    F24 AS INTEGER
    F26 AS INTEGER
    F28 AS STRING * 10
    F38 AS INTEGER
    F40 AS INTEGER
    F42 AS INTEGER
    F44 AS LONG
    F48 AS STRING * 2
    F50 AS INTEGER
    F52 AS INTEGER
    F54 AS INTEGER
    F56 AS INTEGER
    F58 AS LONG
    F62 AS LONG
    F66 AS LONG
    F70 AS STRING * 2
    F72 AS INTEGER
    F74 AS INTEGER
    F76 AS STRING * 4
    F80 AS LONG
    F84 AS STRING * 17
    F101 AS STRING * 4
    F105 AS INTEGER
    F107 AS STRING * 8
END TYPE
TYPE T370
    F0 AS STRING * 50
    F50 AS STRING * 50
    F100 AS STRING * 100
    F200 AS STRING * 50
    F250 AS STRING * 30
    F280 AS STRING * 30
    F310 AS STRING * 2
    F312 AS INTEGER
    F314 AS STRING * 2
    F316 AS STRING * 20
    F336 AS INTEGER
    F338 AS INTEGER
    F340 AS STRING * 1
    F341 AS INTEGER
    F343 AS STRING * 1
    F344 AS INTEGER
    F346 AS STRING * 22
    F368 AS INTEGER
END TYPE
TYPE T932
    F0 AS STRING * 30
    F30 AS LONG
    F34 AS LONG
    F38 AS LONG
    F42 AS LONG
    F46 AS LONG
    F50 AS LONG
    F54 AS LONG
    F58 AS INTEGER
    F60 AS INTEGER
    F62 AS INTEGER
    F64 AS INTEGER
    F66 AS INTEGER
    F68 AS INTEGER
    F70 AS STRING * 2
    F72 AS INTEGER
    F74 AS INTEGER
    F76 AS STRING * 10
    F86 AS INTEGER
    F88 AS LONG
    F92 AS INTEGER
    F94 AS INTEGER
    F96 AS INTEGER
    F98 AS INTEGER
    F100 AS STRING * 4
    F104 AS LONG
    F108 AS STRING * 2
    F110 AS INTEGER
    F112 AS INTEGER
    F114 AS STRING * 4
    F118 AS INTEGER
    F120 AS INTEGER
    F122 AS STRING * 2
    F124 AS LONG
    F128 AS STRING * 6
    F134 AS INTEGER
    F136 AS LONG
    F140 AS LONG
    F144 AS INTEGER
    F146 AS INTEGER
    F148 AS STRING * 2
    F150 AS INTEGER
    F152 AS INTEGER
    F154 AS STRING * 2
    F156 AS LONG
    F160 AS STRING * 2
    F162 AS INTEGER
    F164 AS INTEGER
    F166 AS INTEGER
    F168 AS STRING * 24
    F192 AS INTEGER
    F194 AS INTEGER
    F196 AS INTEGER
    F198 AS INTEGER
    F200 AS STRING * 17
    F217 AS INTEGER
    F219 AS INTEGER
    F221 AS INTEGER
    F223 AS INTEGER
    F225 AS INTEGER
    F227 AS INTEGER
    F229 AS INTEGER
    F231 AS INTEGER
    F233 AS INTEGER
    F235 AS LONG
    F239 AS INTEGER
    F241 AS STRING * 8
    F249 AS STRING * 17
    F266 AS INTEGER
    F268 AS INTEGER
    F270 AS INTEGER
    F272 AS INTEGER
    F274 AS INTEGER
    F276 AS INTEGER
    F278 AS INTEGER
    F280 AS INTEGER
    F282 AS STRING * 2
    F284 AS LONG
    F288 AS INTEGER
    F290 AS STRING * 8
    F298 AS STRING * 17
    F315 AS INTEGER
    F317 AS INTEGER
    F319 AS INTEGER
    F321 AS INTEGER
    F323 AS INTEGER
    F325 AS INTEGER
    F327 AS INTEGER
    F329 AS INTEGER
    F331 AS STRING * 2
    F333 AS LONG
    F337 AS INTEGER
    F339 AS STRING * 8
    F347 AS STRING * 17
    F364 AS INTEGER
    F366 AS INTEGER
    F368 AS INTEGER
    F370 AS INTEGER
    F372 AS INTEGER
    F374 AS INTEGER
    F376 AS INTEGER
    F378 AS INTEGER
    F380 AS STRING * 2
    F382 AS LONG
    F386 AS INTEGER
    F388 AS STRING * 44
    F432 AS STRING * 500
END TYPE
DECLARE SUB ArmyBattle (Arg$, Idx%, Num&, Row&, Col&, Amt%, Cnt%, Flg%, Id%, No%)
DECLARE SUB CheckCheat ()
DECLARE SUB DailyMaint ()
DECLARE FUNCTION ReadTileId% (Id%, No%)
DECLARE SUB LoadDropFl (Flg%, Id AS T62, No$)
DECLARE SUB ShowTitleB ()
DECLARE SUB ShowSplash ()
DECLARE SUB AdjustInvQt (Flg$, Id%, No%)
DECLARE FUNCTION RandRange1N% (No$)
DECLARE SUB FormatDateS ()
DECLARE SUB DelaySecond (No!)
DECLARE FUNCTION CalcExpNeed% (No%)
DECLARE SUB SendColorTx (Cnt$, Flg!, Id%, No%)
DECLARE SUB WaitKeyChar ()
DECLARE SUB ReadKeyMenu ()
DECLARE SUB ReadLineStr (Id%, No$)
DECLARE SUB CloseDoorEx ()
DECLARE SUB ShowRegInfo ()
DECLARE SUB LoadDungeon (Id%, No%)
DECLARE FUNCTION CheckTimeUp% (Id%, No%)
DECLARE SUB DrawAnsiBox ()
DECLARE SUB PausePrompt ()
DECLARE SUB LoadPlayers ()
DECLARE FUNCTION CalcStatCrc% (No$)
DECLARE SUB LoadCharRec (Id$, No%)
DECLARE FUNCTION MinIntValue% (No!)
DECLARE SUB SaveArmyRec (Row%, Col%, Amt&, Cnt&, Flg&, Id&, No%)
DECLARE SUB SaveHitR (Id%, No AS T58)
DECLARE SUB ClearScr ()
DECLARE SUB MenuItem (No$)
DECLARE SUB FreeHitS (No%)
DECLARE SUB LoadTown (Amt$, Cnt%, Flg%, Id%, No%)
DECLARE SUB LoadGame ()
DECLARE SUB SaveGame ()
DECLARE SUB ViewHelp ()
DECLARE FUNCTION PadZeroS$ (No$)
DECLARE FUNCTION RegHashS$ (No$)
DECLARE FUNCTION GetMapCh$ (Id%, No%)
DECLARE SUB ShowHdrS (No$)
DECLARE FUNCTION CheckTil% (Flg%, Id%, No%)
DECLARE FUNCTION CalcDays& ()
DECLARE FUNCTION GetInvQt% (Id$, No%)
DECLARE SUB ViewNews (Id%, No%)
DECLARE SUB AreaNote (Amt$, Cnt%, Flg%, Id$, No%)
DECLARE SUB WriteLog (Id$, No$)
DECLARE SUB SendBeep (No$)
DECLARE SUB ViewFile (Cnt$, Flg$, Id%, No%)
DECLARE SUB NewsMenu (No$)
DECLARE SUB GetNodes (No$)
DECLARE SUB SendNotice (Flg$, Id%, No$)
DECLARE SUB OpenComm CDECL ALIAS "_open_comm" (BYVAL A0%, A1%, BYVAL A2%, BYVAL A3%, BYVAL A4%, BYVAL A5&, BYVAL A6%, BYVAL A7%)
DECLARE SUB CloseComm CDECL ALIAS "_close_comm" ()
DECLARE SUB CarrierDetect CDECL ALIAS "_carrier_detect_flag" (BYVAL A0%)
DECLARE SUB ShowConfig ()
COMMON SHARED C0030XXX AS T370, C01A2XXX$(), C01D0XXX AS T932, C0574XXX AS T932, C0918XXX$(), C0946XXX%, C0948XXX%, C094AXXX!(), C0978XXX$
COMMON SHARED C097CXXX%, PAD097EXX AS STRING * 4, C0982XXX AS STRING * 79, C09D2XXX() AS STRING * 20, C0A00XXX$(), C0A2EXXXX$
COMMON SHARED C0A32XXXX$, C0A36XXXX$(), C0A64XXXX() AS STRING * 3, C0A92XXXX$, C0A96XXXX$, C0A9AXXXX$, PAD0A9EXX AS STRING * 62, PAD0ADCXX AS STRING * 17, PAD0AEDXX AS STRING * 16, C0AFEXXXX() AS STRING * 1
COMMON SHARED C0B2CXXXX() AS STRING * 2, PAD0B5AXX AS STRING * 4, C0B5EXXXX$(), C0B8CXXXX$, C0B90XXXX() AS STRING * 80, PAD0BBEXX AS STRING * 8
COMMON SHARED C0BC6XXXX$, C0BCAXXXX$, C0BCEXXXX$, C0BD2XXXX() AS STRING * 20, C0C00XXXX$, C0C04XXXX$, C0C08XXXX$, C0C0CXXXX$, C0C10XXXX$, C0C14XXXX$
COMMON SHARED C0C18XX$, C0C1CXX() AS STRING * 1, C0C4AXX() AS STRING * 16, C0C78XX%(), C0CA6XX%(), C0CD4XX$, C0CD8XX$, C0CDCXX$
COMMON SHARED C0CE0XX$(), C0D0EXX$(), PAD0D3C AS STRING * 2, C0D3EXX%, C0D40XX%, C0D42XX%(), C0D70XX%, C0D72XX%, PAD0D74 AS STRING * 2
COMMON SHARED C0D76XX%, C0D78XX%, PAD0D7A AS STRING * 4, C0D7EXX%(), C0DACXX%, PAD0DAE AS STRING * 2, C0DB0XX%(), PAD0DDE AS STRING * 4
COMMON SHARED C0DE2XX%, C0DE4XX%(), C0E12XX%, PAD0E14 AS STRING * 2, C0E16XX%, C0E18XX%, C0E1AXX%, C0E1CXX%, C0E1EXX%, C0E20XX%
COMMON SHARED PAD0E22 AS STRING * 2, C0E24XX%(), C0E52XX%(), C0E80XX%(), C0EAEXX$(), C0EDCXX%(), C0F0AXX%(), C0F38XX&()
COMMON SHARED C0F66XX%(), C0F94XX%(), C0FC2XXX%(), C0FF0XX%(), C101EXX%, C1020XX%, PAD1022 AS STRING * 2, C1024XX%, C1026XX%
COMMON SHARED PAD1028 AS STRING * 2, C102AXX%(), C1058XX%(), C1086XX%, PAD1088 AS STRING * 6, C108EXX%, PAD1090 AS STRING * 6
COMMON SHARED C1096XX!(), PAD10C4 AS STRING * 2, C10C6XX%(), C10F4XX%, PAD10F6 AS STRING * 4, C10FAXX!, C10FEXX!, C1102XX!
COMMON SHARED PAD1106 AS STRING * 2, C1108XX!, C110CXX%, C110EXX%, C1110XX%, C1112XX%, C1114XX%, C1116XX%, C1118XX%, C111AXX%
COMMON SHARED C111CXX%, C111EXX%, C1120XX!, PAD1124 AS STRING * 4, C1128XX!, C112CXX&
CONST K0 = 0
CONST K1 = 1
CONST K2 = 2
CONST K3 = 3
CONST K4 = 4
CONST K5 = 5
CONST K6 = 6
CONST K7 = 7
CONST K8 = 8
CONST K9 = 9
CONST K10XXXXX = 10
CONST K11XXXXX = 11
CONST K12XXXXX = 12
CONST K13XXXXX = 13
CONST K14XXXXX = 14
CONST K15XXXXX = 15
CONST K16XXXXX = 16
CONST K17XXXXX = 17
CONST K18XXXXX = 18
CONST K19XXXXX = 19
CONST K20XXXXX = 20
CONST K21XXXXX = 21
CONST K22XXXXX = 22
CONST K23XXXXX = 23
CONST K24XXXXX = 24
CONST K25XXXXX = 25
CONST K26XXXXX = 26
CONST K27XXXXX = 27
CONST K28XXXXX = 28
CONST K29XXXXX = 29
CONST K30XXXXX = 30
CONST K31XXXXX = 31
CONST K32XXXXX = 32
CONST K33XXXXX = 33
CONST K34XXXXX = 34
CONST K35XXXXX = 35
CONST K36XXXXX = 36
CONST K37XXXXX = 37
CONST K38XXXXX = 38
CONST K39XXXXX = 39
CONST K40XXXXX = 40
CONST K41XXXXX = 41
CONST K42XXXXX = 42
CONST K43XXXXX = 43
CONST K44XXXXX = 44
DIM SHARED G1136XX AS T62
WIDTH 80, 25
ON ERROR GOTO L20AEXX
'$DYNAMIC
CONST Z0047AXX = 1
DIM SHARED G1174XX&(9), PAD1186 AS STRING * 4, G118AXX AS STRING * 1, PAD118C AS STRING * 4, G1190XX&, PAD1194 AS STRING * 4, G1198XX AS T12
CONST Z005FAXX = 1
DIM C0C1CXX(9) AS STRING * 1, C1096XX!(9)
CONST Z008FAXX = 1
CONST Z008FBXX = 1
DIM C102AXX%(7)
CONST Z00A7AXX = 1
CONST Z00A7BXX = 1
CONST Z00A7CXX = 1
DIM C0BD2XXXX(100) AS STRING * 20
DIM C0CE0XX$(6), C01A2XXX$(6), C094AXXX!(6)
DIM C0C4AXX(17) AS STRING * 16, C0C78XX%(17), C0CA6XX%(17)
DIM C0918XXX$(62), C0D7EXX%(62), C0DE4XX%(62), C0AFEXXXX(62) AS STRING * 1, C0D42XX%(62)
DIM C0DB0XX%(62)
DIM C0EAEXX$(4), C0F66XX%(4), C0F94XX%(4), C0FC2XXX%(4), C0FF0XX%(4)
DIM C0F0AXX%(4), C0E80XX%(4), C0E24XX%(4), C0E52XX%(4), C0EDCXX%(4), C0F38XX&(4)
'$DYNAMIC
DIM SHARED G11A4XX$(7), C0B2CXXXX(8) AS STRING * 2, C0D0EXX$(4)
'$DYNAMIC
DIM SHARED C10C6XX%(80, 25), GA%(3), C0B5EXXXX$(2), C1058XX%(7, 1)
DIM C0A64XXXX(12) AS STRING * 3, C0A36XXXX$(2)
DIM C0B90XXXX(80) AS STRING * 80
DIM C09D2XXX(4) AS STRING * 20
OPEN "ab2.cfg" FOR BINARY SHARED AS #2
IF LOF(2) < 1 THEN
  CLS
  PRINT "AB2.CFG configuration file not defined.  Run AB2TOOLS SETUP"
  END
ELSE
  GET #2, 1, C0030XXX
END IF
CLOSE #2
C0A2EXXXX$ = C0030XXX.F50
C0A2EXXXX$ = RTRIM$(C0A2EXXXX$)
C0CD8XX$ = C0030XXX.F0
C0CD8XX$ = RTRIM$(C0CD8XX$)
C0C0CXXXX$ = C0030XXX.F200
C0E18XX% = 9
GB% = C0030XXX.F312
IF GB% < 1 THEN GB% = 60
IF C0030XXX.F338 < 1 OR C0030XXX.F338 > 9999 THEN C0030XXX.F338 = 1000
IF C0030XXX.F344 < 1 OR C0030XXX.F344 > 99 THEN C0030XXX.F344 = 6
IF C0030XXX.F368 < 1 OR C0030XXX.F368 > 99 THEN C0030XXX.F368 = 3
GC$ = C0030XXX.F316
GC$ = RTRIM$(GC$)
IF C0A2EXXXX$ = "" THEN C0A2EXXXX$ = "*"
C0C0CXXXX$ = RTRIM$(LTRIM$(C0C0CXXXX$))
IF RIGHT$(C0C0CXXXX$, 1) <> "\" THEN C0C0CXXXX$ = C0C0CXXXX$ + "\"
GD$ = RTRIM$(UCASE$(C0CD8XX$))
GE$ = ""
FOR GF% = 1 TO LEN(GD$)
  GE$ = GE$ + CHR$(ASC(MID$(GD$, GF%, 1)) + GF%)
NEXT
IF GE$ = "SKFLFXK(UY[Qg" OR GE$ = "UGUEUN`)" OR GE$ = "FF2EWJ'J[KOe" OR GE$ = "DCWEQOU(]8+N_OSe" THEN GD$ = ""
C0C14XXXX$ = RTRIM$(UCASE$(C0A2EXXXX$)) + "*" + GD$
IF LEN(C0C14XXXX$) < 18 THEN C0C14XXXX$ = C0C14XXXX$ + SPACE$(18 - LEN(C0C14XXXX$))
FOR GF% = 1 TO 6
  READ C0CE0XX$(GF%)
NEXT
FOR GF% = 1 TO 8
  READ C0B2CXXXX(GF%)
NEXT
FOR GF% = 1 TO 17
  READ C0C4AXX(GF%), C0C78XX%(GF%), C0CA6XX%(GF%)
NEXT
FOR GF% = 1 TO 6
  READ C01A2XXX$(GF%), C094AXXX!(GF%)
NEXT
FOR GF% = 0 TO 3
  READ C0D0EXX$(GF%)
NEXT
FOR GF% = 1 TO 12
  READ C0A64XXXX(GF%)
NEXT
FOR GF% = 1 TO 4
  READ C09D2XXX(GF%)
NEXT
FOR GF% = 0 TO 2
  READ C0A36XXXX$(GF%)
NEXT
FOR GF% = 1 TO 9
  READ C0C1CXX(GF%), C1096XX!(GF%)
NEXT
G11A% = 0
C0A9AXXXX$ = "items.dat"
OPEN C0C0CXXXX$ + C0A9AXXXX$ FOR INPUT SHARED AS #2
DO WHILE NOT EOF(2)
  G11A% = G11A% + 1
  INPUT #2, C0918XXX$(G11A%), C0AFEXXXX(G11A%), C0D7EXX%(G11A%), C0DE4XX%(G11A%), C0DB0XX%(G11A%), G11B%, C0D42XX%(G11A%)
LOOP
C0918XXX$(0) = "none"
CLOSE #2
C0A9AXXXX$ = "keywords.dat"
OPEN C0C0CXXXX$ + C0A9AXXXX$ FOR INPUT SHARED AS #2
FOR GF% = 1 TO 2
  LINE INPUT #2, C0B5EXXXX$(GF%)
NEXT
CLOSE #2
C0982XXX = STRING$(79, "─")
G11C$ = " gold"
G11E2$ = " damage"
C0BCEXXXX$ = "[None]"
G11E6$ = "Insufficient Funds"
G11EA$ = "Which"
G11EE% = 0
C0E1AXX% = 0
IF COMMAND$ <> "" THEN
  FOR GF% = 1 TO LEN(COMMAND$)
    IF MID$(COMMAND$, GF%, 1) = "/" THEN
      G11A% = GF% + 1
      DO WHILE LEN(COMMAND$) >= G11A% AND MID$(COMMAND$, G11A%, 1) <> " "
        G11A% = G11A% + 1
      LOOP
      G11F2XXXXXXXX$ = MID$(COMMAND$, GF% + 1, G11A% - GF% - 1)
      IF G11F2XXXXXXXX$ = "LOCAL" THEN G11EE% = 1
      IF G11F2XXXXXXXX$ = "DAILY" THEN G11F6Y% = 1: G11EE% = 1
      IF LEFT$(G11F2XXXXXXXX$, 4) = "NODE" THEN C0E1AXX% = VAL(RIGHT$(G11F2XXXXXXXX$, LEN(G11F2XXXXXXXX$) - 4))
      IF LEFT$(G11F2XXXXXXXX$, 1) = "P" THEN
        G11F8XXXXXXXX$ = RTRIM$(RIGHT$(G11F2XXXXXXXX$, LEN(G11F2XXXXXXXX$) - 1))
        IF RIGHT$(G11F8XXXXXXXX$, 1) <> "\" THEN G11F8XXXXXXXX$ = G11F8XXXXXXXX$ + "\"
      END IF
    END IF
  NEXT
END IF
IF G11EE% = 0 THEN
  IF C0E1AXX% = 0 THEN C0E1AXX% = 1
  CALL LoadDropFl(C0E1AXX%, G1136XX, G11F8XXXXXXXX$)
  OPEN C0C0CXXXX$ + "ab2nodes.cfg" FOR RANDOM SHARED AS #2
  GET #2, C0E1AXX%, G1198XX
  CLOSE #2
ELSE
  CLS
END IF
C0D70XX% = G1136XX.F50
C112CXX& = G1136XX.F52
C10FEXX! = G1136XX.F56
IF GB% < C10FEXX! THEN C10FEXX! = GB%
C0BCAXXXX$ = G1136XX.F0
C0BCAXXXX$ = RTRIM$(C0BCAXXXX$)
G11FCXXXXXXXX% = G1136XX.F60
IF C10FEXX! = 0 THEN C10FEXX! = -1
CALL LoadGame
CALL LoadPlayers
C0A9AXXXX$ = ""
C10FAXX! = TIMER
IF G11EE% = 1 AND G11F6Y% = 0 THEN
  G11FCXXXXXXXX% = 1
  CALL SendColorTx("Enter Name;", 15, 5, 1)
  CALL ReadLineStr(17, "")
  C0BCAXXXX$ = C0978XXX$
  C0E1AXX% = 0
  C0D70XX% = 0
  C10FEXX! = GB%
  C112CXX& = 0
END IF
G1190XX& = C112CXX&
IF G1198XX.F4 > 0 THEN G1190XX& = G1198XX.F4
IF G1198XX.F10 > 0 AND G1190XX& > 38400 THEN
  PRINT "Warning: Baud rate exceeds 38400 for FOSSIL mode, re-assigning rate to 38400"
END IF
CALL CarrierDetect(0)
IF C112CXX& > 0 THEN
  CALL OpenComm(C0D70XX%, G1198XX.F2, 8, 0, 1, G1190XX&, G1198XX.F8, G1198XX.F10)
END IF
IF G11FCXXXXXXXX% = 0 AND G11F6Y% = 0 THEN
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Arrowbridge requires ANSI emulation", 7, 0, 0)
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Continue (Y/n);", 7, 0, 0)
  CALL ReadKeyMenu
  IF C0978XXX$ = "N" THEN CALL ShowRegInfo
  G11FCXXXXXXXX% = 1
END IF
G11A% = 0
G1240XXXXX% = 0
C0DACXX% = 1
OPEN "I", #2, C0C0CXXXX$ + "ab2nodes.abr"
IF C0DACXX% = 1 THEN
  DIM C0A00XXX$(100)
  DO WHILE NOT EOF(2)
    LINE INPUT #2, G11F2XXXXXXXX$
    G1240XXXXX% = G1240XXXXX% + 1
    G11A% = G11A% + 1
    IF G11A% = 5 OR G11A% = 1 THEN
      G11A% = 1
      G1242XXXXXXXXXXXXXXXXXXX% = VAL(G11F2XXXXXXXX$)
      IF G1242XXXXXXXXXXXXXXXXXXX% < 1 OR G1242XXXXXXXXXXXXXXXXXXX% > 99 THEN
        G1242XXXXXXXXXXXXXXXXXXX% = 0
      END IF
    END IF
    IF G11A% = 2 AND G1242XXXXXXXXXXXXXXXXXXX% <> 0 THEN C0A00XXX$(G1242XXXXXXXXXXXXXXXXXXX%) = G11F2XXXXXXXX$
    IF G11A% = 3 AND G1242XXXXXXXXXXXXXXXXXXX% <> 0 THEN
      IF G1244XXXXXXXXXXXXXXXXXXX% = G1242XXXXXXXXXXXXXXXXXXX% THEN G1246XXXXXXXXXXXXXXXXXXX$ = G11F2XXXXXXXX$
      IF G11F2XXXXXXXX$ = GC$ AND GC$ <> "" AND G1242XXXXXXXXXXXXXXXXXXX% <> 0 THEN
        G1244XXXXXXXXXXXXXXXXXXX% = G1242XXXXXXXXXXXXXXXXXXX%
        C1020XX% = 1
        COLOR 9
        PRINT
        PRINT "Active network detected - "; GC$
        CALL DelaySecond(1)
      END IF
    END IF
  LOOP
  CLOSE #2
  C0A32XXXX$ = STR$(G1244XXXXXXXXXXXXXXXXXXX%)
END IF
C0DACXX% = 0
CALL ClearScr
IF DATE$ <> C0B8CXXXX$ THEN
  CALL DailyMaint
  IF G11F6Y% = 1 THEN G11F6Y% = 2
END IF
IF G11F6Y% > 0 THEN
  IF G11F6Y% = 1 THEN COLOR 12: PRINT "Daily maintenance has already been performed for today"
  END
END IF
C0A92XXXX$ = DATE$
C0C08XXXX$ = C0BCAXXXX$
CALL ShowSplash
CALL ShowTitleB
CALL GetNodes("Travelling")
G1252XXXXXXXXXXXXXXXXXXX% = LEN(C0BCAXXXX$)
IF G1252XXXXXXXXXXXXXXXXXXX% < 17 THEN C0BCAXXXX$ = C0BCAXXXX$ + SPACE$(17 - G1252XXXXXXXXXXXXXXXXXXX%)
GF% = CalcStatCrc%(C0BCAXXXX$)
IF GF% > 0 THEN GOTO L190AXXXXXXXXXXXXXXXXXXX
G1256XXXXXXXXXXXXXXXXXXX% = 1
G1258XXXXXXXXXXXXXXXXXXX% = 0
CALL LoadGame
FOR GF% = 1 TO C1026XX%
  IF LEFT$(C0BD2XXXX(GF%), 1) = "#" AND G1258XXXXXXXXXXXXXXXXXXX% = 0 THEN G1258XXXXXXXXXXXXXXXXXXX% = GF%
NEXT
IF G1258XXXXXXXXXXXXXXXXXXX% = 0 THEN C1026XX% = C1026XX% + 1: G1258XXXXXXXXXXXXXXXXXXX% = C1026XX%
C0BD2XXXX(G1258XXXXXXXXXXXXXXXXXXX%) = C0BCAXXXX$ + "aaa"
IF C1026XX% > 100 THEN
  CALL ClearScr
  CALL SendColorTx("Players exceed 100.  Beg thy sysop to delete old players!", 31, 1, 1)
  CALL PausePrompt
  CALL ShowRegInfo
END IF
CALL SaveGame
C0E24XX%(1) = 1
GOSUB 23000
C0EAEXX$(1) = C0BCAXXXX$
C01D0XXX.F0 = C0C08XXXX$
C110CXX% = C0030XXX.F338
C01D0XXX.F30 = 200
C01D0XXX.F94 = 8
C0E52XX%(1) = CheckTil%(1, C0F0AXX%(1), 0)
FOR GF% = 2 TO 4
  C0E52XX%(GF%) = 0
NEXT
CALL AdjustInvQt(C01D0XXX.F432, 102, 9)
CALL AdjustInvQt(C01D0XXX.F432, 101, 9)
CALL LoadTown(G1284XXXXXXXXXXXXXXXXXXX$, G1288XXXXXXXXXXXXXXXXXXX%, G128AXXXXXXXXXXXXXXXXXXX%, 1, 3)
C1112XX% = G1288XXXXXXXXXXXXXXXXXXX%
C1118XX% = G128AXXXXXXXXXXXXXXXXXXX%
G128CXXXXXXXXXXXXXXXXXXX$ = C0C0CXXXX$ + "maps\notices." + LTRIM$(STR$(G1258XXXXXXXXXXXXXXXXXXX%))
OPEN "A", #2, G128CXXXXXXXXXXXXXXXXXXX$
CLOSE #2
KILL G128CXXXXXXXXXXXXXXXXXXX$
G128CXXXXXXXXXXXXXXXXXXX$ = C0C0CXXXX$ + "maps\daily." + LTRIM$(STR$(G1258XXXXXXXXXXXXXXXXXXX%))
OPEN "A", #2, G128CXXXXXXXXXXXXXXXXXXX$
CLOSE #2
KILL G128CXXXXXXXXXXXXXXXXXXX$
G1290XXXXXXXXXXXXXXXXXXX$ = CHR$(100)
OPEN C0C0CXXXX$ + "quickmsg.abr" FOR BINARY SHARED AS #2
PUT #2, G1258XXXXXXXXXXXXXXXXXXX%, G1290XXXXXXXXXXXXXXXXXXX$
CLOSE #2
OPEN C0C0CXXXX$ + "playdng\dngitems." + LTRIM$(STR$(G1258XXXXXXXXXXXXXXXXXXX%)) FOR OUTPUT AS #2
CLOSE #2
G118AXX = CHR$(1)
OPEN C0C0CXXXX$ + "advstats.abr" FOR BINARY SHARED AS #2
FOR GF% = 1 TO 99
  PUT #2, 100 * G1258XXXXXXXXXXXXXXXXXXX% + GF% - 100, G118AXX
NEXT
G118AXX = CHR$(4)
PUT #2, 100 * G1258XXXXXXXXXXXXXXXXXXX% + G1258XXXXXXXXXXXXXXXXXXX% - 100, G118AXX
CLOSE #2
CALL DrawAnsiBox
L190AXXXXXXXXXXXXXXXXXXX:
C0BC6XXXX$ = C0BCAXXXX$
CALL LoadCharRec(C0BC6XXXX$, G1294XXXXXXXXXXXXXXXXXX%)
CALL CheckCheat
C108EXX% = G1294XXXXXXXXXXXXXXXXXX%
C01D0XXX = C0574XXX
C1112XX% = C01D0XXX.F58
C1118XX% = C01D0XXX.F60
C0948XXX% = C0F0AXX%(1)
C0E12XX% = C01D0XXX.F217
CALL CloseDoorEx
C110CXX% = C0030XXX.F338
IF C01D0XXX.F76 = DATE$ AND G1256XXXXXXXXXXXXXXXXXXX% = 0 THEN
  C110CXX% = C01D0XXX.F74
ELSE
  OPEN C0C0CXXXX$ + "\playdng\joust." + LTRIM$(STR$(C108EXX%)) FOR OUTPUT LOCK READ AS #2
  PRINT #2, "*"
  CLOSE #2
  C01D0XXX.F120 = 0
  C01D0XXX.F152 = 0
  C01D0XXX.F94 = C01D0XXX.F94 AND 253
  C01D0XXX.F144 = 0
  C01D0XXX.F150 = 0
  CALL DrawAnsiBox
END IF
C0D40XX% = C110CXX%
G1296! = INT(C10FEXX! - (TIMER - C10FAXX!) / 60) - 1
IF GB% < G1296! THEN G1296! = GB%
IF G1296! < 0 THEN
  CALL ClearScr
  CALL SendColorTx("Thou has no time left!", 10, 1, 1)
  CALL PausePrompt
  END
END IF
G1284XXXXXXXXXXXXXXXXXXX$ = TIME$
G12A6% = VAL(G1284XXXXXXXXXXXXXXXXXXX$)
IF G12A6% < 12 THEN G12A8$ = " am" ELSE G12A8$ = " pm"
IF G12A6% > 12 THEN G12A6% = G12A6% - 12
CALL WriteLog("~02" + RTRIM$(C0BCAXXXX$) + " ~07entered the realm at~03" + STR$(G12A6%) + MID$(G1284XXXXXXXXXXXXXXXXXXX$, 3, 3) + G12A8$, "daily")
G12B4XXXXXX% = 0
CALL ViewNews(1, C108EXX%)
IF C112CXX& > 0 THEN
  CALL CloseComm
END IF
OPEN C0C0CXXXX$ + "lineinfo." + LTRIM$(STR$(C0E1AXX%)) FOR OUTPUT LOCK WRITE AS #2
PRINT #2, C0BCAXXXX$
PRINT #2, C10FAXX!
PRINT #2, 1
PRINT #2, C0C08XXXX$
PRINT #2, C0A92XXXX$
PRINT #2, 0
PRINT #2, C0D40XX%
CLOSE #2
CHAIN "wild"
END
23000
DO WHILE C0F0AXX%(1) = 0
  CALL ClearScr
  CALL SendColorTx("Choose thy class :", 15.4, 1, 1)
  CALL SendColorTx("", 0, 0, 0)
  CALL MenuItem("1 Knight")
  CALL MenuItem("2 Thief")
  CALL MenuItem("3 Wizard")
  CALL MenuItem("4 Ranger")
  CALL MenuItem("5 Cleric")
  CALL MenuItem("6 Archer")
  CALL SendColorTx("", 0, 0, 0)
  CALL MenuItem("Help")
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Which;", 15, 0, 0)
  CALL ReadKeyMenu
  IF C0978XXX$ = "H" THEN
    CALL ClearScr
    CALL ViewFile(C0C0CXXXX$ + "ab2.txt", "CHARACTER CLASSES", 12, 0)
    CALL PausePrompt
  ELSE
    C1128XX! = VAL(C0978XXX$)
    IF C1128XX! > 0 AND C1128XX! < 7 THEN C0F0AXX%(1) = C1128XX!
  END IF
LOOP
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("What is thy sex (M/f);", 13, 0, 0)
CALL ReadKeyMenu
IF C0978XXX$ = "F" THEN C01D0XXX.F233 = 1
RETURN
L20AEXX:
IF ERR = 70 THEN CALL DelaySecond(1): RESUME
IF ERR = 53 AND C0DACXX% = 1 THEN C0DACXX% = 2: RESUME NEXT
G1338XXXX$ = ""
IF ERR = 53 THEN
  G1338XXXX$ = "File Not Found"
  IF C0A9AXXXX$ <> "" THEN G1338XXXX$ = G1338XXXX$ + " " + RTRIM$(C0A9AXXXX$)
END IF
IF ERR = 76 THEN G1338XXXX$ = "Path Not Found"
CALL SendColorTx("Error #" + STR$(ERR) + " in Arrowbridge;", 15, 23, 1)
IF G1338XXXX$ <> "" THEN CALL SendColorTx(" (" + G1338XXXX$ + ")", 15, 0, 0)
SLEEP 3
IF C112CXX& > 0 THEN
  CALL CloseComm
END IF
END
DATA "2Sunrise","4Morning","3Midday","5Afternoon","2Twilight","9SUNSET"
DATA "NN","NW","NE","WW","EE","SW","SE","SS"
DATA "A Torchlight    ",5,2
DATA "B Open Chest    ",7,2
DATA "C Magic Missile ",7,1
DATA "D Sleep         ",8,1
DATA "E Fireflash     ",50,1
DATA "F Lightning Bolt",60,1
DATA "G Disease       ",100,2
DATA "H Dispel Magic  ",130,2
DATA "I Wizard's Eye  ",160,2
DATA "1 Cure          ",5,2
DATA "2 Awaken        ",8,1
DATA "3 Heal          ",15,3
DATA "4 Turn Dead     ",10,1
DATA "5 Earthquake    ",70,1
DATA "6 Curse         ",120,2
DATA "7 Dispel Magic  ",130,2
DATA "8 Resurrect     ",240,2
DATA "Knight",1.3,"Thief ",.7,"Wizard",.6,"Ranger",1,"Cleric",.8,"Archer",.8
DATA "Fine    ","Cloudy  ","Rainy   ","Stormy  "
DATA "Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"
DATA "Assassin","Henchman","Bank Henchman","Destructor"
DATA "Outpost","Fort","Castle"
DATA "ç", 5,"¥", 6,"╞", 7, "Γ", 9, "Θ", 10, "≈", 11, "Ä", 12, "¢", 13, "τ", 14
CONST Z2289AXXXXX = 1

' Resolve an army-vs-army battle and display combat results.
SUB ArmyBattle (TextStrV$, ItemIdxV%, CountLvV&, GoldAmtV&, ValueLvV&, TypeIdxV%, NodeNumV%, CharIdxV%, FlagVal%, OptCode%)
DIM VEXXXXX!, ValueVal!, ValueNum&, ValueIdx!, ValueStr&
CONST Z2294AXXX = 1
CONST Z2294B = 1
DIM ActiveVal$(1)
DIM ActiveNum&(4)
IF C01D0XXX.F50 > 0 THEN ValueRec& = 1
ValueBuf& = 0
ValueFlg& = 0
ActiveVal$(1) = "Yes"
ActiveVal$(0) = "No "
FOR ValuePos& = 1 TO 4 STEP 1
  ValueTxt& = 1
NEXT
ValueCnt& = C01D0XXX.F38 * 1 + C01D0XXX.F42 * 3 + C01D0XXX.F46 * 6
ValueAmt& = CountLvV& * 1 + GoldAmtV& * 3 + ValueLvV& * 6
ValueTmp& = ValueCnt&
IF ValueAmt& < ValueCnt& THEN ValueTmp& = ValueAmt&
ValidVal& = CountLvV& + GoldAmtV& + ValueLvV&
IF CalcDays& > ValidVal& THEN ValidVal& = CalcDays&
IF OptCode% > 0 THEN
  IF ValueRec& = 1 THEN
    ValidNum& = 1
  END IF
END IF
ValueNum& = CountLvV& * 1 + GoldAmtV& * 3 + ValueLvV& * 6
ValueNum& = ValueNum& * 5
DO WHILE CalcDays& <> 0 AND CountLvV& + GoldAmtV& + ValueLvV& <> 0
  IF C01D0XXX.F50 > 0 AND OptCode% > 0 AND OptCode% < 4 THEN
    IF ValidNum& = 1 THEN
      FlagVal% = MinIntValue%(CSNG((4 - OptCode%) * C01D0XXX.F50)) + FlagVal% - 1
      IF FlagVal% > 100 THEN FlagVal% = 100: CharIdxV% = 0: NodeNumV% = NodeNumV% AND 1
      IF MinIntValue%(CSNG((110 - FlagVal%) \ 10)) = 1 THEN
        Valu& = MinIntValue%(5)
        SELECT CASE Valu&
        CASE 1
          IF CharIdxV% > 0 THEN CharIdxV% = CharIdxV% - 1
        CASE 2
          IF NodeNumV% AND 2 THEN NodeNumV% = NodeNumV% AND 1
        END SELECT
      END IF
    END IF
  END IF
  IF CharIdxV% > 0 THEN
    FOR ValuePos& = 1 TO 4 STEP 1
      IF ActiveNum&(ValuePos&) = 1 THEN
        IF C01D0XXX.F50 > 0 THEN
          IF MinIntValue%(2) = 1 THEN
            C01D0XXX.F50 = C01D0XXX.F50 - 1
          END IF
        ELSEIF C01D0XXX.F46 > 0 THEN
          C01D0XXX.F46 = C01D0XXX.F46 - MinIntValue%(60)
          IF C01D0XXX.F46 < 0 THEN C01D0XXX.F46 = 0
        ELSE
          C01D0XXX.F38 = C01D0XXX.F38 - MinIntValue%(60)
          C01D0XXX.F42 = C01D0XXX.F42 - MinIntValue%(3)
          IF C01D0XXX.F38 < 0 THEN C01D0XXX.F38 = 0
          IF C01D0XXX.F42 < 0 THEN C01D0XXX.F42 = 0
        END IF
      ELSE
        IF MinIntValue%(3) = 1 THEN ActiveNum&(ValuePos&) = 1
      END IF
    NEXT
  END IF
  ValueIdx! = (NodeNumV% * .2 + OptCode% * .2) * (100 - FlagVal%) / 100 + 1
  VCAX& = 20
  IF C01D0XXX.F50 > 0 AND OptCode% > 0 AND FlagVal% > 60 THEN VCAX& = VCAX& \ 2
  VEXXXXX! = ValueTmp& \ VCAX& + 1
  IF C102AXX%(6) = VCEX& THEN VEXXXXX! = VEXXXXX! * 1.2
  IF C01D0XXX.F38 > 0 THEN
    Vali& = C01D0XXX.F42 * 20 / C01D0XXX.F38
  ELSE
    Vali& = 0
  END IF
  IF Vali& > 1 THEN Vali& = 1
  VEXXXXX! = VEXXXXX! * (Vali& * .20000000298023224# + 1)
  ValueVal! = ValueTmp& * ValueIdx! \ VCAX& + 1
  IF CountLvV& > 0 THEN
    Vali& = GoldAmtV& * 20 / CountLvV&
  ELSE
    Vali& = 0
  END IF
  IF Vali& > 1 THEN Vali& = 1
  ValueVal! = ValueVal! * (Vali& * .20000000298023224# + 1)
  DO WHILE VEXXXXX! > 0 AND CountLvV& + GoldAmtV& + ValueLvV& > 0
    Valu& = MinIntValue%(20)
    SELECT CASE Valu&
    CASE 1
      VarV& = 2
    CASE 2
      VarV& = 3
    CASE ELSE
      VarV& = 1
    END SELECT
    SELECT CASE VarV&
    CASE 1
      IF CountLvV& > 0 THEN
        CountLvV& = CountLvV& - 6
        IF CountLvV& < 0 THEN CountLvV& = 0
        VEXXXXX! = VEXXXXX! - 6
        ValueStr& = ValueStr& + 6
      END IF
    CASE 2
      IF GoldAmtV& > 0 THEN
        GoldAmtV& = GoldAmtV& - 2
        IF GoldAmtV& < 0 THEN GoldAmtV& = 0
        VEXXXXX! = VEXXXXX! - 6
        ValueStr& = ValueStr& + 6
      END IF
    CASE 3
      IF ValueLvV& > 0 THEN
        ValueLvV& = ValueLvV& - 6
        IF ValueLvV& < 0 THEN ValueLvV& = 0
        VEXXXXX! = VEXXXXX! - 6
        ValueStr& = ValueStr& + 6
      END IF
    END SELECT
  LOOP
  DO WHILE ValueVal! > 0 AND CalcDays& > 0
    Valu& = MinIntValue%(20)
    SELECT CASE Valu&
    CASE 1
      VarV& = 2
    CASE 2
      VarV& = 3
    CASE ELSE
      VarV& = 1
    END SELECT
    SELECT CASE VarV&
    CASE 1
      IF C01D0XXX.F38 > 0 THEN
        C01D0XXX.F38 = C01D0XXX.F38 - 6
        IF C01D0XXX.F38 < 0 THEN C01D0XXX.F38 = 0
        ValueVal! = ValueVal! - 6
      END IF
    CASE 2
      IF C01D0XXX.F42 > 0 THEN
        C01D0XXX.F42 = C01D0XXX.F42 - 2
        IF C01D0XXX.F42 < 0 THEN C01D0XXX.F42 = 0
        ValueVal! = ValueVal! - 6
      END IF
    CASE 3
      IF C01D0XXX.F46 > 0 THEN
        C01D0XXX.F46 = C01D0XXX.F46 - 6
        IF C01D0XXX.F46 < 0 THEN C01D0XXX.F46 = 0
        ValueVal! = ValueVal! - 6
      END IF
    END SELECT
  LOOP
LOOP
IF CalcDays& > 0 THEN
  TypeIdxV% = 1
ELSE
  TypeIdxV% = 0
END IF
END SUB
CONST Z30CBA = 1

' Verify player stat checksums and log any detected tampering to COORD.LOG.
SUB CheckCheat
IF C1020XX% = 1 AND VAL(C0A32XXXX$) > 1 THEN
  AuxVa$ = C0574XXX.F200
  AuxVa$ = RTRIM$(AuxVa$) + " (" + LTRIM$(C0A32XXXX$) + ")"
  C0978XXX$ = DATE$
  CALL FormatDateS
  AuxVa$ = C0978XXX$ + " " + AuxVa$
  IF CalcExpNeed%(1) <> C0574XXX.F192 THEN
    CALL SendNotice(AuxVa$ + " has modified gold", 1, "coord.log")
    C0574XXX.F192 = CalcExpNeed%(1)
  END IF
  IF CalcExpNeed%(2) <> C0574XXX.F194 THEN
    CALL SendNotice(AuxVa$ + " has modified experience or level", 1, "coord.log")
    C0574XXX.F194 = CalcExpNeed%(2)
  END IF
  IF CalcExpNeed%(3) <> C0574XXX.F196 THEN
    CALL SendNotice(AuxVa$ + " has modified armies", 1, "coord.log")
    C0574XXX.F196 = CalcExpNeed%(3)
  END IF
  IF CalcExpNeed%(4) <> C0574XXX.F198 THEN
    CALL SendNotice(AuxVa$ + " has modified possessions", 1, "coord.log")
    C0574XXX.F198 = CalcExpNeed%(4)
  END IF
END IF
END SUB

' Run Arrow Bridge II daily maintenance and data-file integrity checks.
SUB DailyMaint
DIM VerV AS T58, Vote AS STRING * 10
CONST Z33AAA = 1
DIM CharV$(20), VRow&, VCol&, VIdx&, VCnt&, PADFF8C AS STRING * 4, VLen&, VMax&
CONST Z33C2A = 1
DIM Align%(40), CopyV%(26), VBuf AS STRING * 4, VStr&, PADFF54 AS STRING * 4, VNum&, VarN&, PADFF44 AS STRING * 8, VarI&, VarS&, VecVa AS T115, VerVa AS STRING * 2, PADFEC2 AS STRING * 4, VoteV AS T47, VPosV AS T52
CONST Z33F4A = 1
CONST Z33F4B = 1
CONST Z33F4C = 1
CONST Z33F4D = 1
CONST Z33F4E = 1
CALL ClearScr
CALL SendColorTx("Performing Daily Maintenance...;", 14, 0, 0)
CALL SendColorTx("Please wait", 29, 0, 0)
PRINT
COLOR 7
OPEN C0C0CXXXX$ + "abdaily.log" FOR APPEND LOCK WRITE AS #9
PRINT "■ Checking data file integrity"
VRowV% = 1
VColV% = 0
OPEN C0C0CXXXX$ + "DATA.ABR" FOR INPUT SHARED AS #2
DO WHILE NOT EOF(2)
  Accum$ = INPUT$(1, #2)
  IF NOT EOF(2) THEN BntyV$ = INPUT$(1, #2)
  VColV% = ASC(Accum$) * 255 + ASC(BntyV$) - 32640 XOR VColV%
LOOP
CLOSE #2
IF VColV% <> -25231 THEN VRowV% = 0
VColV% = 0
OPEN C0C0CXXXX$ + "ITEMS.DAT" FOR INPUT SHARED AS #2
DO WHILE NOT EOF(2)
  Accum$ = INPUT$(1, #2)
  IF NOT EOF(2) THEN BntyV$ = INPUT$(1, #2)
  VColV% = ASC(Accum$) * 255 + ASC(BntyV$) - 32640 XOR VColV%
LOOP
CLOSE #2
IF VColV% <> 9313 THEN VRowV% = 0
VColV% = 0
OPEN C0C0CXXXX$ + "JOUST.DAT" FOR INPUT SHARED AS #2
DO WHILE NOT EOF(2)
  Accum$ = INPUT$(1, #2)
  IF NOT EOF(2) THEN BntyV$ = INPUT$(1, #2)
  VColV% = ASC(Accum$) * 255 + ASC(BntyV$) - 32640 XOR VColV%
LOOP
CLOSE #2
IF VColV% <> -27188 THEN VRowV% = 0
VColV% = 0
OPEN C0C0CXXXX$ + "AB2MON.DAT" FOR INPUT SHARED AS #2
DO WHILE NOT EOF(2)
  Accum$ = INPUT$(1, #2)
  IF NOT EOF(2) THEN BntyV$ = INPUT$(1, #2)
  VColV% = ASC(Accum$) * 255 + ASC(BntyV$) - 32640 XOR VColV%
LOOP
CLOSE #2
IF VColV% <> -26549 THEN VRowV% = 0
IF VRowV% = 0 THEN
  Accum$ = "  > File Integrity Violated - Aborting!"
  COLOR 12
  GOSUB L6F00
  CLOSE #9
  CALL DelaySecond(10)
  CALL ShowRegInfo
END IF
C0978XXX$ = DATE$
CALL FormatDateS
CALL WriteLog("~06" + C0978XXX$, "daily")
IF C1020XX% = 1 THEN
  PRINT "■ Announcing leaders"
  IF VAL(C0A32XXXX$) = 1 THEN
    OPEN C0C0CXXXX$ + "king.abr" FOR BINARY AS #4
    CLOSE #4
    OPEN C0C0CXXXX$ + "king.abr" FOR INPUT LOCK READ WRITE AS #4
    IF NOT EOF(4) THEN
      LINE INPUT #4, Accum$
    ELSE
      Accum$ = ""
    END IF
    CLOSE #4
    IF LEN(Accum$) > 5 THEN
      CALL WriteLog(Accum$, "daily")
      CALL SendNotice(Accum$, 100, "daily.log")
    END IF
  END IF
END IF
PRINT "■ Purging log files"
C0A9AXXXX$ = "death.log"
GOSUB L6F4A
C0A9AXXXX$ = "daily.log"
GOSUB L6F4A
C0A9AXXXX$ = ""
IF C1020XX% = 1 THEN
  PRINT "■ Checking for lost attacks"
  VNum& = VAL(LEFT$(DATE$, 2)) * 3D+01 + (VAL(RIGHT$(DATE$, 4)) * 365 - 728905#) + VAL(MID$(DATE$, 4, 2))
  OPEN C0C0CXXXX$ + "ibbs\attacks.net" FOR RANDOM SHARED AS #10
  FOR VLenV% = 1 TO C111EXX%
    GET #10, VLenV%, VPosV
    VMaxV% = VPosV.F0
    Vote = VPosV.F2
    VStr& = VAL(LEFT$(Vote, 2)) * 3D+01 + (VAL(RIGHT$(Vote, 4)) * 365 - 728905#) + VAL(MID$(Vote, 4, 2))
    VMinV% = 15
    IF VPosV.F12 > 0 AND VPosV.F12 < 100 THEN
      OPEN C0C0CXXXX$ + "\ibbs\dates.net" FOR BINARY AS #8
      GET #8, VPosV.F12 * 2, VerVa
      IF RIGHT$(VerVa, 1) = "*" THEN
        VMinV% = ASC(LEFT$(VerVa, 1)) / 5
      END IF
      CLOSE #8
    END IF
    VMinV% = VMinV% + 5
    IF VMinV% < 7 THEN VMinV% = 7
    IF VMinV% > 30 THEN VMinV% = 30
    IF VNum& - VStr& > VMinV% THEN
      CopyN$ = MKL$(VPosV.F14) + MKL$(VPosV.F18) + MKL$(VPosV.F22) + MKL$(VPosV.F26) + MKL$(VPosV.F46)
      IF VMaxV% > 0 AND VMaxV% <= C1026XX% AND VPosV.F50 = RandRange1N%(CopyN$) THEN
        OPEN C0C0CXXXX$ + "players.abr" FOR RANDOM SHARED AS #4 LEN = 1000
        GET #4, VMaxV%, C0574XXX
        C0574XXX.F38 = C0574XXX.F38 + VPosV.F14
        C0574XXX.F42 = C0574XXX.F42 + VPosV.F18
        C0574XXX.F46 = C0574XXX.F46 + VPosV.F22
        C0574XXX.F50 = C0574XXX.F50 + VPosV.F26
        C0574XXX.F196 = CalcExpNeed%(3)
        PUT #4, VMaxV%, C0574XXX
        CLOSE #4
        IF VPosV.F12 < 0 OR VPosV.F12 > 99 THEN VPosV.F12 = 0
        CALL AreaNote("~11An Army has arrived:~13" + STR$(VPosV.F14) + " Guards," + STR$(VPosV.F18) + " Cmd's," + STR$(VPosV.F22) + " Bowmen," + STR$(VPosV.F26) + " Catapults", VMaxV%, 12, "Lost Attack from " + C0A00XXX$(VPosV.F12), 1)
      END IF
      VPosV.F0 = 0
      PUT #10, VLenV%, VPosV
    END IF
  NEXT
  CLOSE #10
END IF
PRINT "■ Updating daily maintenance flag"
CALL LoadGame
IF LEFT$(C0BD2XXXX(C1026XX%), 1) = "#" THEN C1026XX% = C1026XX% - 1
C0B8CXXXX$ = DATE$
CALL LoadDungeon(10, 10)
FOR VBufVa% = 1 TO 7
  VStrVa% = MinIntValue%(CSNG(C0E1CXX%))
  VNumVa% = MinIntValue%(CSNG(C0E1CXX%))
  CALL LoadDungeon(VStrVa%, VNumVa%)
  VMaxV% = ReadTileId%(VStrVa%, VNumVa%)
  IF VMaxV% = 0 OR VMaxV% = 1 OR VMaxV% = 3 OR VMaxV% = 10 OR VMaxV% = 11 OR VMaxV% = 18 THEN
    OPEN C0C0CXXXX$ + "weather.dat" FOR BINARY SHARED AS #2
    VBuf = MKI$(VNumVa% + 988) + MKI$(VStrVa% - 668)
    PUT #2, (VBufVa% + 4) ^ 2, VBuf
    CLOSE #2
  END IF
  IF C102AXX%(VBufVa%) > 0 AND C102AXX%(VBufVa%) < 100 THEN
    IF LEFT$(C0BD2XXXX(C102AXX%(VBufVa%)), 1) = "#" OR C102AXX%(VBufVa%) > C1026XX% THEN
      C102AXX%(VBufVa%) = 0
    END IF
  ELSEIF C102AXX%(VBufVa%) = 0 THEN
    IF MinIntValue%(99) = 1 THEN C102AXX%(VBufVa%) = VBufVa% + 200
  END IF
NEXT
IF MinIntValue%(100) = 1 THEN
  CALL WriteLog("~05Zombre ~08has sent a black cloud across the land", "daily")
  C1086XX% = 5
END IF
IF C1086XX% > 10 THEN
  C1086XX% = 10
ELSEIF C1086XX% > 0 THEN
  C1086XX% = C1086XX% - 1
  IF C1086XX% > 0 THEN
    CALL WriteLog("~08The black cloud shall shadow the land for" + STR$(C1086XX%) + " more days", "daily")
  ELSE
    CALL WriteLog("~08The black cloud has left us!", "daily")
  END IF
END IF
CALL SaveGame
GOSUB L6383X
COLOR 7
PRINT "■ Performing castle treasury interest, repairs, taxation and training"
OPEN C0C0CXXXX$ + "castles2.abr" FOR RANDOM SHARED AS #2
ValueV% = 0
ValidV% = 0
DO WHILE ValueV% <= 98
  ValueV% = ValueV% + 1
  GET #2, ValueV%, VecVa
  C0946XXX% = ValueV%
  IF VecVa.F24 > C1026XX% OR VecVa.F24 < 0 THEN VecVa.F24 = 0
  IF C1020XX% = 1 AND VecVa.F56 = VAL(C0A32XXXX$) THEN
    IF VecVa.F24 < 1 OR VecVa.F24 > C1026XX% THEN
      VecVa.F24 = CalcStatCrc%(VecVa.F84)
      VecVa.F84 = ""
    END IF
    VecVa.F56 = 0
  END IF
  IF LEFT$(C0BD2XXXX(VecVa.F24), 1) = "#" AND (VecVa.F56 = 0 OR VecVa.F56 = VAL(C0A32XXXX$)) OR VecVa.F56 > 100 OR VecVa.F56 < 0 THEN
    COLOR 9
    Accum$ = "* Purging castle #" + STR$(ValueV%)
    GOSUB L6F00
    VecVa.F24 = 0
    VecVa.F56 = 0
    VecVa.F0 = "spare"
    VecVa.F84 = "none"
  END IF
  IF C1020XX% = 1 THEN
    IF VecVa.F105 < 0 THEN VecVa.F105 = 0
    IF VecVa.F56 > 0 THEN VecVa.F105 = VecVa.F105 + 1
    IF VecVa.F56 > 0 AND VecVa.F105 > 10 THEN
      COLOR 9
      Accum$ = "* Purging IBBS castle #" + STR$(ValueV%)
      GOSUB L6F00
      VecVa.F24 = 0
      VecVa.F56 = 0
      VecVa.F0 = "spare"
      VecVa.F84 = "none"
    END IF
  END IF
  IF VecVa.F24 > 0 OR VecVa.F56 > 0 AND VecVa.F56 < 100 THEN
    C0978XXX$ = DATE$
    CALL FormatDateS
    CALL WriteLog("~06" + C0978XXX$, "playdng\castle" + LTRIM$(STR$(C0946XXX%)))
    C0A9AXXXX$ = "playdng\castle" + LTRIM$(STR$(C0946XXX%)) + ".log"
    GOSUB L6F4A
    CntVa$ = VecVa.F0
    CntVa$ = RTRIM$(CntVa$)
    VarI& = VecVa.F44
    VarS& = 100
    VarS& = VarI& \ VarS&
    VarI& = VarI& + VarS&
    IF VarS& <> 0 THEN
      IF VecVa.F24 > 0 THEN
        CALL WriteLog("~07Treasury Interest :~14" + STR$(VarS&) + " gold", "playdng\castle" + LTRIM$(STR$(C0946XXX%)))
      END IF
    END IF
    IF VarI& > 1000000 THEN
      VarI& = 1000000
      IF VecVa.F24 > 0 THEN
        CALL AreaNote(CntVa$ + " Treasury is FULL!", VecVa.F24, 30, "", 0)
      END IF
    END IF
    IF VarI& < 0 THEN VarI& = 0
    VecVa.F44 = VarI&
    VecVa.F52 = ABS(VecVa.F52)
    IF VecVa.F52 > 3 THEN VecVa.F52 = 3
    IF VecVa.F42 > 0 AND VecVa.F42 <= 100 THEN
      VarS& = MinIntValue%(CSNG(VecVa.F52 ^ 2 * 1000)) + 1000 * VecVa.F52
      VecVa.F44 = VecVa.F44 + VarS&
      IF VecVa.F24 > 0 THEN
        CALL WriteLog("~07Tax Revenue       :~14" + STR$(VarS&) + " gold", "playdng\castle" + LTRIM$(STR$(C0946XXX%)))
      END IF
    END IF
    IF VecVa.F26 > 0 THEN
      VecVa.F26 = VecVa.F26 - 10
      IF VecVa.F26 < 0 THEN
        VecVa.F26 = 0
        IF VecVa.F24 > 0 THEN
          CALL AreaNote(CntVa$ + "~10 is fully repaired", VecVa.F24, 12, "", 0)
        END IF
      ELSE
        IF VecVa.F24 > 0 THEN
          CALL AreaNote(CntVa$ + " ~10is under repair and is at~12" + STR$(VecVa.F26) + "% damage", VecVa.F24, 12, "", 0)
        END IF
      END IF
    END IF
    IF MinIntValue%(50) = 1 THEN
      VRow& = VecVa.F58 * .05000000074505806#
      VIdx& = VecVa.F62 * .05000000074505806#
      VCol& = VecVa.F66 * .05000000074505806#
      VCnt& = VecVa.F80 * .05000000074505806#
      IF VecVa.F24 > 0 AND VRow& + VCol& + VIdx& + VCnt& > 0 THEN
        CALL AreaNote("~24The plague at " + CntVa$ + " has killed~12" + STR$(VRow&) + " G," + STR$(VIdx&) + " K," + STR$(VCol&) + " B," + STR$(VCnt&) + " PG", VecVa.F24, 12, "Barracks Officer", 0)
      END IF
      VecVa.F58 = VecVa.F58 - VRow&
      VecVa.F62 = VecVa.F62 - VIdx&
      VecVa.F66 = VecVa.F66 - VCol&
      VecVa.F80 = VecVa.F80 - VCnt&
    END IF
    VLen& = (VecVa.F58 + VecVa.F62 + VecVa.F66 + VecVa.F80) \ 5 + 1
    VecVa.F44 = VecVa.F44 - VLen&
    IF VecVa.F24 > 0 THEN
      CALL WriteLog("~07Army Cost         :~12" + STR$(-VLen&) + " gold", "playdng\castle" + LTRIM$(STR$(C0946XXX%)))
    END IF
    IF VecVa.F44 < 0 THEN
      VecVa.F44 = 0
      VRow& = VecVa.F58 * .05000000074505806#
      VCnt& = VecVa.F80 * .05000000074505806#
      VIdx& = VecVa.F62 * .05000000074505806#
      VCol& = VecVa.F66 * .05000000074505806#
      IF VecVa.F24 > 0 AND VRow& + VCol& + VIdx& + VCnt& > 0 THEN
        CALL AreaNote("~30Funding problem at " + CntVa$ + ", men deserted:~12" + STR$(VRow&) + " G," + STR$(VIdx&) + " K," + STR$(VCol&) + " B," + STR$(VCnt&) + " PG", VecVa.F24, 12, "Barracks Officer", 0)
      END IF
      VecVa.F58 = VecVa.F58 - VRow&
      VecVa.F62 = VecVa.F62 - VIdx&
      VecVa.F66 = VecVa.F66 - VCol&
      VecVa.F80 = VecVa.F80 - VCnt&
    END IF
    IF VecVa.F54 > 0 THEN
      VRow& = MinIntValue%(10) + 10
      VIdx& = MinIntValue%(5) + 8
      VCol& = MinIntValue%(5) + 3
      IF VecVa.F24 > 0 THEN
        CALL WriteLog("~07Training          :~10+" + LTRIM$(STR$(VRow&)) + " Guards," + STR$(VIdx&) + " Knights," + STR$(VCol&) + " Bowmen", "playdng\castle" + LTRIM$(STR$(C0946XXX%)))
      END IF
      VecVa.F58 = VecVa.F58 + VRow&
      VecVa.F62 = VecVa.F62 + VIdx&
      VecVa.F66 = VecVa.F66 + VCol&
    END IF
  END IF
  IF VecVa.F74 > 1 OR VecVa.F74 < 0 THEN VecVa.F74 = 0
  IF VecVa.F58 < 0 THEN VecVa.F58 = 0
  IF VecVa.F62 < 0 THEN VecVa.F62 = 0
  IF VecVa.F66 < 0 THEN VecVa.F66 = 0
  PUT #2, ValueV%, VecVa
LOOP
CLOSE #2
PRINT "■ Updating Orc Armies"
CALL LoadDungeon(10, 10)
CALL LoadGame
OPEN C0C0CXXXX$ + "armies.abr" FOR RANDOM SHARED AS #3
VecV% = C101EXX%
FOR VerN% = 1 TO VecV%
  GET #3, VerN%, VoteV
  IF VoteV.F16 = 100 THEN
    IF MinIntValue%(3) = 1 AND VoteV.F4 > 1500 THEN
      ValueV% = MinIntValue%(99)
      OPEN C0C0CXXXX$ + "castles2.abr" FOR RANDOM SHARED AS #2
      GET #2, ValueV%, VecVa
      CLOSE #2
      VMax& = VecVa.F58 + VecVa.F66 + VecVa.F62
      IF VecVa.F24 > 0 AND VecVa.F24 <= C1026XX% AND VecVa.F52 = 2 AND (VMax& > 6000 OR VMax& > 1000 AND MinIntValue%(5) = 1) THEN
        OPEN C0C0CXXXX$ + "players.abr" FOR RANDOM SHARED AS #1 LEN = 1000
        GET #1, VecVa.F24, C0574XXX
        CLOSE #1
        IF MinIntValue%(CSNG(6 - C0574XXX.F164)) <= 1 THEN
          COLOR 12
          PRINT "■ Orc army attacks a castle"
          OPEN C0C0CXXXX$ + "players.abr" FOR RANDOM SHARED AS #1 LEN = 1000
          C0574XXX.F164 = C0574XXX.F164 - 1
          IF C0574XXX.F164 < 0 THEN C0574XXX.F164 = 0
          PUT #1, VecVa.F24, C0574XXX
          CLOSE #1
          C01D0XXX.F38 = VoteV.F4
          C01D0XXX.F42 = VoteV.F8
          C01D0XXX.F46 = VoteV.F12
          VMax& = C01D0XXX.F38 + C01D0XXX.F46 + C01D0XXX.F42
          C01D0XXX.F50 = MinIntValue%(4) + 2
          DatVa$ = "Zombre's Army"
          VPos% = VecVa.F72 * 2 + VecVa.F40
          IF VecVa.F52 < 0 OR VecVa.F52 > 2 THEN VecVa.F52 = 0
          DropV$ = C0A36XXXX$(VecVa.F52) + " " + VecVa.F0
          DropV$ = RTRIM$(DropV$)
          C0C18XX$ = RTRIM$(LEFT$(C0BD2XXXX(VecVa.F24), 17))
          CALL ArmyBattle(C0C18XX$, 0, VecVa.F58, VecVa.F62, VecVa.F66, VMin%, VPos%, VecVa.F50, VecVa.F26, VecVa.F52 + 1)
          VoteV.F4 = C01D0XXX.F38
          VoteV.F8 = C01D0XXX.F42
          VoteV.F12 = C01D0XXX.F46
          PUT #3, VerN%, VoteV
          IF VecVa.F26 > 99 OR VMin% = 1 THEN
            CALL WriteLog("~05" + RTRIM$(DatVa$) + "~07 has ~28destroyed ~12" + DropV$ + "~04 (" + RTRIM$(C0C18XX$) + ")", "daily")
            CALL SendNotice("~05" + RTRIM$(DatVa$) + "~07 has ~28destroyed ~12" + DropV$ + "~04 (" + RTRIM$(C0C18XX$) + ")", 100, "daily.log")
            CALL AreaNote(RTRIM$(DatVa$) + "~07 has ~28DESTROYED~14 " + DropV$, VecVa.F24, 5, "The Sheriff", 0)
            VecVa.F24 = 0
            VecVa.F56 = 0
          ELSE
            VecVa.F40 = VPos% AND 1
            VecVa.F72 = (VPos% AND 2) / 2
            CALL WriteLog("~05" + RTRIM$(DatVa$) + "~07 failed to capture ~12" + DropV$ + "~04 (" + RTRIM$(C0C18XX$) + ")", "daily")
            CALL SendNotice("~05" + RTRIM$(DatVa$) + "~07 failed to capture ~12" + DropV$ + "~04 (" + RTRIM$(C0C18XX$) + ")", 100, "daily.log")
            CALL AreaNote(RTRIM$(DatVa$) + "~07 failed to capture ~12" + DropV$ + " ~07with" + STR$(VMax&) + " men", VecVa.F24, 5, "The Sheriff", 0)
          END IF
          OPEN C0C0CXXXX$ + "castles2.abr" FOR RANDOM SHARED AS #2
          PUT #2, ValueV%, VecVa
          CLOSE #2
        END IF
      END IF
    END IF
    IF MinIntValue%(4) = 1 THEN
      IF VoteV.F4 + VoteV.F8 + VoteV.F12 <= 10000 THEN
        COLOR 14
        PRINT "■ Orc army increases in strength"
        VoteV.F4 = C1026XX% * MinIntValue%(60) + VoteV.F4
        VoteV.F8 = C1026XX% * MinIntValue%(15) + VoteV.F8
        VoteV.F12 = C1026XX% * MinIntValue%(3) + VoteV.F12
      END IF
      VStrVa% = MinIntValue%(CSNG(C0E1CXX%))
      VNumVa% = MinIntValue%(CSNG(C0E1CXX%))
      CALL LoadDungeon(VStrVa%, VNumVa%)
      VMaxV% = ReadTileId%(VStrVa%, VNumVa%)
      IF VMaxV% = 0 OR VMaxV% = 1 OR VMaxV% = 3 OR VMaxV% = 10 OR VMaxV% = 11 THEN
        VoteV.F0 = VStrVa%
        VoteV.F2 = VNumVa%
      END IF
      LX1: PUT #3, VerN%, VoteV
    END IF
  ELSEIF VoteV.F16 > 0 AND VoteV.F16 <= C1026XX% THEN
    IF LEFT$(C0BD2XXXX(VoteV.F16), 1) = "#" THEN
      VoteV.F16 = 0
      PUT #3, VerN%, VoteV
    END IF
  END IF
NEXT
CLOSE #3
OPEN C0C0CXXXX$ + "castles2.abr" FOR RANDOM SHARED AS #3
GET #3, 100, VecVa
VecVa.F52 = 2
IF VecVa.F26 > 0 THEN
  VecVa.F26 = VecVa.F26 - 10
  IF VecVa.F26 < 0 THEN VecVa.F26 = 0
  COLOR 14
  PRINT "■ Zombre repairs damaged fortress"
ELSEIF VecVa.F50 < 4 THEN
  COLOR 14
  PRINT "■ Zombre builds a cannon turret"
  VecVa.F50 = VecVa.F50 + 1
ELSEIF VecVa.F72 <> 1 THEN
  COLOR 14
  PRINT "■ Zombre constructs a castle wall"
  VecVa.F72 = 1
ELSEIF VecVa.F40 <> 1 THEN
  COLOR 14
  PRINT "■ Zombre constructs a moat"
  VecVa.F40 = 1
END IF
VIdxV% = 300 * C1026XX% + 1000
VCntV% = 10 * C1026XX% + 40
VLenN% = 50 * C1026XX% + 200
VecVa.F58 = MinIntValue%(CSNG(20 * C1026XX%)) + VecVa.F58 + 10
IF VecVa.F58 < 100 THEN VecVa.F58 = 100
IF VIdxV% * 2 < VecVa.F58 THEN VecVa.F58 = VIdxV% * 2
VecVa.F62 = MinIntValue%(CSNG(5 * C1026XX%)) + VecVa.F62
IF VecVa.F62 < 0 THEN VecVa.F62 = 0
IF VCntV% * 2 < VecVa.F62 THEN VecVa.F62 = VCntV% * 2
VecVa.F66 = MinIntValue%(CSNG(5 * C1026XX%)) + VecVa.F66
IF VecVa.F66 < 0 THEN VecVa.F66 = 0
IF VLenN% * 2 < VecVa.F66 THEN VecVa.F66 = VLenN% * 2
IF VIdxV% < VecVa.F58 THEN
  C1112XX% = MinIntValue%(CSNG(C0E1CXX%))
  C1118XX% = MinIntValue%(CSNG(C0E1CXX%))
  CALL LoadDungeon(C1112XX%, C1118XX%)
  VMaxV% = ReadTileId%(C1112XX%, C1118XX%)
  IF VMaxV% = 0 OR VMaxV% = 1 OR VMaxV% = 3 OR VMaxV% = 10 OR VMaxV% = 11 THEN
    VRow& = VecVa.F58 - VIdxV%
    VecVa.F58 = VIdxV%
    VIdx& = 0
    VCol& = 0
    IF VCntV% < VecVa.F62 THEN
      VIdx& = VecVa.F62 - VCntV%
      VecVa.F62 = VCntV%
    END IF
    IF VLenN% < VecVa.F66 THEN
      VCol& = VecVa.F66 - VLenN%
      VecVa.F66 = VLenN%
    END IF
    COLOR 14
    PRINT "■ Zombre assembles a new orc army"
    CALL SaveArmyRec(C1112XX%, C1118XX%, VRow&, VIdx&, VCol&, MinIntValue%(4) + 1, 100)
  END IF
END IF
VecVa.F28 = "XX-ZB-XX"
VecVa.F38 = 8
PUT #3, 100, VecVa
CLOSE #3
CONST Z62F1A = 1
COLOR 10
PRINT
PRINT "■ Complete!"
PRINT #9, DATE$; " "; TIME$; " Program terminated normally"
CLOSE #9
COLOR 7, 0
CALL DelaySecond(1)
EXIT SUB
L6383X:
VRec% = C0030XXX.F341
PRINT "■ Adding Bank Interest & Deleting Characters"; VRec%; "days old"
COLOR 12
OPEN C0C0CXXXX$ + "abusers.net" FOR OUTPUT LOCK WRITE AS #3
OPEN C0C0CXXXX$ + "players.abr" FOR RANDOM SHARED AS #1 LEN = 1000
FOR VBufVa% = 1 TO C1026XX%
  Delay$ = RTRIM$(LEFT$(C0BD2XXXX(VBufVa%), 17))
  IF LEFT$(Delay$, 1) <> "#" THEN
    GET #1, VBufVa%, C0574XXX
    CALL CheckCheat
    VarI& = C0574XXX.F34
    IF VarI& < 1 THEN
      VarS& = 50
    ELSE
      VarS& = 200
    END IF
    VarS& = VarI& \ VarS&
    VarI& = VarI& + VarS&
    IF VarI& > 999999 THEN VarI& = 999999
    IF VarI& < -99999 THEN VarI& = -99999
    C0574XXX.F34 = VarI&
    IF ASC(C0574XXX.F200 + CHR$(0)) > 0 AND C0574XXX.F221 > 0 THEN C0574XXX.F239 = CheckTimeUp%(C0574XXX.F217, C0574XXX.F219)
    IF ASC(C0574XXX.F249 + CHR$(0)) > 0 AND C0574XXX.F270 > 0 THEN C0574XXX.F288 = CheckTimeUp%(C0574XXX.F266, C0574XXX.F268)
    IF ASC(C0574XXX.F298 + CHR$(0)) > 0 AND C0574XXX.F319 > 0 THEN C0574XXX.F337 = CheckTimeUp%(C0574XXX.F315, C0574XXX.F317)
    IF ASC(C0574XXX.F347 + CHR$(0)) > 0 AND C0574XXX.F368 > 0 THEN C0574XXX.F386 = CheckTimeUp%(C0574XXX.F364, C0574XXX.F366)
    IF VarS& <> 0 THEN CALL AreaNote("Bank Interest :~15" + STR$(VarS&) + " gold", VBufVa%, 13, "", 0)
    IF VarI& < -50000 AND MinIntValue%(15) = 1 THEN
      CALL FreeHitS(VarR%)
      VerV.F0 = Delay$
      VerV.F17 = "Arrowbank"
      VerV.F34 = 3
      VerV.F36 = 12
      VerV.F38 = DATE$
      VerV.F48 = 0
      CALL SaveHitR(VarR%, VerV)
    END IF
    IF C0574XXX.F140 > 0 THEN
      VarN& = C0574XXX.F140 * 20
      C0574XXX.F34 = C0574XXX.F34 + VarN&
      CALL AreaNote("Orc Bounty (deposit) :~15" + STR$(VarN&) + " gold ~07(~04" + LTRIM$(STR$(C0574XXX.F140)) + " Orcs~07)", VBufVa%, 7, "The Sherrif", 0)
      C0574XXX.F140 = 0
    END IF
    IF C0574XXX.F124 > 0 AND MinIntValue%(5) = 1 THEN C0574XXX.F166 = C0574XXX.F166 + 1
    Vote = C0574XXX.F76
    VStr& = VAL(LEFT$(Vote, 2)) * 3D+01 + (VAL(RIGHT$(Vote, 4)) * 365 - 728905#) + VAL(MID$(Vote, 4, 2))
    VNum& = VAL(LEFT$(DATE$, 2)) * 3D+01 + (VAL(RIGHT$(DATE$, 4)) * 365 - 728905#) + VAL(MID$(DATE$, 4, 2))
    IF VNum& - VStr& > VRec% AND VRec% > 0 THEN
      Accum$ = "  Deleting " + C0574XXX.F200 + " - Last played " + Vote
      GOSUB L6F00
      C0574XXX.F200 = "#" + RIGHT$(C0574XXX.F200, 16)
    ELSE
      VBufVal% = 0
      FOR VStrVal% = 1 TO 7
        IF C102AXX%(VStrVal%) = VBufVa% THEN VBufVal% = VBufVal% + 2 ^ (VStrVal% - 1)
      NEXT
      PRINT #3, Delay$; CHR$(200);
      PRINT #3, CHR$(C0574XXX.F217); MKL$(C0574XXX.F235); CHR$(C0574XXX.F219);
      PRINT #3, MKL$(C0574XXX.F136); MKI$(VBufVal%); MKI$(C0574XXX.F118);
      VNumVal% = 0
      ValueVa% = 0
      FOR ValidVa% = 1 TO 10
        IF GetInvQt%(C0574XXX.F432, ValidVa% + 200) > 0 THEN
          IF ValidVa% <= 5 THEN
            VNumVal% = ValidVa%
          ELSE
            ValueVa% = ValidVa%
          END IF
        END IF
      NEXT
      PRINT #3, CHR$(VNumVal%); CHR$(ValueVa%);
      SELECT CASE C0574XXX.F110
      CASE 2
        PRINT #3, CHR$(C0574XXX.F278); CHR$(C0574XXX.F268); CHR$(C0574XXX.F266);
      CASE 3
        PRINT #3, CHR$(C0574XXX.F327); CHR$(C0574XXX.F317); CHR$(C0574XXX.F315);
      CASE 4
        PRINT #3, CHR$(C0574XXX.F376); CHR$(C0574XXX.F366); CHR$(C0574XXX.F364);
      CASE ELSE
        PRINT #3, CHR$(C0574XXX.F229); CHR$(C0574XXX.F219); CHR$(C0574XXX.F217);
      END SELECT
      PRINT #3, CHR$(C0574XXX.F225); CHR$(C0574XXX.F227); CHR$(C0574XXX.F229); CHR$(C0574XXX.F231);
      PRINT #3, MKL$(C0574XXX.F124); MKL$(C0574XXX.F104); MKL$(C0574XXX.F156);
      PRINT #3, STRING$(8, 0);
    END IF
    C0574XXX.F192 = CalcExpNeed%(1)
    PUT #1, VBufVa%, C0574XXX
  END IF
NEXT
CLOSE #1
CLOSE #3
CALL LoadPlayers
RETURN
L6F00:
PRINT Accum$
PRINT #9, DATE$; " "; TIME$; " "; Accum$
RETURN
L6F4A:
FOR VBufVa% = 1 TO 19
  CharV$(VBufVa%) = ""
NEXT
OPEN C0C0CXXXX$ + C0A9AXXXX$ FOR BINARY SHARED AS #22
CLOSE #22
OPEN C0C0CXXXX$ + C0A9AXXXX$ FOR INPUT SHARED AS #22
VoteVal% = 0
DO WHILE NOT EOF(22)
  LINE INPUT #22, Accum$
  VoteVal% = VoteVal% + 1
LOOP
CLOSE #22
VoteNum% = VoteVal%
OPEN C0C0CXXXX$ + C0A9AXXXX$ FOR INPUT SHARED AS #22
VoteVal% = 0
DO WHILE NOT EOF(22)
  LINE INPUT #22, Accum$
  VoteVal% = VoteVal% + 1
  IF VoteNum% - 19 < VoteVal% THEN
    CharV$(VoteVal% - VoteNum% + 19) = Accum$
  END IF
LOOP
CLOSE #22
OPEN C0C0CXXXX$ + C0A9AXXXX$ FOR OUTPUT LOCK WRITE AS #22
FOR VBufVa% = 1 TO 19
  PRINT #22, CharV$(VBufVa%)
NEXT
CLOSE #22
RETURN
END SUB

' Return the tile code at map coordinates (X, Y) for the current realm.
FUNCTION ReadTileId% (SlotN%, ItemI%)
ReadTileId% = (ASC(GetMapCh$(SlotN%, ItemI%)) AND 127) + 36 * C0D76XX%
END FUNCTION

' Parse the active BBS drop file (DORINFOx.DEF or DOOR.SYS).
SUB LoadDropFl (SlotNu%, DropR AS T62, MsgTe$)
DIM AddrV$(20)
Army$ = MsgTe$
Army$ = RTRIM$(Army$)
IF C0030XXX.F336 = 0 THEN
  C0A9AXXXX$ = "dorinfo" + LTRIM$(STR$(SlotNu%)) + ".def"
ELSE
  C0A9AXXXX$ = "door.sys"
END IF
OPEN Army$ + C0A9AXXXX$ FOR INPUT SHARED AS #2
IF C0030XXX.F336 = 0 THEN
  FOR VPo% = 1 TO 12
    LINE INPUT #2, AddrV$(VPo%)
  NEXT
  DropR.F52 = VAL(AddrV$(5))
  DropR.F50 = VAL(MID$(AddrV$(4), 4, LEN(AddrV$(4)) - 3))
  DropR.F0 = UCASE$(AddrV$(7) + " " + AddrV$(8))
  DropR.F56 = VAL(AddrV$(12))
  DropR.F60 = VAL(AddrV$(10))
ELSE
  FOR VPo% = 1 TO 20
    LINE INPUT #2, AddrV$(VPo%)
  NEXT
  DropR.F52 = VAL(AddrV$(5))
  DropR.F50 = VAL(MID$(AddrV$(1), 4, LEN(AddrV$(1)) - 4))
  DropR.F0 = UCASE$(AddrV$(10))
  DropR.F56 = VAL(AddrV$(19))
  IF AddrV$(20) = "GR" THEN
    DropR.F60 = 1
  ELSE
    DropR.F60 = 0
  END IF
END IF
CLOSE #2
END SUB

' Display the Arrow Bridge II title screen and registration status.
SUB ShowTitleB
L7553:
VR% = 0
CALL ClearScr
CALL SendBeep("tblock1.ans")
VCo% = 0
IF C0030XXX.F250 = PadZeroS$(C0C14XXXX$) AND C0030XXX.F280 = RegHashS$(C0C14XXXX$) THEN VCo% = 1
Bank$ = "V2.18"
Bnty$ = ""
CALL SendColorTx(Bank$, 9, 1, 73)
IF Bnty$ <> "" THEN CALL SendColorTx(Bnty$, 29, 5, 45)
CALL SendColorTx("T H E   G U A R D I A N S   O F   D A R K N E S S", 6, 9, 16)
CALL SendColorTx("(C)opyright Gargoyle Productions, 1996-99", 3, 10, 20)
IF VCo% = 0 THEN
  CALL SendColorTx("* Unregistered Version *", 26, 12, 28)
ELSE
  Bnty$ = RTRIM$(C0A2EXXXX$)
  VLe% = 40 - (LEN(Bnty$) + 16) / 2
  CALL SendColorTx("Registered to : ;", 7, 12, VLe%)
  CALL SendColorTx(Bnty$, 13, 0, 0)
END IF
Bnty$ = UCASE$(C0C08XXXX$) + SPACE$(30 - LEN(C0C08XXXX$))
VMa% = 12
OPEN C0C0CXXXX$ + "players.abr" FOR RANDOM SHARED AS #2 LEN = 1000
FOR VMi% = 1 TO C1026XX%
  GET #2, VMi%, C0574XXX
  IF UCASE$(C0574XXX.F0) = Bnty$ AND LEFT$(C0574XXX.F200, 1) <> "#" THEN
    VR% = VMi%
  END IF
NEXT
CLOSE #2
IF C1020XX% = 0 THEN
  CALL SendColorTx("     Ask thy Sysop", 3, 15, 55)
  CALL SendColorTx("  about joining others", 3, 16, 55)
  CALL SendColorTx(" in an Inter-BBS league", 3, 17, 55)
END IF
CALL SendColorTx(C0982XXX, 2, 14, 1)
CALL MenuItem("E  Enter the Realm!")
CALL MenuItem("I  Instructions")
CALL MenuItem("R  Recent News")
CALL MenuItem("Q  Quit")
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 13, 0, 0)
CALL ReadKeyMenu
C1128XX! = VAL(C0978XXX$)
IF C0978XXX$ = "Q" THEN
  CALL ClearScr
  CALL ShowRegInfo
END IF
IF C0978XXX$ = "I" THEN
  CALL ViewHelp
  GOTO L7553
END IF
IF C0978XXX$ = "R" THEN
  CALL NewsMenu("daily")
  GOTO L7553
END IF
IF C0978XXX$ <> "E" THEN GOTO L7553
IF VR% = 0 THEN GOTO L7C14
C0BCAXXXX$ = LEFT$(C0BD2XXXX(VR%), 17)
EXIT SUB
L7C14:
CALL ClearScr
CALL SendColorTx("Enter New Character's Name (17 characters max);", 11, 0, 0)
CALL ReadLineStr(17, "")
CALL SendColorTx("", 0, 0, 0)
C0978XXX$ = LTRIM$(RTRIM$(C0978XXX$))
IF LEN(C0978XXX$) = 0 OR LCASE$(C0978XXX$) = "moonstone" THEN GOTO L7553
VRe% = 99
FOR VMi% = 1 TO LEN(C0978XXX$)
  VBu% = ASC(MID$(C0978XXX$, VMi%, 1))
  IF VBu% < VRe% AND VBu% <> 45 AND VBu% <> 39 AND VBu% <> 32 THEN VRe% = VBu%
NEXT
IF VRe% < 65 THEN
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Illegal characters in name - Thou shalt try again.", 12, 0, 0)
  CALL PausePrompt
  GOTO L7553
END IF
C0BCAXXXX$ = C0978XXX$
VarB% = 0
FOR VMi% = 1 TO C1026XX%
  IF UCASE$(C0BCAXXXX$ + SPACE$(17 - LEN(C0BCAXXXX$))) = UCASE$(LEFT$(C0BD2XXXX(VMi%), 17)) THEN VarB% = 1
NEXT
IF VarB% = 1 THEN
  CALL SendColorTx("That character name already exists!", 12, 0, 0)
  CALL PausePrompt
  GOTO L7C14
END IF
CALL SendColorTx(C0BCAXXXX$ + ";", 15, 0, 0)
CALL SendColorTx(" - correct? (Y/n);", 7, 0, 0)
CALL ReadKeyMenu
IF C0978XXX$ = "N" THEN GOTO L7553
END SUB

' Display the current game configuration (turns, time, joust limits).
SUB ShowConfig
CALL ShowHdrS("Game Configuration")
CALL SendColorTx("No. of turns per character :", 7, 3, 1)
CALL SendColorTx("Maximum time per character :", 7, 4, 1)
CALL SendColorTx("No. of jousts per character:", 7, 5, 1)
CALL SendColorTx("No. of duels per character :", 7, 6, 1)
FOR VNu% = 1 TO 7
  CALL SendColorTx("Orb Fragment" + STR$(VNu%) + " :", 7, VNu% + 7, 1)
NEXT
CALL SendColorTx(STR$(C0030XXX.F338), 15, 3, 29)
CALL SendColorTx(STR$(C0030XXX.F312), 15, 4, 29)
CALL SendColorTx(STR$(C0030XXX.F344), 15, 5, 29)
CALL SendColorTx(STR$(C0030XXX.F368), 15, 6, 29)
FOR VNu% = 1 TO 7
  SELECT CASE C102AXX%(VNu%)
  CASE 1 TO 99
    Area$ = RTRIM$(LEFT$(C0BD2XXXX(C102AXX%(VNu%)), 17))
    Var% = 14
  CASE 200 TO 210
    Area$ = "Guardian #" + LTRIM$(STR$(C102AXX%(VNu%) - 200))
    Var% = 12
  CASE ELSE
    Area$ = "lost"
    Var% = 10
  END SELECT
  CALL SendColorTx(Area$, CSNG(Var%), VNu% + 7, 18)
NEXT
CALL PausePrompt
END SUB

' Display the opening splash screen (TITLE.ANS) and wait for [Enter].
SUB ShowSplash
CALL ClearScr
Att$ = "Gargoyle Productions presents;"
Vec% = 11
VCo% = 27
CALL SendColorTx(Att$, 8, Vec%, VCo%)
CALL DelaySecond(.15)
CALL SendColorTx(Att$, 7, Vec%, VCo%)
CALL DelaySecond(.15)
CALL SendColorTx(Att$, 15, Vec%, VCo%)
CALL DelaySecond(4)
CALL SendColorTx(Att$, 7, Vec%, VCo%)
CALL DelaySecond(.15)
CALL SendColorTx(Att$, 8, Vec%, VCo%)
CALL DelaySecond(.15)
CALL SendBeep("title.ans")
CALL SendColorTx("[Enter];", 15.5, 24, 1)
C0978XXX$ = ""
DO WHILE CHR$(13) <> C0978XXX$
  CALL WaitKeyChar
LOOP
END SUB
