' ============================================================================
' SETTLE.BAS - Arrow Bridge II Settlements, Castles, and Town Subsystems
' ============================================================================
TYPE T12
    F0 AS STRING * 2
    F2 AS INTEGER
    F4 AS LONG
    F8 AS INTEGER
    F10 AS INTEGER
END TYPE
TYPE T52
    F0 AS INTEGER
    F2 AS STRING * 10
    F12 AS INTEGER
    F14 AS LONG
    F18 AS LONG
    F22 AS LONG
    F26 AS LONG
    F30 AS STRING * 22
END TYPE
TYPE T62
    F0 AS STRING * 50
    F50 AS INTEGER
    F52 AS LONG
    F56 AS LONG
    F60 AS INTEGER
END TYPE
TYPE T76
    F0 AS STRING * 26
    F26 AS INTEGER
    F28 AS STRING * 12
    F40 AS INTEGER
    F42 AS STRING * 8
    F50 AS INTEGER
    F52 AS INTEGER
    F54 AS INTEGER
    F56 AS STRING * 16
    F72 AS INTEGER
    F74 AS INTEGER
END TYPE
TYPE T115
    F0 AS STRING * 20
    F20 AS INTEGER
    F22 AS INTEGER
    F24 AS INTEGER
    F26 AS STRING * 2
    F28 AS STRING * 10
    F38 AS INTEGER
    F40 AS STRING * 12
    F52 AS INTEGER
    F54 AS STRING * 2
    F56 AS INTEGER
    F58 AS STRING * 22
    F80 AS LONG
    F84 AS STRING * 27
    F111 AS INTEGER
    F113 AS STRING * 2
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
    F341 AS STRING * 2
    F343 AS STRING * 1
    F344 AS INTEGER
    F346 AS INTEGER
    F348 AS STRING * 20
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
    F114 AS STRING * 10
    F124 AS LONG
    F128 AS STRING * 6
    F134 AS INTEGER
    F136 AS STRING * 10
    F146 AS INTEGER
    F148 AS STRING * 14
    F162 AS INTEGER
    F164 AS STRING * 28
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
    F233 AS STRING * 2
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
DECLARE SUB LoadDropSt (Arg%, Id AS T62, No$)
DECLARE SUB SetRelatns (Id%, No%)
DECLARE SUB AdjustInvQt (Arg$, Id%, No%)
DECLARE SUB EquipScreen ()
DECLARE SUB DelaySecond (No!)
DECLARE SUB ShowTopList ()
DECLARE FUNCTION CalcExpNeed% (No%)
DECLARE FUNCTION FindCharIdx% ()
DECLARE SUB SendColorTx (Idx$, Arg!, Id%, No%)
DECLARE SUB ReadKeyMenu ()
DECLARE SUB ReadLineStr (Id%, No$)
DECLARE SUB CloseDoorEx ()
DECLARE SUB DrawAnsiBox ()
DECLARE SUB PausePrompt ()
DECLARE SUB ShowGoldAmt ()
DECLARE FUNCTION PickYesNoCh% ()
DECLARE SUB LoadPlayers ()
DECLARE FUNCTION CalcStatCrc% (No$)
DECLARE SUB LoadCharRec (Id$, No%)
DECLARE SUB SaveCharRec (Idx$, Arg%, Id%, No%)
DECLARE FUNCTION MinIntValue% (No!)
DECLARE SUB TownVisit (No%)
DECLARE SUB ClearScr ()
DECLARE SUB MenuItem (No$)
DECLARE SUB PickUser (Num%, Row$, Col%, Idx%, Arg%, Id%, No%)
DECLARE SUB ShowFlag (No%)
DECLARE SUB LoadGame ()
DECLARE SUB SaveGame ()
DECLARE FUNCTION GetMapCh$ (Id%, No%)
DECLARE SUB ShowHdrS (No$)
DECLARE FUNCTION CheckTil% (Arg%, Id%, No%)
DECLARE SUB NoFundsM ()
DECLARE FUNCTION GetInvQt% (Id$, No%)
DECLARE SUB AreaNote (Col$, Idx%, Arg%, Id$, No%)
DECLARE SUB WriteLog (Id$, No$)
DECLARE SUB ViewFile (Idx$, Arg$, Id%, No%)
DECLARE SUB SendNotice (Arg$, Id%, No$)
DECLARE SUB OpenComm CDECL ALIAS "_open_comm" (BYVAL A0%, A1%, BYVAL A2%, BYVAL A3%, BYVAL A4%, BYVAL A5&, BYVAL A6%, BYVAL A7%)
DECLARE SUB CloseComm CDECL ALIAS "_close_comm" ()
DECLARE SUB CarrierDetect CDECL ALIAS "_carrier_detect_flag" (BYVAL A0%)
DECLARE SUB Diplomatic (No%)
DECLARE SUB CastleInfo (No AS T76)
DECLARE SUB ChurchMenu ()
DECLARE SUB LoadMissns (Id$, No%)
DECLARE SUB FlagDesign (Id AS T115, No%)
DECLARE SUB RouletteGm ()
DECLARE FUNCTION ReadTileId% (Id%, No%)
DECLARE SUB PatrolMenu (Id AS T115, No%)
DECLARE SUB ShowAttack ()
DECLARE SUB BountyMenu ()
DECLARE SUB ShowCfgSet ()
DECLARE SUB TownStoreM (Arg$, Id%, No%)
DECLARE SUB PickItemUi ()
COMMON SHARED C0030 AS T370, C01A2$(), C01D0 AS T932, C0574 AS T932, C0918$(), C0946%, C0948%, C094A!(), C0978$
COMMON SHARED C097C%, PAD097E AS STRING * 4, C0982 AS STRING * 79, C09D2() AS STRING * 20, C0A00$(), C0A2E$
COMMON SHARED C0A32$, C0A36$(), C0A64() AS STRING * 3, C0A92$, C0A96$, C0A9A$, PAD0A9E AS STRING * 62, PAD0ADC AS STRING * 17, PAD0AED AS STRING * 16, C0AFE() AS STRING * 1
COMMON SHARED C0B2C() AS STRING * 2, PAD0B5A AS STRING * 4, C0B5E$(), C0B8C$, C0B90() AS STRING * 80, PAD0BBE AS STRING * 8
COMMON SHARED C0BC6$, C0BCA$, C0BCE$, C0BD2() AS STRING * 20, C0C00$, C0C04$, C0C08$, C0C0C$, C0C10$, C0C14$
COMMON SHARED PAD0C18 AS STRING * 4, C0C1C() AS STRING * 1, C0C4A() AS STRING * 16, C0C78%(), C0CA6%(), C0CD4$
COMMON SHARED C0CD8$, C0CDC$, C0CE0$(), C0D0E$(), PAD0D3C AS STRING * 2, C0D3E%, C0D40%, C0D42%(), C0D70%
COMMON SHARED C0D72%, PAD0D74 AS STRING * 2, C0D76%, C0D78%, PAD0D7A AS STRING * 4, C0D7E%(), C0DAC%, PAD0DAE AS STRING * 2
COMMON SHARED C0DB0%(), C0DDE%, PAD0DE0 AS STRING * 2, C0DE2%, C0DE4%(), C0E12%, PAD0E14 AS STRING * 2, C0E16%
COMMON SHARED C0E18%, C0E1A%, C0E1C%, C0E1E%, C0E20%, PAD0E22 AS STRING * 2, C0E24%(), C0E52%(), C0E80%()
COMMON SHARED C0EAE$(), C0EDC%(), C0F0A%(), C0F38&(), C0F66%(), C0F94%(), C0FC2%(), C0FF0%(), C101E%, C1020%
COMMON SHARED PAD1022 AS STRING * 2, C1024%, C1026%, PAD1028 AS STRING * 2, C102A%(), C1058%(), C1086%, PAD1088 AS STRING * 6
COMMON SHARED C108E%, PAD1090 AS STRING * 6, C1096!(), PAD10C4 AS STRING * 2, C10C6%(), C10F4%, PAD10F6 AS STRING * 4
COMMON SHARED C10FA!, C10FE!, C1102!, PAD1106 AS STRING * 2, C1108!, C110C%, C110E%, C1110%, C1112%, C1114%
COMMON SHARED C1116%, C1118%, C111A%, C111C%, C111E%, C1120!, PAD1124 AS STRING * 4, C1128!, C112C&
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
CONST K10X = 10
CONST K11X = 11
CONST K12X = 12
CONST K13X = 13
CONST K14X = 14
CONST K15X = 15
CONST K16X = 16
CONST K17X = 17
CONST K18X = 18
CONST K19X = 19
CONST K20X = 20
CONST K21X = 21
CONST K22X = 22
CONST K23X = 23
CONST K24X = 24
CONST K25X = 25
CONST K26X = 26
CONST K27X = 27
CONST K28X = 28
CONST K29X = 29
CONST K30X = 30
CONST K31X = 31
CONST K32X = 32
CONST K33X = 33
CONST K34X = 34
CONST K35X = 35
CONST K36X = 36
CONST K37X = 37
CONST K38X = 38
CONST K39X = 39
CONST K40X = 40
CONST K41X = 41
CONST K42 = 42
CONST K43 = 43
DIM SHARED G1136 AS T62
WIDTH 80, 25
ON ERROR GOTO L1456
'$DYNAMIC
CONST Z0047A = 1
DIM SHARED G1174&(9), PAD1186 AS STRING * 10, G1190&, PAD1194 AS STRING * 4, G1198 AS T12
CONST Z005FA = 1
DIM C0C1C(9) AS STRING * 1, C1096!(9)
CONST Z008FA = 1
CONST Z008FB = 1
DIM C102A%(7)
CONST Z00A7A = 1
CONST Z00A7B = 1
CONST Z00A7C = 1
DIM C0BD2(100) AS STRING * 20
DIM C0CE0$(6), C01A2$(6), C094A!(6)
DIM C0C4A(19) AS STRING * 16, C0C78%(19), C0CA6%(19)
DIM C0918$(62), C0D7E%(62), C0DE4%(62), C0AFE(62) AS STRING * 1, C0D42%(62)
DIM C0DB0%(62)
DIM C0EAE$(4), C0F66%(4), C0F94%(4), C0FC2%(4), C0FF0%(4)
DIM C0F0A%(4), C0E80%(4), C0E24%(4), C0E52%(4), C0EDC%(4), C0F38&(4)
'$DYNAMIC
DIM SHARED G11A4$(7), C0B2C(8) AS STRING * 2, C0D0E$(4)
'$DYNAMIC
DIM SHARED C10C6%(80, 25), GA%(3), C0B5E$(2), C1058%(7, 1)
DIM C0A64(12) AS STRING * 3, C0A36$(2)
DIM C0B90(80) AS STRING * 80
DIM C09D2(4) AS STRING * 20
OPEN "ab2.cfg" FOR BINARY SHARED AS #2
IF LOF(2) < 1 THEN
  CLS
  PRINT "AB2.CFG configuration file not defined.  Run AB2TOOLS SETUP"
  END
ELSE
  GET #2, 1, C0030
END IF
CLOSE #2
C0A2E$ = C0030.F50
C0A2E$ = RTRIM$(C0A2E$)
C0CD8$ = C0030.F0
C0CD8$ = RTRIM$(C0CD8$)
C0C0C$ = C0030.F200
C0E18% = 9
GB% = C0030.F312
IF GB% < 1 THEN GB% = 60
IF C0030.F338 < 1 OR C0030.F338 > 9999 THEN C0030.F338 = 1000
IF C0030.F344 < 1 OR C0030.F344 > 99 THEN C0030.F344 = 6
IF C0030.F368 < 1 OR C0030.F368 > 99 THEN C0030.F368 = 3
GC$ = C0030.F316
GC$ = RTRIM$(GC$)
IF C0A2E$ = "" THEN C0A2E$ = "*"
C0C0C$ = RTRIM$(LTRIM$(C0C0C$))
IF RIGHT$(C0C0C$, 1) <> "\" THEN C0C0C$ = C0C0C$ + "\"
GD$ = RTRIM$(UCASE$(C0CD8$))
GE$ = ""
FOR GF% = 1 TO LEN(GD$)
  GE$ = GE$ + CHR$(ASC(MID$(GD$, GF%, 1)) + GF%)
NEXT
IF GE$ = "SKFLFXK(UY[Qg" OR GE$ = "UGUEUN`)" OR GE$ = "FF2EWJ'J[KOe" OR GE$ = "DCWEQOU(]8+N_OSe" THEN GD$ = ""
C0C14$ = RTRIM$(UCASE$(C0A2E$)) + "*" + GD$
IF LEN(C0C14$) < 18 THEN C0C14$ = C0C14$ + SPACE$(18 - LEN(C0C14$))
FOR GF% = 1 TO 6
  READ C0CE0$(GF%)
NEXT
FOR GF% = 1 TO 8
  READ C0B2C(GF%)
NEXT
FOR GF% = 1 TO 19
  READ C0C4A(GF%), C0C78%(GF%), C0CA6%(GF%)
NEXT
FOR GF% = 1 TO 6
  READ C01A2$(GF%), C094A!(GF%)
NEXT
FOR GF% = 0 TO 3
  READ C0D0E$(GF%)
NEXT
FOR GF% = 1 TO 12
  READ C0A64(GF%)
NEXT
FOR GF% = 1 TO 4
  READ C09D2(GF%)
NEXT
FOR GF% = 0 TO 2
  READ C0A36$(GF%)
NEXT
FOR GF% = 1 TO 9
  READ C0C1C(GF%), C1096!(GF%)
NEXT
G11A% = 0
C0A9A$ = "items.dat"
OPEN C0C0C$ + C0A9A$ FOR INPUT SHARED AS #2
DO WHILE NOT EOF(2)
  G11A% = G11A% + 1
  INPUT #2, C0918$(G11A%), C0AFE(G11A%), C0D7E%(G11A%), C0DE4%(G11A%), C0DB0%(G11A%), G11B%, C0D42%(G11A%)
LOOP
C0918$(0) = "none"
CLOSE #2
C0A9A$ = "keywords.dat"
OPEN C0C0C$ + C0A9A$ FOR INPUT SHARED AS #2
FOR GF% = 1 TO 2
  LINE INPUT #2, C0B5E$(GF%)
NEXT
CLOSE #2
C0982 = STRING$(79, "─")
G11C$ = " gold"
G11E2$ = " damage"
C0BCE$ = "[None]"
G11E6$ = "Insufficient Funds"
G11EA$ = "Which"
G11EE% = 0
C0E1A% = 0
IF COMMAND$ <> "" THEN
  FOR GF% = 1 TO LEN(COMMAND$)
    IF MID$(COMMAND$, GF%, 1) = "/" THEN
      G11A% = GF% + 1
      DO WHILE LEN(COMMAND$) >= G11A% AND MID$(COMMAND$, G11A%, 1) <> " "
        G11A% = G11A% + 1
      LOOP
      G11F2XX$ = MID$(COMMAND$, GF% + 1, G11A% - GF% - 1)
      IF G11F2XX$ = "LOCAL" THEN G11EE% = 1
      IF LEFT$(G11F2XX$, 4) = "NODE" THEN C0E1A% = VAL(RIGHT$(G11F2XX$, LEN(G11F2XX$) - 4))
      IF LEFT$(G11F2XX$, 1) = "P" THEN
        G11F6XX$ = RTRIM$(RIGHT$(G11F2XX$, LEN(G11F2XX$) - 1))
        IF RIGHT$(G11F6XX$, 1) <> "\" THEN G11F6XX$ = G11F6XX$ + "\"
      END IF
    END IF
  NEXT
END IF
IF G11EE% = 0 THEN
  IF C0E1A% = 0 THEN C0E1A% = 1
  CALL LoadDropSt(C0E1A%, G1136, G11F6XX$)
  OPEN C0C0C$ + "ab2nodes.cfg" FOR RANDOM SHARED AS #2
  GET #2, C0E1A%, G1198
  CLOSE #2
ELSE
  CLS
END IF
C0D70% = G1136.F50
C112C& = G1136.F52
C10FE! = G1136.F56
IF GB% < C10FE! THEN C10FE! = GB%
C0BCA$ = G1136.F0
C0BCA$ = RTRIM$(C0BCA$)
G11FAXX% = G1136.F60
IF C10FE! = 0 THEN C10FE! = -1
CALL LoadGame
CALL LoadPlayers
C0A9A$ = ""
IF G11EE% = 1 THEN
  G11FAXX% = 1
  C0E1A% = 0
  C0D70% = 0
  C10FE! = GB%
  C112C& = 0
END IF
G1190& = C112C&
IF G1198.F4 > 0 THEN G1190& = G1198.F4
IF G1198.F10 > 0 AND G1190& > 38400 THEN
  PRINT "Warning: Baud rate exceeds 38400 for FOSSIL mode, re-assigning rate to 38400"
END IF
CALL CarrierDetect(0)
IF C112C& > 0 THEN
  CALL OpenComm(C0D70%, G1198.F2, 8, 0, 1, G1190&, G1198.F8, G1198.F10)
END IF
G11A% = 0
G11FCX% = 0
C0DAC% = 1
OPEN "I", #2, C0C0C$ + "ab2nodes.abr"
IF C0DAC% = 1 THEN
  DIM C0A00$(100)
  DO WHILE NOT EOF(2)
    LINE INPUT #2, G11F2XX$
    G11FCX% = G11FCX% + 1
    G11A% = G11A% + 1
    IF G11A% = 5 OR G11A% = 1 THEN
      G11A% = 1
      G11FEX% = VAL(G11F2XX$)
      IF G11FEX% < 1 OR G11FEX% > 99 THEN
        G11FEX% = 0
      END IF
    END IF
    IF G11A% = 2 AND G11FEX% <> 0 THEN C0A00$(G11FEX%) = G11F2XX$
    IF G11A% = 3 AND G11FEX% <> 0 THEN
      IF G1200X% = G11FEX% THEN G1202X$ = G11F2XX$
      IF G11F2XX$ = GC$ AND GC$ <> "" AND G11FEX% <> 0 THEN
        G1200X% = G11FEX%
        C1020% = 1
      END IF
    END IF
  LOOP
  CLOSE #2
  C0A32$ = STR$(G1200X%)
END IF
C0DAC% = 0
OPEN C0C0C$ + "lineinfo." + LTRIM$(STR$(C0E1A%)) FOR INPUT SHARED AS #2
INPUT #2, C0BCA$
INPUT #2, C10FA!
INPUT #2, C0DDE%
INPUT #2, C0C08$
INPUT #2, C0A92$
INPUT #2, C110E%
INPUT #2, C0D40%
CLOSE #2
G1206X% = LEN(C0BCA$)
IF G1206X% < 17 THEN C0BCA$ = C0BCA$ + SPACE$(17 - G1206X%)
GF% = CalcStatCrc%(C0BCA$)
C0BC6$ = C0BCA$
CALL LoadCharRec(C0BC6$, G120AX%)
C108E% = G120AX%
C01D0 = C0574
C1112% = C01D0.F58
C1118% = C01D0.F60
C0948% = C0F0A%(1)
C0E12% = C01D0.F217
CALL CloseDoorEx
C110C% = C01D0.F74
G120C! = INT(C10FE! - (TIMER - C10FA!) / 60) - 1
IF GB% < G120C! THEN G120C! = GB%
IF G120C! < 0 THEN
  CALL ClearScr
  CALL SendColorTx("Thou has no time left!", 10, 1, 1)
  CALL PausePrompt
  END
END IF
G121C% = 0
CALL TownVisit(G121C%)
CALL DrawAnsiBox
OPEN C0C0C$ + "lineinfo." + LTRIM$(STR$(C0E1A%)) FOR OUTPUT LOCK WRITE AS #2
PRINT #2, C0BCA$
PRINT #2, C10FA!
PRINT #2, C0DDE%
PRINT #2, C0C08$
PRINT #2, C0A92$
PRINT #2, C110E%
PRINT #2, C0D40%
CLOSE #2
IF G121C% <> 99 THEN
  IF C112C& > 0 THEN
    CALL CloseComm
  END IF
  CHAIN "wild"
ELSE
  CALL ShowTopList
END IF
END
L1456:
IF ERR = 70 THEN CALL DelaySecond(1): RESUME
IF ERR = 53 AND C0DAC% = 1 THEN C0DAC% = 2: RESUME NEXT
G1222$ = ""
IF ERR = 53 THEN
  G1222$ = "File Not Found"
  IF C0A9A$ <> "" THEN G1222$ = G1222$ + " " + RTRIM$(C0A9A$)
END IF
IF ERR = 76 THEN G1222$ = "Path Not Found"
CALL SendColorTx("Error #" + STR$(ERR) + " in Arrowbridge;", 15, 23, 1)
IF G1222$ <> "" THEN CALL SendColorTx(" (" + G1222$ + ")", 15, 0, 0)
SLEEP 3
IF C112C& > 0 THEN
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
DATA "F Lightning Bolt",50,1
DATA "G Disease       ",100,2
DATA "H Dispel Magic  ",130,2
DATA "I Wizard's Eye  ",160,2
DATA "J Mystic Shield ",70,1
DATA "1 Cure          ",5,2
DATA "2 Awaken        ",8,1
DATA "3 Heal          ",30,3
DATA "4 Turn Dead     ",10,1
DATA "5 Holy Blast    ",16,1
DATA "6 Earthquake    ",70,1
DATA "7 Curse         ",120,2
DATA "8 Dispel Magic  ",130,2
DATA "9 Resurrect     ",140,2
DATA "Knight",1.2,"Thief ",.8,"Wizard",.7,"Ranger",1.1,"Cleric",1,"Archer",1
DATA "Fine    ","Cloudy  ","Rainy   ","Stormy  "
DATA "Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"
DATA "Assassin","Henchman","Bank Henchman","Destructor"
DATA "Outpost","Fort","Castle"
DATA "ç", 5,"¥", 6,"╞", 7, "Γ", 9, "Θ", 10, "≈", 11, "Ä", 12, "¢", 13, "τ", 14

' Display and manage inter-BBS diplomatic relations (Enemy/Neutral/Friend/Alliance).
SUB Diplomatic (ParamSlotNumV%)
DIM VCXXXXXXXXXXX AS STRING * 1, VEXXXXXXXXXXX AS STRING * 2
DIM ArgValBufIdxDat$(5), ActiveVal%(5)
ArgValBufIdxDat$(0) = "Enemy   "
ActiveVal%(0) = 12
ArgValBufIdxDat$(1) = "Neutral "
ActiveVal%(1) = 15
ArgValBufIdxDat$(2) = "Friend  "
ActiveVal%(2) = 11
ArgValBufIdxDat$(3) = "Alliance"
ActiveVal%(3) = 9
ArgValBufIdxDat$(4) = "Partner "
ActiveVal%(4) = 14
ArgValBufIdxDat$(5) = "Owner   "
ActiveVal%(5) = 10
DO WHILE VerValBufIdxDa% = 0
  CALL ShowHdrS("ADVENTURER STATUS")
  IF C1020% = 1 THEN
    CALL MenuItem("Adjust Global Status (Leader Only)")
    CALL MenuItem("Global Status")
  END IF
  CALL MenuItem("List adventurers")
  IF ParamSlotNumV% = C108E% THEN CALL MenuItem("Set Adventurer Status")
  CALL MenuItem("? Help")
  CALL MenuItem("X Exit")
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Which;", 7, 0, 0)
  CALL ReadKeyMenu
  SELECT CASE C0978$
  CASE "A"
    IF C1020% = 1 THEN
      IF FindCharIdx% = C108E% THEN
        CALL ShowHdrS("Choose the system")
        CALL SetRelatns(VoteValBufIdxD%, 0)
        IF VoteValBufIdxD% > 0 THEN
          CALL SendColorTx("", 0, 0, 0)
          FOR VPosValBufIdxD% = 0 TO 3
            CALL MenuItem(LTRIM$(STR$(VPosValBufIdxD%)) + " " + ArgValBufIdxDat$(VPosValBufIdxD%))
          NEXT
          CALL SendColorTx("", 0, 0, 0)
          CALL SendColorTx("Assign which status (0-3);", 7, 0, 0)
          CALL ReadKeyMenu
          VRow% = VAL(C0978$)
          IF VRow% < 0 OR VRow% > 3 THEN
            CALL SendColorTx("Invalid selection!", 12, 0, 0)
          ELSE
            OPEN C0C0C$ + "\ibbs\status.net" FOR BINARY AS #4
            GET #4, VoteValBufIdxD% * 2, VEXXXXXXXXXXX
            VEXXXXXXXXXXX = CHR$(VRow%) + RIGHT$(VEXXXXXXXXXXX, 1)
            PUT #4, VoteValBufIdxD% * 2, VEXXXXXXXXXXX
            CLOSE #4
            CALL SendColorTx("Done!", 10, 0, 0)
          END IF
          CALL PausePrompt
        END IF
      ELSE
        CALL SendColorTx("Thou art not the leader", 12, 0, 0)
        CALL PausePrompt
      END IF
    END IF
  CASE "G"
    IF C1020% = 1 THEN
      CALL ShowHdrS("System Status")
      CALL SetRelatns(VoteValBufIdxD%, 1)
      CALL PausePrompt
    END IF
  CASE "L"
    VCEA% = 30
    OPEN C0C0C$ + "advstats.abr" FOR BINARY SHARED AS #2
    FOR VPosValBufIdxD% = 1 TO C1026%
      IF LEFT$(C0BD2(VPosValBufIdxD%), 1) <> "#" AND (VPosValBufIdxD% <> C108E% OR C108E% <> ParamSlotNumV%) THEN
        IF VCEA% > 20 THEN
          IF VCEA% <> 30 THEN CALL PausePrompt
          IF ParamSlotNumV% = C108E% THEN
            CALL ShowHdrS("Thy Adventurer Status")
          ELSE
            CALL ShowHdrS("Adventurer Status For This Fortress")
          END IF
          CALL SendColorTx("", 0, 0, 0)
          CALL SendColorTx("NAME              STATUS     NAME              STATUS  ", 15.4, 3, 1)
          CALL SendColorTx("", 0, 0, 0)
          VCEA% = 1
        END IF
        GET #2, ParamSlotNumV% * 100 + VPosValBufIdxD% - 100, VCXXXXXXXXXXX
        VFEA% = ASC(VCXXXXXXXXXXX)
        IF VFEA% > 4 THEN VFEA% = 1
        IF ParamSlotNumV% = VPosValBufIdxD% THEN VFEA% = 5
        CALL SendColorTx(LEFT$(C0BD2(VPosValBufIdxD%), 17) + " ;", 5, 0, 0)
        BodyV$ = ""
        IF VCEA% MOD 2 = 1 THEN BodyV$ = "   ;"
        CALL SendColorTx(ArgValBufIdxDat$(VFEA%) + BodyV$, CSNG(ActiveVal%(VFEA%)), 0, 0)
        VCEA% = VCEA% + 1
      END IF
    NEXT
    CLOSE #2
    IF VCEA% MOD 2 = 0 THEN CALL SendColorTx("", 0, 0, 0)
    CALL PausePrompt
  CASE "S"
    IF ParamSlotNumV% = C108E% THEN
      BankV$ = "?"
      CALL ShowHdrS("Change User Status")
      DO WHILE BankV$ = "?"
        CALL SendColorTx("Enter adventurer name;", 7, 0, 0)
        CALL PickUser(VCnt%, BankV$, VoteValBufIdxD%, VLenV%, VMaxV%, 1, 0)
      LOOP
      IF VCnt% > 0 THEN
        VMinV% = CalcStatCrc%(BankV$)
        IF VMinV% <> C108E% THEN
          FOR VPosValBufIdxD% = 0 TO 4
            CALL MenuItem(LTRIM$(STR$(VPosValBufIdxD%)) + " " + ArgValBufIdxDat$(VPosValBufIdxD%))
          NEXT
          CALL SendColorTx("", 0, 0, 0)
          CALL SendColorTx("Assign which status (0-4);", 7, 0, 0)
          CALL ReadKeyMenu
          VRow% = VAL(C0978$)
          IF VRow% < 0 OR VRow% > 4 THEN
            CALL SendColorTx("Invalid selection!", 12, 0, 0)
            CALL PausePrompt
          ELSE
            VCXXXXXXXXXXX = CHR$(VRow%)
            OPEN C0C0C$ + "advstats.abr" FOR BINARY SHARED AS #2
            PUT #2, ParamSlotNumV% * 100 + VMinV% - 100, VCXXXXXXXXXXX
            CLOSE #2
            Alig$ = LCASE$(LEFT$(ArgValBufIdxDat$(VRow%), 1))
            IF Alig$ = "a" OR Alig$ = "e" THEN
              B$ = "n ~15"
            ELSE
              B$ = " ~15"
            END IF
            CALL AreaNote("~14" + RTRIM$(C0BCA$) + "~07 hast made thee a" + B$ + ArgValBufIdxDat$(VRow%), VMinV%, 12, "", 1)
          END IF
        ELSE
          CALL SendColorTx("Thou cannot change thy own status", 12, 0, 0)
          CALL PausePrompt
        END IF
      END IF
    END IF
  CASE "?"
    CALL ClearScr
    CALL ViewFile(C0C0C$ + "ab2.txt", "[L]ibrary", 10, 0)
    CALL PausePrompt
  CASE "X"
    VerValBufIdxDa% = 1
  END SELECT
LOOP
END SUB

' Display a castle's defensive structures (moat, wall, patrol, garrison).
SUB CastleInfo (ParamRecDataValueB AS T76)
CALL SendColorTx("Moat           : ;", 15.5, 1, 34)
IF ParamRecDataValueB.F40 = 1 THEN
  AV1AXXXXXXXXXXXXXXXX$ = "Yes"
ELSE
  AV1AXXXXXXXXXXXXXXXX$ = "No "
END IF
CALL SendColorTx(AV1AXXXXXXXXXXXXXXXX$, 15.5, 0, 0)
CALL SendColorTx("Wall           : ;", 15.5, 2, 34)
IF ParamRecDataValueB.F72 = 1 THEN
  AV1AXXXXXXXXXXXXXXXX$ = "Yes"
ELSE
  AV1AXXXXXXXXXXXXXXXX$ = "No "
END IF
CALL SendColorTx(AV1AXXXXXXXXXXXXXXXX$, 15.5, 0, 0)
IF ParamRecDataValueB.F52 > 1 THEN
  CALL SendColorTx("Barracks       : ;", 15.5, 3, 34)
  IF ParamRecDataValueB.F54 = 1 THEN
    AV1AXXXXXXXXXXXXXXXX$ = "Yes"
  ELSE
    AV1AXXXXXXXXXXXXXXXX$ = "No "
  END IF
  CALL SendColorTx(AV1AXXXXXXXXXXXXXXXX$, 15.5, 0, 0)
  CALL SendColorTx("Patrols        : ;", 15.5, 4, 34)
  IF ParamRecDataValueB.F74 = 1 THEN
    AV1AXXXXXXXXXXXXXXXX$ = "Yes"
  ELSE
    AV1AXXXXXXXXXXXXXXXX$ = "No "
  END IF
  CALL SendColorTx(AV1AXXXXXXXXXXXXXXXX$, 15.5, 0, 0)
  CALL SendColorTx("Cannon Turrets :;", 15.5, 5, 34)
  CALL SendColorTx(STR$(ParamRecDataValueB.F50) + "  ", 15.5, 0, 0)
END IF
IF ParamRecDataValueB.F26 > 0 THEN
  CALL SendColorTx("Damage         :;", 15.5, 6, 34)
  CALL SendColorTx(STR$(ParamRecDataValueB.F26) + "%", 15.5, 0, 0)
END IF
END SUB

' Run the town church menu (donate gold, pray, remove curse).
SUB ChurchMenu
DIM VEXXXXXXXXXXXXXXXX&, V12XXXXXXXXXXXXXXXX&
L29EDXXXXXXXXXXXXXXXX:
CONST Z29EDAXXXXXXXXXXXXXXX = 1
CALL ShowHdrS("The Church")
CALL MenuItem("Donate gold to church")
CALL MenuItem("Pray")
CALL MenuItem("Remove Curse")
CALL MenuItem("* Resurrect Dead Adventurer")
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 13, 0, 0)
CALL ReadKeyMenu
SELECT CASE C0978$
CASE "D"
  CALL SendColorTx("", 0, 0, 0)
  CALL ShowGoldAmt
  CALL SendColorTx("How much to donate;", 10, 0, 0)
  CALL ReadLineStr(10, "")
  VEXXXXXXXXXXXXXXXX& = VAL(C0978$)
  IF VEXXXXXXXXXXXXXXXX& > C01D0.F30 THEN
    CALL SendColorTx("", 0, 0, 0)
    CALL NoFundsM
  ELSEIF VEXXXXXXXXXXXXXXXX& > 0 THEN
    C01D0.F30 = C01D0.F30 - VEXXXXXXXXXXXXXXXX&
    CALL SendColorTx("", 0, 0, 0)
    CALL SendColorTx("Thou art truly a good person", 11, 0, 0)
    V12XXXXXXXXXXXXXXXX& = VEXXXXXXXXXXXXXXXX& \ (1 + C0E24%(1)) ^ 3
    IF V12XXXXXXXXXXXXXXXX& > 10 THEN V12XXXXXXXXXXXXXXXX& = 10
    C01D0.F92 = V12XXXXXXXXXXXXXXXX& + C01D0.F92
    IF V12XXXXXXXXXXXXXXXX& > 0 THEN CALL SendColorTx("+" + STR$(V12XXXXXXXXXXXXXXXX&) + " alignment", 29, 0, 0)
    CALL PausePrompt
  END IF
CASE "P"
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Turns remaining;", 2, 0, 0)
  CALL SendColorTx(STR$(C110C%), 14, 0, 0)
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Pray for", 11, 0, 0)
  CALL SendColorTx("", 0, 0, 0)
  CALL MenuItem("A 100 turns (+1 alignment)")
  CALL MenuItem("B 200 turns (+2 alignment)")
  CALL MenuItem("C 300 turns (+3 alignment)")
  CALL MenuItem("D 500 turns (+5 alignment)")
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Which (A-D);", 10, 0, 0)
  CALL ReadKeyMenu
  VBufValBufIdxDat% = 0
  SELECT CASE C0978$
  CASE "A"
    IF C110C% > 100 THEN
      C110C% = C110C% - 100
      VBufValBufIdxDat% = 1
    END IF
  CASE "B"
    IF C110C% > 200 THEN
      C110C% = C110C% - 200
      VBufValBufIdxDat% = 2
    END IF
  CASE "C"
    IF C110C% > 300 THEN
      C110C% = C110C% - 300
      VBufValBufIdxDat% = 3
    END IF
  CASE "D"
    IF C110C% > 500 THEN
      C110C% = C110C% - 500
      VBufValBufIdxDat% = 5
    END IF
  END SELECT
  IF VBufValBufIdxDat% > 0 THEN
    CALL SendColorTx("", 0, 0, 0)
    CALL SendColorTx("Thou take time to pray....", 13, 0, 0)
    CALL DelaySecond(3)
    CALL SendColorTx("+" + STR$(VBufValBufIdxDat%) + " alignment", 27, 0, 0)
    C01D0.F92 = C01D0.F92 + VBufValBufIdxDat%
    CALL PausePrompt
  END IF
CASE "*"
  CALL ShowHdrS("Resurrection")
  VStrValBufIdxDat% = PickYesNoCh%
  IF VStrValBufIdxDat% = 0 THEN
    CALL SendColorTx("", 0, 0, 0)
    CALL SendColorTx("Invalid player", 28, 0, 0)
    CALL PausePrompt
  ELSEIF C0E52%(VStrValBufIdxDat%) > 0 THEN
    CALL SendColorTx("", 0, 0, 0)
    CALL SendColorTx("Thou cannot resurrect a living player", 28, 0, 0)
    CALL PausePrompt
  ELSE
    CALL ShowGoldAmt
    VNumValBufIdx% = C0E24%(VStrValBufIdxDat%) ^ 2 * 100
    CALL SendColorTx("Resurrection of " + C0EAE$(VStrValBufIdxDat%) + " will cost thee" + STR$(VNumValBufIdx%) + " gold.", 13, 0, 0)
    CALL SendColorTx("", 0, 0, 0)
    CALL SendColorTx("Does thou wish to proceed (y/N);", 11, 0, 0)
    CALL ReadKeyMenu
    IF UCASE$(C0978$) = "Y" THEN
      IF VNumValBufIdx% > C01D0.F30 THEN
        CALL NoFundsM
      ELSE
        CALL SendColorTx("", 0, 0, 0)
        CALL SendColorTx("Contacting the gods....", 28, 0, 0)
        CALL DelaySecond(5)
        CALL SendColorTx("(Lightning flashes)", 9, 0, 0)
        CALL DelaySecond(2)
        C01D0.F30 = C01D0.F30 - VNumValBufIdx%
        C0E52%(VStrValBufIdxDat%) = CheckTil%(C0E24%(VStrValBufIdxDat%), C0F0A%(VStrValBufIdxDat%), 0)
        CALL SendColorTx("(" + C0EAE$(VStrValBufIdxDat%) + " awakens)", 11, 0, 0)
        C0EDC%(VStrValBufIdxDat%) = 0
        CALL PausePrompt
      END IF
    END IF
  END IF
CASE "R"
  CALL ShowHdrS("Remove Curse")
  IF 1 > C0E52%(2) AND 1 > C0E52%(3) AND 1 > C0E52%(4) THEN
    VStrValBufIdxDat% = 1
  ELSE
    VStrValBufIdxDat% = PickYesNoCh%
  END IF
  IF VStrValBufIdxDat% >= 1 OR VStrValBufIdxDat% <= 4 THEN
    CALL SendColorTx("", 0, 0, 0)
    IF 1 > C0E52%(VStrValBufIdxDat%) THEN
      CALL SendColorTx("Thou cannot remove a curse from a dead player", 28, 0, 0)
    ELSE
      CALL ShowGoldAmt
      IF (C0EDC%(VStrValBufIdxDat%) AND 16) = 0 THEN
        CALL SendColorTx("That player is not cursed", 11, 0, 0)
      ELSE
        VNumValBufIdx% = C0E24%(VStrValBufIdxDat%) * 10
        CALL SendColorTx("That will cost" + STR$(VNumValBufIdx%) + " to remove, (Y/n);", 13, 0, 0)
        CALL ReadKeyMenu
        IF C0978$ <> "N" THEN
          IF VNumValBufIdx% > C01D0.F30 THEN
            CALL NoFundsM
          ELSE
            C0EDC%(VStrValBufIdxDat%) = C0EDC%(VStrValBufIdxDat%) AND 239
            C01D0.F30 = C01D0.F30 - VNumValBufIdx%
            CALL SendColorTx("Done!", 10, 0, 0)
          END IF
        END IF
      END IF
    END IF
    CALL PausePrompt
  END IF
CASE ELSE
  EXIT SUB
END SELECT
GOTO L29EDXXXXXXXXXXXXXXXX
END SUB

' Load mission descriptions from MISSION.DAT and TOWNS.ABR.
SUB LoadMissns (ParamTextSt$, ParamItemId%)
DIM VEXXXXXXXXX&, ValueValBufI&, ValidValBufI&
OPEN C0C0C$ + "mission.dat" FOR INPUT SHARED AS #2
FOR VarValBufIdx% = 1 TO ParamItemId%
  LINE INPUT #2, AuxValBufIdxD$
NEXT
CLOSE #2
VerValBufIdx% = VAL(LEFT$(AuxValBufIdxD$, 3))
VoteValBufId% = VAL(RIGHT$(AuxValBufIdxD$, 3))
OPEN C0C0C$ + "towns.abr" FOR BINARY SHARED AS #2
VPosValBufId% = 0
VRowValBufId% = 999
DO WHILE VPosValBufId% <= 98
  VPosValBufId% = VPosValBufId% + 1
  BodyValBufIdx$ = INPUT$(42, #2)
  ValueValBufI& = VAL(MID$(BodyValBufIdx$, 35, 3)) - VerValBufIdx%
  ValidValBufI& = VAL(MID$(BodyValBufIdx$, 38, 3)) - VoteValBufId%
  VEXXXXXXXXX& = SQR(ValueValBufI& * ValueValBufI& + ValidValBufI& * ValidValBufI&)
  IF VRowValBufId% > VEXXXXXXXXX& AND MID$(BodyValBufIdx$, 33, 1) <> "D" THEN
    ParamTextSt$ = LEFT$(BodyValBufIdx$, 20)
    VRowValBufId% = VEXXXXXXXXX&
  END IF
LOOP
CLOSE #2
END SUB

' Interactive castle flag/banner designer.
SUB FlagDesign (ParamRecDat AS T115, ParamItemI1%)
4120 CALL ShowFlag(C0946%)
CALL SendColorTx("FLAG DESIGN", 11.1, 1, 1)
CALL SendColorTx("", 0, 0, 0)
CALL MenuItem("Color =" + STR$(ParamRecDat.F38))
CALL MenuItem("Design= " + ParamRecDat.F28)
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Change which;", 15, 0, 0)
CALL ReadKeyMenu
IF C0978$ = "C" THEN 4130
IF C0978$ = "D" THEN 4140
EXIT SUB
4130 CALL SendColorTx("", 0, 0, 0)
FOR VIdxValBufId% = 1 TO 7
  CALL SendColorTx(STR$(VIdxValBufId%) + "  ;", CSNG(VIdxValBufId%), 0, 0)
NEXT
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Enter new color (1-7);", 11, 0, 0)
CALL ReadLineStr(2, "")
C1128! = VAL(C0978$)
IF C1128! < 1 OR C1128! > 7 THEN 4120
ParamRecDat.F38 = C1128!
GOTO 4145
4140 CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Enter new flag design (8 char max);", 11, 0, 0)
CALL ReadLineStr(8, "")
IF C0978$ = "" THEN 4120
ParamRecDat.F28 = C0978$
GOTO 4145
4145 IF C110E% = 0 THEN
  OPEN C0C0C$ + "castles2.abr" FOR RANDOM SHARED AS #2
  PUT #2, ParamItemI1%, ParamRecDat
  CLOSE #2
END IF
CALL DrawAnsiBox
GOTO 4120
END SUB

' Run the tavern Roulette Chamber gambling mini-game.
SUB RouletteGm
DIM VEXXXXXXXXW&, VCntValBufId&
CONST Z42B1A = 1
3500 CALL ShowHdrS(ArrayValBufId$ + " Roulette Chamber")
IF C01D0.F30 = 0 THEN
  CALL SendColorTx("NO gold, NO entry!", 13, 3, 1)
  CALL DelaySecond(3)
  EXIT SUB
END IF
3511 CALL ShowGoldAmt
CALL SendColorTx("Amount to bet;", 15, 0, 0)
CALL ReadLineStr(10, "")
C1128! = VAL(C0978$)
IF C1128! < 0 OR INT(C1128!) <> C1128! THEN 3500
IF C1128! = 0 THEN EXIT SUB
3513 IF C1128! > C01D0.F30 THEN
  CALL SendColorTx("", 0, 0, 0)
  CALL NoFundsM
  GOTO 3500
END IF
3515 IF C1128! > 1D+05 THEN
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Exceeded house limit of 100000 gold!", 14, 0, 0)
  GOTO 3511
END IF
3518 C01D0.F30 = C01D0.F30 - C1128!
VEXXXXXXXXW& = C1128!
3520 CALL SendColorTx("", 0, 0, 0)
CALL MenuItem("Evens")
CALL MenuItem("Odds")
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 10, 0, 0)
CALL ReadKeyMenu
Block$ = C0978$
3526 IF Block$ <> "E" AND Block$ <> "O" THEN 3520
3540 VMinN% = MinIntValue%(37) - 1
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("The wheel is spinning;", 15, 0, 0)
3550 FOR VRec% = 1 TO 10
  CALL SendColorTx(".;", 15, 0, 0)
  CALL DelaySecond(.3)
NEXT
AVCA$ = STR$(VMinN%)
3555 CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("The number is" + AVCA$ + " -=>;", 15, 0, 0)
3557 IF VMinN% = 0 THEN
  CALL SendColorTx("You lose...", 15, 0, 0)
  CALL DrawAnsiBox
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("House keeps ALL bets!", 30, 0, 0)
  GOTO 3595
END IF
3560 IF INT(VMinN% / 2) = VMinN% / 2 AND Block$ = "E" THEN VCntValBufId& = VEXXXXXXXXW& * 2: GOTO 3590
3562 IF INT(VMinN% / 2) <> VMinN% / 2 AND Block$ = "O" THEN VCntValBufId& = VEXXXXXXXXW& * 2: GOTO 3590
3575 CALL SendColorTx("You lose...", 15, 0, 0)
CALL DrawAnsiBox
GOTO 3595
3590 BonusV$ = STR$(VCntValBufId&)
CALL SendColorTx("You WIN" + BonusV$ + " gold", 14, 0, 0)
C01D0.F30 = C01D0.F30 + VCntValBufId&
3595 CALL PausePrompt
GOTO 3500
END SUB

' Return the tile code at map coordinates (X, Y) for the current realm.
FUNCTION ReadTileId% (Slot%, Item%)
ReadTileId% = (ASC(GetMapCh$(Slot%, Item%)) AND 127) + 36 * C0D76%
END FUNCTION

' Parse the active BBS drop file (DORINFOx.DEF or DOOR.SYS).
SUB LoadDropSt (SlotN%, Drop AS T62, MsgT$)
DIM Answer$(20)
Attack$ = MsgT$
Attack$ = RTRIM$(Attack$)
IF C0030.F336 = 0 THEN
  C0A9A$ = "dorinfo" + LTRIM$(STR$(SlotN%)) + ".def"
ELSE
  C0A9A$ = "door.sys"
END IF
OPEN Attack$ + C0A9A$ FOR INPUT SHARED AS #2
IF C0030.F336 = 0 THEN
  FOR ValueVal% = 1 TO 12
    LINE INPUT #2, Answer$(ValueVal%)
  NEXT
  Drop.F52 = VAL(Answer$(5))
  Drop.F50 = VAL(MID$(Answer$(4), 4, LEN(Answer$(4)) - 3))
  Drop.F0 = UCASE$(Answer$(7) + " " + Answer$(8))
  Drop.F56 = VAL(Answer$(12))
  Drop.F60 = VAL(Answer$(10))
ELSE
  FOR ValueVal% = 1 TO 20
    LINE INPUT #2, Answer$(ValueVal%)
  NEXT
  Drop.F52 = VAL(Answer$(5))
  Drop.F50 = VAL(MID$(Answer$(1), 4, LEN(Answer$(1)) - 4))
  Drop.F0 = UCASE$(Answer$(10))
  Drop.F56 = VAL(Answer$(19))
  IF Answer$(20) = "GR" THEN
    Drop.F60 = 1
  ELSE
    Drop.F60 = 0
  END IF
END IF
CLOSE #2
END SUB

' Manage castle patrol centre guards and assignments.
SUB PatrolMenu (RecData AS T115, ItemIdx%)
L4F85XXXXX:
CONST Z4F85A = 1
CALL ShowHdrS("Patrol Centre")
CALL SendColorTx("Thy patrol centre has;", 15, 0, 0)
CALL SendColorTx(STR$(RecData.F80) + " guards", 14, 0, 0)
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Thy patrol size is;", 15, 0, 0)
CALL SendColorTx(STR$(RecData.F111) + " guards", 14, 0, 0)
CALL SendColorTx("", 0, 0, 0)
CALL MenuItem("Add Guards")
CALL MenuItem("Remove Guards")
CALL MenuItem("Set Patrol size")
CALL MenuItem("X Exit")
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 15, 0, 0)
CALL ReadKeyMenu
IF C0978$ = "X" THEN EXIT SUB
IF C0978$ = "A" THEN GOSUB L52C3XXXXX: GOTO L4F85XXXXX
IF C0978$ = "R" THEN GOSUB L552A: GOTO L4F85XXXXX
IF C0978$ = "S" THEN GOSUB L56E2: GOTO L4F85XXXXX
GOTO L4F85XXXXX
L52C3XXXXX:
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Thou has" + STR$(C01D0.F38) + " guards", 11, 0, 0)
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("How many to add;", 15, 0, 0)
CALL ReadLineStr(10, "")
C1128! = VAL(C0978$)
IF C1128! < 1 OR C1128! > C01D0.F38 THEN RETURN
C01D0.F38 = C01D0.F38 - C1128!
RecData.F80 = RecData.F80 + C1128!
CALL DrawAnsiBox
OPEN C0C0C$ + "castles2.abr" FOR RANDOM SHARED AS #2
PUT #2, ItemIdx%, RecData
CLOSE #2
RETURN
L552A:
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("How many guards to remove;", 15, 0, 0)
CALL ReadLineStr(10, "")
C1128! = VAL(C0978$)
IF C1128! < 1 OR C1128! > RecData.F80 THEN RETURN
RecData.F80 = RecData.F80 - C1128!
OPEN C0C0C$ + "castles2.abr" FOR RANDOM SHARED AS #2
PUT #2, ItemIdx%, RecData
CLOSE #2
C01D0.F38 = C01D0.F38 + C1128!
RETURN
L56E2:
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("How many guards in each patrol group (0=disable," + STR$(1000) + "=max);", 15, 0, 0)
CALL ReadLineStr(10, "")
C1128! = VAL(C0978$)
IF C1128! < 0 OR C1128! > 1000 THEN RETURN
RecData.F111 = C1128!
OPEN C0C0C$ + "castles2.abr" FOR RANDOM SHARED AS #2
PUT #2, ItemIdx%, RecData
CLOSE #2
RETURN
END SUB

' Update diplomatic stance between two kingdoms/nodes.
SUB SetRelatns (SlotNum%, RowPosN%)
DIM VCXXXXW AS STRING * 2, ValidVal!, ValueNum!
DIM ActiveNum(3) AS STRING * 8
ActiveNum(0) = "Enemy   "
ValueIdx%(0) = 12
ActiveNum(1) = "Neutral "
ValueIdx%(1) = 15
ActiveNum(2) = "Friend  "
ValueIdx%(2) = 11
ActiveNum(3) = "Alliance"
ValueIdx%(3) = 9
ValueStr% = 6
OPEN C0C0C$ + "\ibbs\dates.net" FOR BINARY AS #3
OPEN C0C0C$ + "\ibbs\status.net" FOR BINARY AS #4
CALL SendColorTx("#  System                  Status  Days #  System                  Status  Days ", 15.4, 0, 0)
FOR ValueRec% = 1 TO 99
  IF C0A00$(ValueRec%) <> "" AND ValueRec% <> VAL(C0A32$) THEN
    ValueStr% = ValueStr% + 1
    ActiveIdx$ = C0A00$(ValueRec%)
    IF LEN(ActiveIdx$) > 21 THEN ActiveIdx$ = LEFT$(ActiveIdx$, 21)
    ActiveIdx$ = ActiveIdx$ + SPACE$(22 - LEN(ActiveIdx$)) + ";"
    BannerVal$ = STR$(ValueRec%)
    IF ValueRec% < 10 THEN BannerVal$ = BannerVal$ + " "
    CALL SendColorTx(LTRIM$(BannerVal$) + " " + ActiveIdx$, 7, 80, 0)
    GET #4, ValueRec% * 2, VCXXXXW
    ValueBuf% = ASC(LEFT$(VCXXXXW, 1))
    IF ValueBuf% < 0 THEN ValueBuf% = 1
    IF ValueBuf% > 3 THEN ValueBuf% = 1
    ValueFlg% = ASC(RIGHT$(VCXXXXW, 1))
    IF ValueFlg% < 0 THEN ValueFlg% = 1
    IF ValueFlg% > 3 THEN ValueFlg% = 1
    CALL SendColorTx(LEFT$(ActiveNum(ValueFlg%), 1) + " ;", CSNG(ValueIdx%(ValueFlg%)), 80, 0)
    CALL SendColorTx(ActiveNum(ValueBuf%) + " ;", CSNG(ValueIdx%(ValueBuf%)), 80, 0)
    GET #3, ValueRec% * 2, VCXXXXW
    IF RIGHT$(VCXXXXW, 1) = "*" THEN
      ValidVal! = ASC(LEFT$(VCXXXXW, 1)) / 5
      BannerNum$ = LTRIM$(STR$(INT(ValidVal!)))
      ValueNum! = 10
    ELSE
      BannerNum$ = "---"
      ValueNum! = 4
    END IF
    IF LEN(BannerNum$) < 4 THEN BannerNum$ = BannerNum$ + SPACE$(4 - LEN(BannerNum$))
    IF ValueStr% MOD 2 = 1 THEN BannerNum$ = BannerNum$ + ";"
    CALL SendColorTx(BannerNum$, ValueNum!, 80, 0)
    IF ValueStr% = 46 THEN
      CALL PausePrompt
      CALL SendColorTx("", 0, 0, 0)
      ValueStr% = 0
    END IF
  ELSE
    VCXXXXW = CHR$(0) + CHR$(0)
    PUT #3, ValueRec% * 2, VCXXXXW
    VCXXXXW = CHR$(1) + CHR$(1)
    PUT #4, ValueRec% * 2, VCXXXXW
  END IF
NEXT
CLOSE #3
CLOSE #4
IF ValueStr% MOD 2 = 1 THEN CALL SendColorTx("", 0, 0, 0)
IF RowPosN% <> 1 THEN
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Which System (1-99,0=Quit);", 11, 80, 0)
  CALL ReadLineStr(2, "")
  VBEXXXXX% = VAL(C0978$)
  IF VBEXXXXX% < 1 OR VBEXXXXX% > 99 OR C0A00$(VBEXXXXX%) = "" OR VBEXXXXX% = VAL(C0A32$) THEN
    CALL SendColorTx("Invalid System", 28, 0, 0)
    CALL PausePrompt
    SlotNum% = 0
  ELSE
    SlotNum% = VBEXXXXX%
  END IF
END IF
END SUB

' Display outstanding incoming and outgoing army attacks.
SUB ShowAttack
DIM ValuePos AS T52, ValueTxt AS STRING * 10
CONST Z614FA = 1
ValueCnt% = 4
CALL ShowHdrS("Outstanding Attacks")
CALL SendColorTx("System              Date Sent  Guards    Knights   Bowmen    Catapults", 15, 0, 0)
OPEN C0C0C$ + "ibbs\attacks.net" FOR RANDOM SHARED AS #2
FOR ValueAmt% = 1 TO C111E%
  GET #2, ValueAmt%, ValuePos
  IF ValuePos.F0 = C108E% THEN
    AttackVal$ = C0A00$(ValuePos.F12)
    IF LEN(AttackVal$) > 20 THEN
      AttackVal$ = LEFT$(AttackVal$, 19)
    ELSE
      AttackVal$ = AttackVal$ + SPACE$(20 - LEN(AttackVal$))
    END IF
    CALL SendColorTx(AttackVal$ + ";", 12, 0, 0)
    CALL SendColorTx(ValuePos.F2 + " ;", 11, 0, 0)
    ValueTxt = STR$(ValuePos.F14)
    CALL SendColorTx(ValueTxt + ";", 13, 0, 0)
    ValueTxt = STR$(ValuePos.F18)
    CALL SendColorTx(ValueTxt + ";", 13, 0, 0)
    ValueTxt = STR$(ValuePos.F22)
    CALL SendColorTx(ValueTxt + ";", 13, 0, 0)
    ValueTxt = STR$(ValuePos.F26)
    CALL SendColorTx(ValueTxt, 13, 0, 0)
    ValueCnt% = ValueCnt% + 1
    IF ValueCnt% > 23 THEN
      CALL PausePrompt
      ValueCnt% = 0
    END IF
  END IF
NEXT
CLOSE #2
CALL PausePrompt
END SUB

' Manage local and inter-BBS player bounties.
SUB BountyMenu
DO
  CALL ShowHdrS("Bounties")
  CALL MenuItem("Add gold to a bounty")
  CALL MenuItem("Local Bounties")
  IF C1020% = 1 THEN CALL MenuItem("Network Bounties")
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Which;", 15, 0, 0)
  CALL ReadKeyMenu
  SELECT CASE C0978$
  CASE "A"
    GOSUB L68EB
  CASE "L"
    GOSUB L676D
  CASE "N"
    IF C1020% = 1 THEN
      CALL ClearScr
      ActiveStr$ = "ibbs\bounty.net"
      OPEN C0C0C$ + ActiveStr$ FOR BINARY SHARED AS #2
      CLOSE #2
      CALL ViewFile(C0C0C$ + ActiveStr$, "", 0, 0)
      CALL PausePrompt
    END IF
  CASE ELSE
    EXIT SUB
  END SELECT
LOOP
L676D:
CALL ShowHdrS("Local Bounties")
FOR ValueTmp% = 1 TO C1026%
  IF LEFT$(C0BD2(ValueTmp%), 1) <> "#" THEN
    CALL LoadCharRec(LEFT$(C0BD2(ValueTmp%), 17), ValidNum%)
    IF C0574.F124 > 0 THEN
      CALL SendColorTx(C0574.F200 + ";", 10, 0, 0)
      CALL SendColorTx(" " + STR$(C0574.F124), 14, 0, 0)
    END IF
  END IF
NEXT
CALL PausePrompt
RETURN
L68EB:
BannerIdx$ = "?"
CALL ShowHdrS("Add Bounty")
DO WHILE BannerIdx$ = "?"
  CALL SendColorTx("Enter adventurer's name;", 11, 0, 0)
  CALL PickUser(ValidIdx%, BannerIdx$, ValidStr%, ValidRec%, ValidBuf%, 0, 1)
LOOP
IF ValidIdx% > 0 THEN
  CALL SendColorTx("Current bounty:" + STR$(C0574.F124) + " gold", 14, 0, 0)
  CALL SendColorTx("", 0, 0, 0)
  CALL ShowGoldAmt
  CALL SendColorTx("How much gold to add;", 13, 0, 0)
  CALL ReadLineStr(8, "")
  C1128! = VAL(C0978$)
  IF C1128! > 0 THEN
    IF C1128! > C01D0.F30 THEN
      CALL NoFundsM
    ELSE
      C01D0.F30 = C01D0.F30 - C1128!
      IF ValidStr% = 0 THEN
        C0574.F124 = C0574.F124 + C1128!
        CALL SaveCharRec(BannerIdx$, ValidRec%, ValidBuf%, 0)
        CALL SendColorTx("Bounty placed", 27, 0, 0)
        ActiveStr$ = "~11" + RTRIM$(C0BCA$) + "~07 has placed a bounty on ~11" + RTRIM$(BannerIdx$) + " ~07of~14" + STR$(C1128!) + " gold"
        IF C1020% = 1 THEN CALL SendNotice(ActiveStr$, 100, "daily.log")
        CALL WriteLog(ActiveStr$, "daily")
      ELSE
        OPEN C0C0C$ + "outbount.net" FOR APPEND LOCK READ WRITE AS #6
        PRINT #6, BannerIdx$
        PRINT #6, C0EAE$(1)
        PRINT #6, STR$(C1128!)
        PRINT #6, STR$(ValidStr%)
        CLOSE #6
        CALL SendColorTx("Bounty will be posted in a few days", 27, 0, 0)
      END IF
      CALL DrawAnsiBox
      CALL PausePrompt
    END IF
  END IF
END IF
RETURN
END SUB

' Display the current game configuration (turns, time, joust limits).
SUB ShowCfgSet
CALL ShowHdrS("Game Configuration")
CALL SendColorTx("No. of turns per character :", 7, 3, 1)
CALL SendColorTx("Maximum time per character :", 7, 4, 1)
CALL SendColorTx("No. of jousts per character:", 7, 5, 1)
CALL SendColorTx("No. of duels per character :", 7, 6, 1)
CALL SendColorTx("Distance between castles   :", 7, 7, 1)
FOR VRowV% = 1 TO 7
  CALL SendColorTx("Orb Fragment" + STR$(VRowV%) + " :", 7, VRowV% + 8, 1)
NEXT
CALL SendColorTx(STR$(C0030.F338), 15, 3, 29)
CALL SendColorTx(STR$(C0030.F312), 15, 4, 29)
CALL SendColorTx(STR$(C0030.F344), 15, 5, 29)
CALL SendColorTx(STR$(C0030.F368), 15, 6, 29)
CALL SendColorTx(STR$(C0030.F346), 15, 7, 29)
FOR VRowV% = 1 TO 7
  SELECT CASE C102A%(VRowV%)
  CASE 1 TO 99
    AccumV$ = RTRIM$(LEFT$(C0BD2(C102A%(VRowV%)), 17))
    VIdxV% = 14
  CASE 200 TO 210
    AccumV$ = "Guardian #" + LTRIM$(STR$(C102A%(VRowV%) - 200))
    VIdxV% = 12
  CASE ELSE
    AccumV$ = "lost"
    VIdxV% = 10
  END SELECT
  CALL SendColorTx(AccumV$, CSNG(VIdxV%), VRowV% + 8, 18)
NEXT
CALL PausePrompt
END SUB

' Run the town equipment store (Buy, Sell, Arrange items from ITEMS.DAT).
SUB TownStoreM (TextS$, RowP%, ColP%)
DIM EV1CXX$(10), BntyVa%(10)
DIM AlignV$(10), BlockV%(10)
DIM Dela$(10), Buil%(10), Bonu%(62)
DIM Coun$(10), BVAC%(10)
DIM EVBE%(4), VNumV&
CONST Z732CA = 1
Value% = 0
Valid% = 0
VarVa% = 0
VCAXX% = 0
VCCXX% = 0
VCEXX% = 0
VecVa% = 0
VerVa% = 0
OPEN C0C0C$ + "items.dat" FOR INPUT SHARED AS #2
VoteV% = 0
DO WHILE NOT EOF(2) AND VoteV% < 62
  VoteV% = VoteV% + 1
  INPUT #2, Char$, CVDC$, VDEXX%, VRowN%, VRowN%, Bonu%(VoteV%), VColV%
  IF Bonu%(VoteV%) > 0 THEN
    SELECT CASE CVDC$
    CASE "w"
      Value% = Value% + 1
      EV1CXX$(Value%) = Char$
      BntyVa%(Value%) = Bonu%(VoteV%)
      IF Valid% = 0 THEN Valid% = VoteV%
    CASE "a"
      VarVa% = VarVa% + 1
      AlignV$(VarVa%) = Char$
      BlockV%(VarVa%) = Bonu%(VoteV%)
      IF VCAXX% = 0 THEN VCAXX% = VoteV%
    CASE "s"
      VCCXX% = VCCXX% + 1
      Dela$(VCCXX%) = Char$
      Buil%(VCCXX%) = Bonu%(VoteV%)
      IF VCEXX% = 0 THEN VCEXX% = VoteV%
    CASE "p"
      VecVa% = VecVa% + 1
      Coun$(VecVa%) = Char$
      BVAC%(VecVa%) = Bonu%(VoteV%)
      IF VerVa% = 0 THEN VerVa% = VoteV%
    END SELECT
  END IF
LOOP
CLOSE #2
2400 CALL ShowHdrS(TextS$ + " Store")
CALL MenuItem("Arrange")
CALL MenuItem("Buy")
CALL MenuItem("Sell")
CALL SendColorTx("Which;", 13, 7, 1)
CALL ReadKeyMenu
IF C0978$ = "S" THEN 3650
IF C0978$ = "A" THEN
  CALL EquipScreen
  GOTO 2400
END IF
2402 IF C0978$ <> "B" THEN EXIT SUB
2405 VIdx% = 1
EVBE%(1) = Value% - 1
EVBE%(2) = VarVa% - 1
EVBE%(3) = VCCXX% - 1
EVBE%(4) = VecVa% - 1
IF RowP% = 3 THEN VIdx% = 1
FOR VLen% = 1 TO 4
  EVBE%(VLen%) = INT(EVBE%(VLen%) * VIdx%)
NEXT
IF (ColP% AND 4) = 4 THEN EVBE%(1) = Value%
IF (ColP% AND 8) = 8 THEN EVBE%(2) = VarVa%
IF (ColP% AND 16) = 16 THEN EVBE%(3) = VCCXX%
IF (ColP% AND 32) = 32 THEN EVBE%(4) = VecVa%
2410 CALL ClearScr
CALL SendColorTx("We have the following available -", 15, 1, 1)
CALL SendColorTx("", 0, 0, 0)
CALL MenuItem("Weapons")
CALL MenuItem(C0B5E$(2))
CALL MenuItem("Projectile Weapons")
CALL MenuItem("Shields")
CALL MenuItem("Torches")
2414 CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 10, 0, 0)
CALL ReadKeyMenu
Activ$ = C0978$
IF C0978$ <> "W" AND C0978$ <> "T" AND C0978$ <> "A" AND C0978$ <> "P" AND C0978$ <> "S" THEN 2400
CALL ClearScr
CALL ShowGoldAmt
IF C0978$ = "W" THEN 2420
IF C0978$ = "T" THEN 2490
IF C0978$ = "A" THEN 2440
IF C0978$ = "P" THEN 2485
IF C0978$ = "S" THEN 2460
2420 CALL SendColorTx(" Weapons ", 11.1, 0, 0)
GOSUB L91ECXXXXXXXXXXXXX
FOR VLen% = 1 TO EVBE%(1)
  DoneValBufIdxDataT$ = EV1CXX$(VLen%)
  CALL MenuItem(CHR$(VLen% + 64) + " " + DoneValBufIdxDataT$ + ";")
  GOSUB 2590
  DoneValBufIdxDataT$ = STR$(BntyVa%(VLen%))
  VMinValBufIdxData% = Valid% - 1
  GOSUB L7CD3XXXXXXXXXXXXX
NEXT
GOTO 2500
L7CD3XXXXXXXXXXXXX:
DoneValBufIdxDataT$ = DoneValBufIdxDataT$ + SPACE$(10 - LEN(DoneValBufIdxDataT$))
CALL SendColorTx(DoneValBufIdxDataT$ + ";", 14, 0, 0)
FOR VRecValBufIdxData% = 1 TO 6
  IF (C0DE4%(VLen% + VMinValBufIdxData%) AND 2 ^ (VRecValBufIdxData% - 1)) <> 0 THEN
    CALL SendColorTx(LEFT$(C01A2$(VRecValBufIdxData%), 1) + ";", 6, 0, 0)
  ELSE
    CALL SendColorTx(" ;", 6, 0, 0)
  END IF
NEXT
CALL SendColorTx("", 6, 0, 0)
RETURN
2440 CALL SendColorTx(" " + C0B5E$(2) + " ", 11.1, 0, 0)
GOSUB L91ECXXXXXXXXXXXXX
FOR VLen% = 1 TO EVBE%(2)
  DoneValBufIdxDataT$ = AlignV$(VLen%)
  CALL MenuItem(CHR$(VLen% + 64) + " " + DoneValBufIdxDataT$ + ";")
  GOSUB 2590
  DoneValBufIdxDataT$ = STR$(BlockV%(VLen%))
  VMinValBufIdxData% = VCAXX% - 1
  GOSUB L7CD3XXXXXXXXXXXXX
2455 NEXT
GOTO 2500
2460 CALL SendColorTx(" Shields ", 11.1, 0, 0)
GOSUB L91ECXXXXXXXXXXXXX
FOR VLen% = 1 TO EVBE%(3)
  DoneValBufIdxDataT$ = Dela$(VLen%)
  CALL MenuItem(CHR$(VLen% + 64) + " " + DoneValBufIdxDataT$ + ";")
  GOSUB 2590
  DoneValBufIdxDataT$ = STR$(Buil%(VLen%))
  VMinValBufIdxData% = VCEXX% - 1
  GOSUB L7CD3XXXXXXXXXXXXX
2480 NEXT
GOTO 2500
2485 CALL SendColorTx(" Projectile Weapons ", 11.1, 0, 0)
GOSUB L91ECXXXXXXXXXXXXX
FOR VLen% = 1 TO EVBE%(4)
  DoneValBufIdxDataT$ = Coun$(VLen%)
  CALL MenuItem(CHR$(VLen% + 64) + " " + DoneValBufIdxDataT$ + ";")
  GOSUB 2590
  DoneValBufIdxDataT$ = STR$(BVAC%(VLen%))
  VMinValBufIdxData% = VerVa% - 1
  GOSUB L7CD3XXXXXXXXXXXXX
NEXT
GOTO 2500
2490 CALL SendColorTx("Torches, for illumination, are 10 gold each...", 15, 0, 0)
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("How many would thou like;", 11, 0, 0)
CALL ReadLineStr(10, "")
C1128! = VAL(C0978$)
IF C1128! < 1 THEN GOTO 2410
2492 IF C1128! * 10 > C01D0.F30 THEN CALL NoFundsM: GOTO 2410
2495 C01D0.F30 = C01D0.F30 - C1128! * 10
CALL AdjustInvQt(C01D0.F432, 102, C1128! * 1)
CALL SendColorTx(EV218XXXXXXXXXXXXX$, 15, 0, 0)
GOTO 2410
2500 VBufValBufIdxData% = VLen% - 1
CountValBufI$ = STR$(VBufValBufIdxData%)
2502 CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which (cr = none);", 13, 0, 0)
CALL ReadKeyMenu
C1128! = ASC(C0978$) - 64
IF CHR$(13) = C0978$ THEN 2410
IF C1128! < 1 OR VBufValBufIdxData% < C1128! THEN EXIT SUB
2504 IF Activ$ = "W" AND BntyVa%(C1128!) > C01D0.F30 THEN 2560
2505 IF Activ$ = "W" THEN VNumValBufIdxData% = BntyVa%(C1128!): ValueValBufIdxDat% = Valid% - 1 + C1128!: GOTO 2510
2506 IF Activ$ = "A" AND BlockV%(C1128!) > C01D0.F30 THEN 2560
2507 IF Activ$ = "A" THEN VNumValBufIdxData% = BlockV%(C1128!): ValueValBufIdxDat% = VCAXX% - 1 + C1128!: GOTO 2510
IF Activ$ = "P" AND BVAC%(C1128!) > C01D0.F30 THEN 2560
IF Activ$ = "P" THEN VNumValBufIdxData% = BVAC%(C1128!): ValueValBufIdxDat% = VerVa% - 1 + C1128!: GOTO 2510
2508 IF Buil%(C1128!) > C01D0.F30 THEN 2560
2509 VNumValBufIdxData% = Buil%(C1128!)
ValueValBufIdxDat% = VCEXX% - 1 + C1128!
2510 CALL AdjustInvQt(C01D0.F432, ValueValBufIdxDat%, 1)
C01D0.F30 = C01D0.F30 - VNumValBufIdxData%
2550 CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("May it aid thee in thy quest to rid the land of evil!", 14, 0, 0)
CALL PausePrompt
GOTO 2410
2560 CALL NoFundsM
GOTO 2410
2590 FOR VRecValBufIdxData% = 1 TO 21 - LEN(DoneValBufIdxDataT$)
  CALL SendColorTx(" ;", 15, 0, 0)
NEXT
RETURN
3650 CALL ShowHdrS("Sell Item")
ValidValBufIdxDat% = 0
FOR VLen% = 1 TO 62
  CountValBufI$ = STR$(VLen%)
  IF VLen% < 10 THEN CountValBufI$ = " " + CountValBufI$
  IF GetInvQt%(C01D0.F432, VLen%) > 0 AND Bonu%(VLen%) > 0 THEN
    CALL SendColorTx(CountValBufI$ + ". " + C0918$(VLen%) + SPACE$(30 - LEN(C0918$(VLen%))) + " -" + STR$(GetInvQt%(C01D0.F432, VLen%)), 11, 80, 0)
    ValidValBufIdxDat% = 1
  END IF
NEXT
IF ValidValBufIdxDat% = 0 THEN CALL SendColorTx(C0BCE$, 12, 0, 0): CALL PausePrompt: GOTO 2400
3680 CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 10, 80, 0)
CALL ReadLineStr(2, "")
C1128! = VAL(C0978$)
VRowN% = C1128!
IF C1128! < 1 OR C1128! > 62 THEN 2400
IF Bonu%(VRowN%) = 0 THEN 2400
3685 IF GetInvQt%(C01D0.F432, C1128! * 1) = 0 THEN
  CALL SendColorTx("Thou does not possess that", 28, 80, 0)
  CALL PausePrompt
  GOTO 3650
END IF
3687 CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("How many to sell;", 10, 80, 0)
CALL ReadLineStr(10, "")
C1128! = VAL(C0978$)
IF C1128! < 1 OR GetInvQt%(C01D0.F432, VRowN%) < C1128! THEN 3650
VarValBufIdxDataT% = Bonu%(VRowN%)
VNumV& = VarValBufIdxDataT% * .6
VNumV& = VNumV& * C1128!
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("I will give thee;", 7, 0, 0)
CALL SendColorTx(STR$(VNumV&) + " gold;", 14, 0, 0)
CALL SendColorTx(", does thou accept (y/N);", 7, 0, 0)
VNumValBufIdxData% = C1128!
3694
CALL ReadKeyMenu
IF C0978$ <> "Y" THEN 2400
3695 C01D0.F30 = C01D0.F30 + VNumV&
CALL AdjustInvQt(C01D0.F432, VRowN%, -VNumValBufIdxData%)
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Sold!", 15, 80, 0)
CALL DelaySecond(1)
GOTO 2400
L91ECXXXXXXXXXXXXX:
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Item                      Cost     Classes", 11, 0, 0)
CALL SendColorTx("------------------------------------------", 1, 0, 0)
RETURN
END SUB

' Interactive item selection menu for store and inventory actions.
SUB PickItemUi
L938D:
AVEXXXXXXXXXXXXX$ = "?"
CALL ShowHdrS("Leave Item")
DO WHILE AVEXXXXXXXXXXXXX$ = "?"
  CALL SendColorTx("Leave an item for which adventurer;", 10, 0, 0)
  CALL PickUser(VecValBufIdxData%, AVEXXXXXXXXXXXXX$, VerValBufIdxData%, VoteValBufIdxDat%, VPosValBufIdxDat%, 0, 0)
LOOP
IF VecValBufIdxData% = 0 THEN EXIT SUB
VRowValBufIdxDat% = 0
CALL ShowHdrS("Select Item")
FOR VColValBufIdxDat% = 1 TO 62
  BankValBufIdxData$ = STR$(VColValBufIdxDat%)
  IF VColValBufIdxDat% < 10 THEN BankValBufIdxData$ = " " + BankValBufIdxData$
  IF GetInvQt%(C01D0.F432, VColValBufIdxDat%) > 0 THEN
    CALL SendColorTx(BankValBufIdxData$ + ". " + C0918$(VColValBufIdxDat%) + SPACE$(30 - LEN(C0918$(VColValBufIdxDat%))) + " -" + STR$(GetInvQt%(C01D0.F432, VColValBufIdxDat%)), 11, 80, 0)
    VRowValBufIdxDat% = 1
  END IF
NEXT
FOR VColValBufIdxDat% = 1 TO 7
  IF C102A%(VColValBufIdxDat%) = C108E% THEN
    BankValBufIdxData$ = STR$(VColValBufIdxDat% + 90)
    CALL SendColorTx(BankValBufIdxData$ + ". Orb Fragment " + STR$(VColValBufIdxDat%) + SPACE$(15) + " - 1", 11, 80, 0)
    VRowValBufIdxDat% = 1
  END IF
NEXT
IF VRowValBufIdxDat% = 0 THEN CALL SendColorTx("Thou has no spare items to leave", 28, 0, 0): CALL PausePrompt: EXIT SUB
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 10, 0, 0)
CALL ReadLineStr(2, "")
C1128! = VAL(C0978$)
VA% = C1128!
IF C1128! < 1 OR C1128! > 62 AND C1128! < 91 OR C1128! > 97 THEN EXIT SUB
CALL SendColorTx("", 0, 0, 0)
IF C1128! > 90 THEN
  CALL LoadGame
  VB% = C1128! - 90
  IF VB% < 1 OR VB% > 7 THEN VB% = 0
  IF C102A%(VB%) <> C108E% OR VB% = 0 THEN
    CALL SendColorTx("Thou does not possess that", 28, 0, 0)
    CALL PausePrompt
    GOTO L938D
  ELSE
    VA% = CalcStatCrc%(AVEXXXXXXXXXXXXX$)
    IF VA% > 0 THEN
      C102A%(VB%) = VA%
      CALL SaveGame
      CALL AreaNote(C0EAE$(1) + " has given thee ~14Orb Fragment" + STR$(VB%), CalcStatCrc%(C0BC6$), 6, "Arrow Couriers", 1)
    END IF
  END IF
ELSE
  IF GetInvQt%(C01D0.F432, C1128! * 1) = 0 THEN
    CALL SendColorTx("Thou does not possess that", 28, 0, 0)
    CALL PausePrompt
    GOTO L938D
  END IF
  CALL SendColorTx("How many to leave;", 10, 0, 0)
  CALL ReadLineStr(10, "")
  C1128! = VAL(C0978$)
  IF C1128! < 1 OR GetInvQt%(C01D0.F432, VA%) < C1128! THEN
    CALL SendColorTx("Bad amount", 28, 0, 0)
    CALL PausePrompt
    GOTO L938D
  END IF
  VEA% = C1128!
  CALL AdjustInvQt(C01D0.F432, VA%, -VEA%)
  CALL AdjustInvQt(C0574.F432, VA%, VEA%)
  C0574.F198 = CalcExpNeed%(4)
  CALL SaveCharRec(AVEXXXXXXXXXXXXX$, VoteValBufIdxDat%, VPosValBufIdxDat%, 0)
  CALL AreaNote(C0EAE$(1) + " has given thee" + STR$(VEA%) + " " + C0918$(VA%) + "(s)", CalcStatCrc%(C0BC6$), 6, "Arrow Couriers", 1)
END IF
CALL DrawAnsiBox
CALL SendColorTx("Done!", 15, 0, 0)
CALL PausePrompt
END SUB
