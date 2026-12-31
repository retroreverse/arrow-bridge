' ============================================================================
' ARROWMF2.BAS - Arrow Bridge II Core Door I/O, Character, and Spell Routines
' ============================================================================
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
DECLARE FUNCTION ReadTileId% (Id%, Dy%)
DECLARE SUB AdjustInvQt (Arg$, Id%, Dy%)
DECLARE SUB SendWrapped (Id$, Dy%)
DECLARE SUB ShowCharRow ()
DECLARE SUB DelaySecond (Dy!)
DECLARE SUB LogErrorMsg (Dy$)
DECLARE FUNCTION CalcExpNeed% (Dy%)
DECLARE SUB SendColorTx (Idx$, Arg!, Id%, Dy%)
DECLARE SUB WaitKeyChar ()
DECLARE SUB ReadKeyMenu ()
DECLARE SUB ReadLineStr (Id%, Dy$)
DECLARE SUB DecodeGridX (Id%, Dy$)
DECLARE SUB DecodeGridY (Id%, Dy$)
DECLARE SUB ShowRegInfo ()
DECLARE FUNCTION CheckTimeUp% (Id%, Dy%)
DECLARE SUB FlushInputB ()
DECLARE SUB DrawAnsiBox ()
DECLARE SUB SplitPosXY3 (Arg$, Id%, Dy%)
DECLARE SUB PausePrompt ()
DECLARE FUNCTION CalcStatCrc% (Dy$)
DECLARE SUB LoadCharRec (Id$, Dy%)
DECLARE SUB SaveCharRec (Idx$, Arg%, Id%, Dy%)
DECLARE FUNCTION PackGridPos$ (Id%, Dy%)
DECLARE SUB InitComPort (Id$, Dy!)
DECLARE FUNCTION MinIntValue% (Dy!)
DECLARE FUNCTION PickChar% (Dy%)
DECLARE SUB ChatMode ()
DECLARE SUB ClearScr ()
DECLARE SUB MenuItem (Dy$)
DECLARE SUB ClearEol (Dy%)
DECLARE FUNCTION TimeLeft& ()
DECLARE SUB PickUser (Num%, Amt$, Cnt%, Idx%, Arg%, Id%, Dy%)
DECLARE SUB LoadGame ()
DECLARE SUB SaveGame ()
DECLARE SUB SetNodeS (Arg%, Id$, Dy$)
DECLARE FUNCTION PadZeroS$ (Dy$)
DECLARE FUNCTION RegHashS$ (Dy$)
DECLARE SUB SetMapCh (Id%, Dy%)
DECLARE FUNCTION GetMapCh$ (Id%, Dy%)
DECLARE SUB ShowHdrS (Dy$)
DECLARE FUNCTION CheckTil% (Arg%, Id%, Dy%)
DECLARE SUB WrapText (Id$, Dy%)
DECLARE FUNCTION GetInvQt% (Id$, Dy%)
DECLARE SUB ShowCond (Idx%, Arg%, Id$, Dy%)
DECLARE SUB AreaNote (Cnt$, Idx%, Arg%, Id$, Dy%)
DECLARE SUB SendBeep (Dy$)
DECLARE SUB DrawBarS ()
DECLARE SUB GetNodes (Dy$)
DECLARE SUB PostNotice (Cnt$, Idx$, Arg%, Id$, Dy%)
DECLARE SUB CloseComm CDECL ALIAS "_close_comm" ()
DECLARE SUB ClearInputBuffer CDECL ALIAS "_clear_input_buffer" ()
DECLARE FUNCTION DataWaiting% CDECL ALIAS "_data_waiting" ()
DECLARE FUNCTION ReadChar% CDECL ()
DECLARE FUNCTION CarrierLost% CDECL ALIAS "_carrier_state" ()
DECLARE SUB Transmit CDECL ALIAS "_transmit_string" (A0$)
DECLARE SUB DVPause ()
DECLARE FUNCTION AlignLabelS$ (Dy%)
DECLARE SUB EquipScreen ()
DECLARE FUNCTION RandRange1N% (Dy$)
DECLARE SUB FormatDateS ()
DECLARE SUB ShowTopList ()
DECLARE SUB LookupItems (Flg%, Opt%, Msg%, Txt%, Rec$, Num%, Amt$, Cnt%, Idx$, Arg%, Id$, Dy%)
DECLARE FUNCTION FindCharIdx% ()
DECLARE SUB CloseDoorEx ()
DECLARE SUB LoadArmyRec (Num%, Amt%, Cnt&, Idx&, Arg&, Id&, Dy%)
DECLARE SUB LoadDungeon (Id%, Dy%)
DECLARE SUB PromptMsgLn (Id$, Dy%)
DECLARE SUB ShowGoldAmt ()
DECLARE FUNCTION PickYesNoCh% ()
DECLARE SUB LoadPlayers ()
DECLARE FUNCTION DecodeLongS& (Dy%)
DECLARE SUB SaveArmyRec (Num%, Amt%, Cnt&, Idx&, Arg&, Id&, Dy%)
DECLARE SUB DrawMapHud1 ()
DECLARE SUB CastSpellUi (Id%, Dy%)
DECLARE SUB ToggleState ()
COMMON SHARED C0030XXXXX AS T370, C01A2XXXXX$(), C01D0XXXXX AS T932, C0574XXXXX AS T932, C0918XXXXX$(), C0946XXXXX%, C0948XXXXX%, C094AXXXXX!(), C0978XXXXX$
COMMON SHARED C097CXXXXX%, PAD097EXX AS STRING * 4, C0982XXXXX AS STRING * 79, C09D2XXXXX() AS STRING * 20, C0A00XXXXX$(), C0A2EXXXXX$
COMMON SHARED C0A32XXXXX$, C0A36XXXXX$(), C0A64XXXXX() AS STRING * 3, C0A92XXXXX$, C0A96XXXXX$, C0A9AXXXXX$, PAD0A9EXX AS STRING * 62, PAD0ADCXX AS STRING * 17, PAD0AEDXX AS STRING * 16, C0AFEXXXXX() AS STRING * 1
COMMON SHARED C0B2CXXXXX() AS STRING * 2, PAD0B5AXX AS STRING * 4, C0B5EXXXXX$(), C0B8CXXXXX$, C0B90XXXXX() AS STRING * 80, PAD0BBEXX AS STRING * 8
COMMON SHARED C0BC6XXXXX$, C0BCAXXXXX$, C0BCEXXXXX$, C0BD2XXXXX() AS STRING * 20, C0C00XXXXX$, C0C04XXXXX$, C0C08XXXXX$, C0C0CXXXXX$, C0C10XXXXX$, C0C14XXXXX$
COMMON SHARED C0C18XXXXX$, C0C1CXXXXX() AS STRING * 1, C0C4AXXXXX() AS STRING * 16, C0C78XXXXX%(), C0CA6XXXXX%(), C0CD4XXXXX$, C0CD8XXX$, C0CDCXXX$
COMMON SHARED C0CE0XXX$(), C0D0EXXX$(), PAD0D3CXX AS STRING * 2, C0D3EXXX%, C0D40XXX%, C0D42XXX%(), C0D70XXX%, C0D72XXX%, PAD0D74XX AS STRING * 2
COMMON SHARED C0D76XXX%, C0D78XXX%, PAD0D7AXX AS STRING * 4, C0D7EXXX%(), C0DACXXX%, PAD0DAEXX AS STRING * 2, C0DB0XXX%(), PAD0DDEXX AS STRING * 4
COMMON SHARED C0DE2XXX%, C0DE4XXX%(), C0E12XXXX%, PAD0E14XX AS STRING * 2, C0E16XXX%, C0E18XXX%, C0E1AXXX%, C0E1CXXX%, C0E1EXXX%, C0E20XXX%
COMMON SHARED PAD0E22XX AS STRING * 2, C0E24XXX%(), C0E52XXX%(), C0E80XXX%(), C0EAEXXX$(), C0EDCXXX%(), C0F0AXXX%(), C0F38XXX&()
COMMON SHARED C0F66XXX%(), C0F94XXX%(), C0FC2XXX%(), C0FF0XXX%(), C101EXXX%, C1020XXX%, PAD1022XX AS STRING * 2, C1024XXX%, C1026XXX%
COMMON SHARED PAD1028XX AS STRING * 2, C102AXXX%(), C1058XXX%(), C1086XXX%, PAD1088XX AS STRING * 6, C108EXXX%, PAD1090XX AS STRING * 6
COMMON SHARED C1096XXX!(), PAD10C4XX AS STRING * 2, C10C6XXX%(), C10F4XXX%, PAD10F6XX AS STRING * 4, C10FAXXX!, C10FEXXX!, C1102XXX!
COMMON SHARED PAD1106XX AS STRING * 2, C1108XXX!, C110CXXX%, C110EXXX%, C1110XXX%, C1112XXX%, C1114XXX%, C1116XXX%, C1118XXX%, C111AXXX%
COMMON SHARED C111CXXX%, C111EXXX%, C1120XXX!, PAD1124XX AS STRING * 4, C1128XXXX!, C112CXXXX&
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
IF ERR = 70 THEN CALL DelaySecond(1): RESUME
IF ERR = 53 AND C0DACXXX% = 1 THEN C0DACXXX% = 2: RESUME NEXT
CALL SendColorTx("Error #" + STR$(ERR) + " in Arrowbridge", 15, 0, 0)
END

' Adjust the packed 16-bit quantity of an inventory slot in place.
SUB AdjustInvQt (TextStr$, ItemId%, RowPos%)
VEXXXX% = GetInvQt%(TextStr$, ItemId%)
IF ItemId% > 0 AND ItemId% < 250 THEN
  VEXXXX% = VEXXXX% + RowPos%
  VoteVal% = LEN(TextStr$)
  TextStr$ = LEFT$(TextStr$, ItemId% * 2 - 2) + MKI$(VEXXXX%) + RIGHT$(TextStr$, VoteVal% - ItemId% * 2)
END IF
END SUB

' Return a formatted alignment string (Good, Evil, or Neutral + score).
FUNCTION AlignLabelS$ (SlotNu%)
AVEXXXX$ = "Neutral"
IF SlotNu% > 1 THEN AVEXXXX$ = "Good"
IF SlotNu% < -1 THEN AVEXXXX$ = "Evil"
AlignLabelS$ = AVEXXXX$ + " (" + LTRIM$(STR$(ABS(SlotNu%))) + ")"
END FUNCTION

' Interactive party equipment management screen.
SUB EquipScreen
DO
  CALL ShowHdrS("Arrange Equipment")
  CALL SendColorTx("Select character -", 3, 0, 0)
  CALL SendColorTx("", 0, 0, 0)
  FOR VoteNum% = 1 TO 4
    IF ASC(C0EAEXXX$(VoteNum%) + CHR$(0)) <> 0 THEN
      CALL MenuItem(LTRIM$(STR$(VoteNum%)) + " " + C0EAEXXX$(VoteNum%))
    END IF
  NEXT
  CALL SendColorTx("", 0, 0, 0)
  CALL SendColorTx("Which;", 10, 0, 0)
  CALL ReadKeyMenu
  VoteIdx% = VAL(C0978XXXXX$)
  IF VoteIdx% < 1 OR VoteIdx% > 4 THEN EXIT SUB
  IF ASC(C0EAEXXX$(VoteIdx%) + CHR$(0)) = 0 THEN
    CALL SendColorTx("", 0, 0, 0)
    CALL SendColorTx("Thou cannot arrange equipment for that player", 12, 0, 0)
    CALL PausePrompt
    EXIT SUB
  END IF
  GOSUB L04D9XXXX
LOOP
EXIT SUB
L04D9XXXX:
VoteStr% = C0F0AXXX%(VoteIdx%)
VPosVal% = C0F66XXX%(VoteIdx%)
VRowVal% = C0F94XXX%(VoteIdx%)
VColVal% = C0FC2XXX%(VoteIdx%)
VIdxVal% = C0FF0XXX%(VoteIdx%)
CALL ShowHdrS("Arrange Equipment")
CALL SendColorTx("Character : " + C0EAEXXX$(VoteIdx%), 13, 1, 48)
CALL SendColorTx(C01A2XXXXX$(VoteStr%), 7, 2, 60)
CALL MenuItem("Weapon      :")
AccumVal$ = RTRIM$(C0B5EXXXXX$(2))
AccumVal$ = AccumVal$ + SPACE$(12 - LEN(AccumVal$)) + ":"
CALL MenuItem(AccumVal$)
CALL MenuItem("Shield      :")
CALL MenuItem("Projectile  :")
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx(C0918XXXXX$(VPosVal%), 15, 3, 17)
CALL SendColorTx(C0918XXXXX$(VRowVal%), 15, 4, 17)
CALL SendColorTx(C0918XXXXX$(VColVal%), 15, 5, 17)
CALL SendColorTx(C0918XXXXX$(VIdxVal%), 15, 6, 17)
CALL MenuItem("Quit")
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 10, 0, 0)
CALL ReadKeyMenu
IF C0978XXXXX$ = "Q" THEN RETURN
CALL SendColorTx("", 0, 0, 0)
BVFCXXXX$ = C0978XXXXX$
SELECT CASE BVFCXXXX$
CASE "W"
  ValueVal% = VPosVal%
CASE "A"
  ValueVal% = VRowVal%
CASE "S"
  ValueVal% = VColVal%
CASE "P"
  ValueVal% = VIdxVal%
CASE ELSE
  RETURN
END SELECT
CALL SendColorTx("    Item                  Qty Factor", 6, 0, 0)
CALL SendColorTx("------------------------------------", 5, 0, 0)
ValueNum% = 0
FOR VoteNum% = 1 TO 62
  IF (GetInvQt%(C01D0XXXXX.F432, VoteNum%) > 0 OR VoteNum% = ValueVal%) AND LCASE$(C0AFEXXXXX(VoteNum%)) = LCASE$(BVFCXXXX$) THEN
    ValueNum% = ValueNum% + 1
    VRowVal% = LEN(C0918XXXXX$(VoteNum%))
    IF (C0DE4XXX%(VoteNum%) AND 2 ^ (VoteStr% - 1)) > 0 THEN
      ValueIdx% = 1
    ELSE
      ValueIdx% = 0
    END IF
    AccumVal$ = " "
    IF VoteNum% = ValueVal% THEN AccumVal$ = "*"
    IF ValueIdx% = 1 THEN
      CALL MenuItem(CHR$(ValueNum% + 64) + " " + C0918XXXXX$(VoteNum%) + SPACE$(20 - VRowVal%) + ";")
      ValueStr% = 15
      ValueRec% = 5
      ValueBuf% = 3
    ELSE
      CALL SendColorTx("(" + CHR$(ValueNum% + 64) + ")" + " " + C0918XXXXX$(VoteNum%) + SPACE$(20 - VRowVal%) + ";", 8, 0, 0)
      ValueStr% = 8
      ValueRec% = 8
      ValueBuf% = 8
    END IF
    CALL SendColorTx(AccumVal$ + ";", CSNG(ValueStr%), 0, 0)
    VRowVal% = GetInvQt%(C01D0XXXXX.F432, VoteNum%)
    IF VoteNum% = ValueVal% THEN VRowVal% = VRowVal% + 1
    AccumVal$ = STR$(VRowVal%)
    CALL SendColorTx(AccumVal$ + SPACE$(5 - LEN(AccumVal$)) + ";", CSNG(ValueRec%), 0, 0)
    CALL SendColorTx(LTRIM$(STR$(C0DB0XXX%(VoteNum%))), CSNG(ValueBuf%), 0, 0)
  END IF
NEXT
CALL MenuItem("Z None")
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Select Item;", 11, 0, 0)
CALL ReadKeyMenu
ValueNum% = 0
ValueFlg% = 0
FOR VoteNum% = 1 TO 62
  IF (GetInvQt%(C01D0XXXXX.F432, VoteNum%) > 0 OR VoteNum% = ValueVal%) AND LCASE$(C0AFEXXXXX(VoteNum%)) = LCASE$(BVFCXXXX$) THEN
    ValueNum% = ValueNum% + 1
    IF ASC(C0978XXXXX$) - 64 = ValueNum% THEN
      ValueFlg% = VoteNum%
    END IF
  END IF
NEXT
IF C0978XXXXX$ = "Z" THEN
  IF ValueVal% > 0 THEN CALL AdjustInvQt(C01D0XXXXX.F432, ValueVal%, 1)
  SELECT CASE BVFCXXXX$
  CASE "W"
    C0F66XXX%(VoteIdx%) = 0
  CASE "A"
    C0F94XXX%(VoteIdx%) = 0
  CASE "S"
    C0FC2XXX%(VoteIdx%) = 0
  CASE "P"
    C0FF0XXX%(VoteIdx%) = 0
  END SELECT
ELSE
  IF ValueFlg% < 1 OR ValueFlg% > 62 THEN ValueFlg% = 0
  IF ValueFlg% > 0 AND LCASE$(C0AFEXXXXX(ValueFlg%)) = LCASE$(BVFCXXXX$) THEN
    IF GetInvQt%(C01D0XXXXX.F432, ValueFlg%) > 0 OR ValueFlg% = ValueVal% THEN
      IF (C0DE4XXX%(ValueFlg%) AND 2 ^ (VoteStr% - 1)) > 0 THEN
        IF ValueVal% > 0 THEN CALL AdjustInvQt(C01D0XXXXX.F432, ValueVal%, 1)
        CALL AdjustInvQt(C01D0XXXXX.F432, ValueFlg%, -1)
        SELECT CASE BVFCXXXX$
        CASE "W"
          C0F66XXX%(VoteIdx%) = ValueFlg%
        CASE "A"
          C0F94XXX%(VoteIdx%) = ValueFlg%
        CASE "S"
          C0FC2XXX%(VoteIdx%) = ValueFlg%
        CASE "P"
          C0FF0XXX%(VoteIdx%) = ValueFlg%
        END SELECT
      ELSE
        CALL SendColorTx("", 0, 0, 0)
        CALL SendColorTx("That character cannot use that item", 12, 0, 0)
        CALL PausePrompt
      END IF
    ELSE
      CALL SendColorTx("", 0, 0, 0)
      CALL SendColorTx("Thou does not possess that item", 12, 0, 0)
      CALL PausePrompt
    END IF
  END IF
END IF
GOTO L04D9XXXX
END SUB

' Return a random integer in the range 1..N.
FUNCTION RandRange1N% (TextSt$)
DIM PADFFF2 AS STRING * 4, ValueVa&, ValidVa&
ValueVa& = 10012
FOR VoteRec% = 1 TO LEN(TextSt$)
  VoteBuf% = ASC(MID$(TextSt$, VoteRec%, 1) + CHR$(0))
  FOR VoteFlg% = 0 TO 7
    VotePos% = 2 ^ VoteFlg%
    VPosNum% = (VoteBuf% AND VotePos%) \ VotePos%
    ValidVa& = (2 AND ValueVa&) \ 2 XOR (16384 AND ValueVa&) \ 16384 XOR VPosNum%
    ValueVa& = (ValueVa& * 2 OR ValidVa&) AND 32767
  NEXT
NEXT
RandRange1N% = ValueVa&
END FUNCTION

' Word-wrap and send a text message to the terminal with color codes.
SUB SendWrapped (NameSt$, ColPos%) STATIC
'$STATIC
DIM G136AXX$(10), G1396%(10)
IF (ColPos% AND 32) > 0 THEN
  G13AC% = 0
  ColPos% = ColPos% AND 223
END IF
IF NameSt$ <> "" THEN
  G13AC% = G13AC% + 1
  G136AXX$(G13AC%) = NameSt$
  G1396%(G13AC%) = ColPos%
END IF
CONST Z17E5A = 1
IF G13AC% > 9 THEN
  FOR G13AE% = 1 TO 9
    G136AXX$(G13AE%) = G136AXX$(G13AC% + G13AE% - 9)
    G1396%(G13AE%) = G1396%(G13AC% + G13AE% - 9)
  NEXT
  G13AC% = 9
END IF
IF C1024XXX% = 1 THEN G13AC% = 0
FOR G13AE% = 1 TO 9
  IF G13AE% <= G13AC% THEN
    IF LEN(G136AXX$(G13AE%)) < 36 THEN
      G13B0$ = G136AXX$(G13AE%) + SPACE$(36 - LEN(G136AXX$(G13AE%)))
    ELSE
      G13B0$ = LEFT$(G136AXX$(G13AE%), 36)
    END IF
    CALL SendColorTx(">;", 7, G13AE% + 12, 2)
    G13C0% = G1396%(G13AE%)
    G13C2% = 1
    G13C4$ = ""
    DO WHILE LEN(G13B0$) >= G13C2%
      G13C8$ = MID$(G13B0$, G13C2%, 1)
      G13C2% = G13C2% + 1
      IF G13C8$ = "~" THEN
        IF G13C4$ <> "" THEN CALL SendColorTx(G13C4$ + ";", CSNG(G13C0%), 80, 0)
        G13C4$ = ""
        G13C0% = VAL(MID$(G13B0$, G13C2%, 2))
        G13C2% = G13C2% + 2
      ELSE
        G13C4$ = G13C4$ + G13C8$
      END IF
    LOOP
    IF G13C4$ <> "" THEN CALL SendColorTx(G13C4$, CSNG(G13C0%), 80, 0)
  ELSE
    CALL SendColorTx(SPACE$(37), 0, G13AE% + 12, 2)
  END IF
NEXT
END SUB

' Display a single character summary row in the party roster.
SUB ShowCharRow
VCXXXX% = ASC(UCASE$(C0978XXXXX$) + CHR$(0))
IF VCXXXX% < 32 AND VCXXXX% <> 13 AND VCXXXX% <> 8 OR VCXXXX% > 91 THEN C0978XXXXX$ = ""
END SUB

' Format the current MM-DD-YY date string as DD Mon YY.
SUB FormatDateS
IF C0978XXXXX$ = C0BCEXXXXX$ THEN C0978XXXXX$ = " ": EXIT SUB
VCXXXW% = VAL(LEFT$(C0978XXXXX$, 2))
IF VCXXXW% > 12 OR VCXXXW% < 1 THEN VCXXXW% = 0
C0978XXXXX$ = MID$(C0978XXXXX$, 4, 2) + " " + C0A64XXXXX(VCXXXW%) + " " + RIGHT$(C0978XXXXX$, 2)
END SUB

' Pause execution for the requested number of seconds, yielding CPU.
SUB DelaySecond (ColorI!)
CONST Z1C32A = 1
VEXXXW! = TIMER
DO WHILE TIMER - VEXXXW! < ColorI! AND TIMER - VEXXXW! >= 0
  CALL DVPause
LOOP
END SUB

' Display the top characters leaderboard from TOPCHARS.ABR.
SUB ShowTopList
DIM PADFFF2 AS STRING * 4
GOSUB L1CBB
CALL ShowRegInfo
EXIT SUB
L1CBB:
DIM AccumNum$(21, 5)
C01D0XXXXX.F104 = C0D40XXX% - C110CXXX% + C01D0XXXXX.F104
CALL DrawAnsiBox
CALL ClearScr
CALL SendColorTx(C0982XXXXX, 2, 1, 1)
CALL SendColorTx("Total turns played to date           :;", 7, 0, 0)
CALL SendColorTx(STR$(C01D0XXXXX.F104), 15, 0, 0)
CALL SendColorTx(C0982XXXXX, 2, 0, 0)
VColNum% = 0
OPEN C0C0CXXXXX$ + "topchars.abr" FOR INPUT SHARED AS #2
FOR VIdxNum% = 1 TO 20
  FOR VCntVal% = 1 TO 4
    INPUT #2, AccumNum$(VIdxNum%, VCntVal%)
  NEXT
NEXT
CLOSE #2
FOR VIdxNum% = 1 TO 20
  IF AccumNum$(VIdxNum%, 1) = RTRIM$(C0BCAXXXXX$) THEN
    VColNum% = 2
    GOSUB L1F7B
  END IF
NEXT
IF VColNum% = 1 THEN 2430
IF VAL(AccumNum$(20, 2)) < C01D0XXXXX.F235 AND VColNum% = 0 THEN VIdxNum% = 20: GOSUB L1F7B: GOTO 2430
RETURN
L1F7B: AccumNum$(VIdxNum%, 1) = C0BCAXXXXX$
AccumNum$(VIdxNum%, 2) = STR$(C01D0XXXXX.F235)
IF C01D0XXXXX.F146 > 0 THEN AccumNum$(VIdxNum%, 2) = AccumNum$(VIdxNum%, 2) + " (Z)"
AccumNum$(VIdxNum%, 3) = C01A2XXXXX$(C0F0AXXX%(1))
AccumNum$(VIdxNum%, 4) = DATE$
VColNum% = 1
RETURN
2430 FOR VLenVal% = 1 TO 19
  FOR VCntVal% = VLenVal% + 1 TO 20
    IF VAL(AccumNum$(VLenVal%, 2)) <= VAL(AccumNum$(VCntVal%, 2)) THEN
      FOR VMaxVal% = 1 TO 4
        SWAP AccumNum$(VLenVal%, VMaxVal%), AccumNum$(VCntVal%, VMaxVal%)
      NEXT
    END IF
  NEXT
NEXT
OPEN C0C0CXXXXX$ + "topchars.abr" FOR OUTPUT LOCK READ AS #2
FOR VIdxNum% = 1 TO 20
  FOR VCntVal% = 1 TO 4
    PRINT #2, AccumNum$(VIdxNum%, VCntVal%)
  NEXT
NEXT
CLOSE #2
RETURN
END SUB

' Look up item attributes from ITEMS.DAT by slot/item index.
SUB LookupItems (SlotNum%, ItemIdx%, RowPosN%, ColPosN%, PathStr$, TypeIdx%, ItemStr$, CharIdx%, PromptS$, OptCode%, FileSt$, MapPos%)
PathStr$ = "Hands"
TypeIdx% = 1
ItemStr$ = "None"
CharIdx% = 1
PromptS$ = ItemStr$
OptCode% = 1
FileSt$ = ItemStr$
MapPos% = 0
OPEN C0C0CXXXXX$ + "items.dat" FOR INPUT SHARED AS #2
VCXXXV% = 0
DO WHILE NOT EOF(2)
  INPUT #2, AlignVal$, BuildVal$, VBufVal%, VStrVal%, VNumVal%, ValueNu%, ValidNu%
  VCXXXV% = VCXXXV% + 1
  IF SlotNum% = VCXXXV% THEN PathStr$ = AlignVal$: TypeIdx% = VNumVal%
  IF ItemIdx% = VCXXXV% THEN ItemStr$ = AlignVal$: CharIdx% = VNumVal%
  IF RowPosN% = VCXXXV% THEN PromptS$ = AlignVal$: OptCode% = VNumVal%
  IF ColPosN% = VCXXXV% THEN FileSt$ = AlignVal$: MapPos% = VNumVal%
LOOP
CLOSE #2
END SUB

' Append a timestamped error entry to ARROW.ERR.
SUB LogErrorMsg (MsgTex$)
CALL SendColorTx(MsgTex$, 12, 0, 0)
CLOSE #2
OPEN C0C0CXXXXX$ + "arrow.err" FOR APPEND LOCK READ AS #2
PRINT #2, DATE$; " "; TIME$; " "; MsgTex$
CLOSE #2
CALL ShowRegInfo
END SUB

' Compute experience points required for the given character level.
FUNCTION CalcExpNeed% (ModeFl%)
DIM PADFFF2 AS STRING * 4, VoteTxt&, VoteCnt&
SELECT CASE ModeFl%
CASE 1
  AccumIdx$ = STR$(C0574XXXXX.F30) + STR$(C0574XXXXX.F34)
CASE 2
  AccumIdx$ = STR$(C0574XXXXX.F235) + STR$(C0574XXXXX.F217) + STR$(C0574XXXXX.F284) + STR$(C0574XXXXX.F333) + STR$(C0574XXXXX.F382)
CASE 3
  AccumIdx$ = STR$(C0574XXXXX.F38) + STR$(C0574XXXXX.F42) + STR$(C0574XXXXX.F46) + STR$(C0574XXXXX.F50)
CASE 4
  AccumIdx$ = LEFT$(C0574XXXXX.F432, 140)
CASE ELSE
  AccumIdx$ = "*"
END SELECT
VoteTxt& = 1001
FOR VoteAmt% = 1 TO LEN(AccumIdx$)
  VPosIdx% = ASC(MID$(AccumIdx$, VoteAmt%, 1) + CHR$(0))
  FOR VRowNum% = 0 TO 7
    VColIdx% = 2 ^ VRowNum%
    VIdxIdx% = (VPosIdx% AND VColIdx%) \ VColIdx%
    VoteCnt& = (2 AND VoteTxt&) \ 2 XOR (16384 AND VoteTxt&) \ 16384 XOR VIdxIdx%
    VoteTxt& = (VoteTxt& * 2 OR VoteCnt&) AND 32767
  NEXT
NEXT
CalcExpNeed% = VoteTxt&
END FUNCTION

' Locate a character slot index in PLAYERS.ABR by name.
FUNCTION FindCharIdx%
DIM Arra%(99)
OPEN C0C0CXXXXX$ + "players.abr" FOR RANDOM LOCK WRITE AS #2 LEN = 1000
FOR VLen% = 1 TO C1026XXX%
  IF LEFT$(C0BD2XXXXX(VLen%), 1) <> "#" THEN
    GET #2, VLen%, C0574XXXXX
    IF C0574XXXXX.F162 > 0 AND C0574XXXXX.F162 <= 99 THEN
      Arra%(C0574XXXXX.F162) = Arra%(C0574XXXXX.F162) + 1
    END IF
  END IF
NEXT
CLOSE #2
VMax% = -1
VMin% = 0
FOR VLen% = 1 TO C1026XXX%
  IF Arra%(VLen%) > VMax% THEN
    VMax% = Arra%(VLen%)
    VMin% = VLen%
  END IF
NEXT
FindCharIdx% = VMin%
END FUNCTION

' Send text with ~color codes to both local console and remote COM port.
SUB SendColorTx (Text$, Dela!, Row%, Col%)
CVEX$ = Text$
IF Row% = 80 THEN
  VRec% = 1
  Row% = 0
END IF
IF LEN(Text$) > 0 THEN
  IF LEFT$(Text$, 1) = "^" THEN
    VRec% = 1
    Text$ = RIGHT$(Text$, LEN(Text$) - 1)
  END IF
END IF
IF RIGHT$(Text$, 1) = ";" AND Text$ <> ";" THEN
  Text$ = LEFT$(Text$, LEN(Text$) - 1)
  VRec% = 1
ELSE
  Answ$ = CHR$(13)
  Boun$ = CHR$(10)
END IF
VNum% = INT((Dela! - INT(Dela!)) * 10 + .19999999!)
IF VNum% > 0 THEN
  VRec% = 1
  IF VNum% = 9 THEN VNum% = 0
END IF
IF Row% = 0 THEN
  Row% = CSRLIN
  Col% = POS(0)
END IF
IF LEN(Text$) + Col% > 80 THEN Text$ = LEFT$(Text$, 80 - Col%)
IF Text$ <> "" THEN
  IF (Dela! <> C1120XXX! OR VNum% <> C0E16XXX%) AND Dela! > 0 THEN
    C1120XXX! = Dela!
    COLOR INT(Dela!), VNum%
    Drif$ = CHR$(27) + "["
    SELECT CASE Dela!
    CASE 0 TO 7
      Chun$ = "0"
    CASE 8 TO 16
      Chun$ = "0;1"
    CASE 17 TO 23
      Chun$ = "0;5"
    CASE 24 TO 32
      Chun$ = "1;5"
    END SELECT
    Drif$ = Drif$ + Chun$ + ";"
    Var% = INT(Dela!) MOD 8
    GOSUB L2DE5
    Drif$ = Drif$ + LTRIM$(STR$(Var%))
    IF VNum% <> 0 OR C0E16XXX% <> VNum% THEN
      Var% = VNum%
      GOSUB L2DE5
      Drif$ = Drif$ + ";" + LTRIM$(STR$(Var% + 10))
    END IF
    C0E16XXX% = VNum%
    C0C10XXXXX$ = Drif$ + "m"
    CALL Transmit(C0C10XXXXX$)
  END IF
  FOR Vec% = 1 TO LEN(Text$)
    Ver% = 0
    Addr$ = MID$(Text$, Vec%, 1)
    VPo% = Col% + Vec% - 1
    IF ASC(Addr$) <> C10C6XXX%(VPo%, Row%) OR VRec% THEN
      C10C6XXX%(VPo%, Row%) = ASC(Addr$)
      IF CSRLIN <> Row% OR POS(0) <> VPo% THEN
        C0C10XXXXX$ = CHR$(27) + "[" + LTRIM$(STR$(Row%)) + ";" + LTRIM$(STR$(VPo%)) + "H"
        LOCATE Row%, VPo%
        CALL Transmit(C0C10XXXXX$)
      END IF
      Ver% = 1
    END IF
    IF Ver% THEN
      C0C10XXXXX$ = Addr$
      CALL Transmit(C0C10XXXXX$)
      PRINT Addr$;
      VRo% = 1
    END IF
  NEXT
END IF
IF CVEX$ = "" OR VRo% THEN
  IF CHR$(13) = Answ$ THEN PRINT
  C0C10XXXXX$ = Boun$ + Answ$
  CALL Transmit(C0C10XXXXX$)
END IF
Text$ = CVEX$
EXIT SUB
L2DE5:
SELECT CASE Var%
CASE 0
  Var% = 30
CASE 1
  Var% = 34
CASE 2
  Var% = 32
CASE 3
  Var% = 36
CASE 4
  Var% = 31
CASE 5
  Var% = 35
CASE 6
  Var% = 33
CASE 7
  Var% = 37
END SELECT
RETURN
END SUB

' Wait for a single keypress from local or remote terminal, checking carrier.
SUB WaitKeyChar
CALL DrawBarS
C0978XXXXX$ = ""
DO WHILE C0978XXXXX$ = ""
  C0978XXXXX$ = INKEY$
  IF LEN(C0978XXXXX$) > 0 AND ASC(C0978XXXXX$ + CHR$(0)) = 0 THEN
    IF ASC(RIGHT$(C0978XXXXX$, 1)) = 46 THEN
      CALL ChatMode
      C1024XXX% = 1
      C0978XXXXX$ = CHR$(13)
    END IF
  END IF
  IF C0978XXXXX$ = "" THEN
    IF DataWaiting THEN C0978XXXXX$ = CHR$(ReadChar)
  END IF
  IF C0978XXXXX$ <> "" THEN
    CALL ShowCharRow
  ELSE
    CALL DVPause
  END IF
  IF CarrierLost > 0 THEN CLS: PRINT "Lost carrier...": C0BCAXXXXX$ = C0BCEXXXXX$: CALL GetNodes(""): IF C112CXXXX& > 0 THEN CALL CloseComm: END ELSE END
LOOP
C0978XXXXX$ = UCASE$(C0978XXXXX$)
END SUB

' Display the menu prompt (->) and read a single uppercase command key.
SUB ReadKeyMenu
CALL SendColorTx(" ->;", 0, 0, 0)
C0978XXXXX$ = ""
CALL DrawBarS
DO WHILE C0978XXXXX$ = ""
  C0978XXXXX$ = INKEY$
  IF LEN(C0978XXXXX$) > 0 AND ASC(C0978XXXXX$ + CHR$(0)) = 0 THEN
    IF ASC(RIGHT$(C0978XXXXX$, 1)) = 46 THEN
      CALL ChatMode
      C1024XXX% = 1
      C0978XXXXX$ = CHR$(13)
    END IF
  END IF
  IF C0978XXXXX$ = "" THEN
    IF DataWaiting THEN C0978XXXXX$ = CHR$(ReadChar)
  END IF
  IF C0978XXXXX$ <> "" THEN
    CALL ShowCharRow
  ELSE
    CALL DVPause
  END IF
  IF CarrierLost > 0 THEN CLS: PRINT "Lost carrier...": C0BCAXXXXX$ = C0BCEXXXXX$: CALL GetNodes(""): IF C112CXXXX& > 0 THEN CALL CloseComm: END ELSE END
LOOP
C0978XXXXX$ = UCASE$(C0978XXXXX$)
IF CHR$(13) <> C0978XXXXX$ THEN CALL SendColorTx(C0978XXXXX$, 15, 0, 0)
END SUB

' Read a line of text input (=>) with backspace and length limit.
SUB ReadLineStr (Slo%, Nam$)
Acc$ = ""
IF Slo% < 75 THEN
  CALL SendColorTx(" =>;", 0, 0, 0)
ELSE
  IF Nam$ <> "" THEN
    CALL SendColorTx(Nam$ + ";", 15, 0, 0)
    Acc$ = Nam$
    Nam$ = ""
  END IF
END IF
C0978XXXXX$ = ""
DO WHILE CHR$(13) <> C0978XXXXX$
  DO WHILE C0978XXXXX$ = ""
    C0978XXXXX$ = INKEY$
    IF C0978XXXXX$ = "" THEN
      IF DataWaiting THEN C0978XXXXX$ = CHR$(ReadChar)
    END IF
    IF C0978XXXXX$ <> "" THEN
      IF Slo% < 75 THEN
        CALL ShowCharRow
      END IF
    ELSE
      CALL DVPause
    END IF
  LOOP
  IF CHR$(8) = C0978XXXXX$ THEN
    IF LEN(Acc$) > 0 THEN
      Acc$ = LEFT$(Acc$, LEN(Acc$) - 1)
      IF POS(0) > 1 THEN
        CALL SendColorTx(" ;", 0, CSRLIN, POS(0) - 1)
        C0C10XXXXX$ = CHR$(27) + "[" + LTRIM$(STR$(CSRLIN)) + ";" + LTRIM$(STR$(POS(0) - 1)) + "H"
        LOCATE CSRLIN, POS(0) - 1
        CALL Transmit(C0C10XXXXX$)
      END IF
    END IF
  END IF
  IF CHR$(13) <> C0978XXXXX$ AND CHR$(8) <> C0978XXXXX$ AND LEN(Acc$) < Slo% THEN
    Acc$ = Acc$ + C0978XXXXX$
    CALL SendColorTx(C0978XXXXX$ + ";", 15, 0, 0)
  END IF
  IF CHR$(13) <> C0978XXXXX$ THEN
    C0978XXXXX$ = ""
    IF LEN(Acc$) = 75 THEN
      ValuePos% = 75
      DO WHILE ValueTxt% = 0 AND ValuePos% > 0
        IF MID$(Acc$, ValuePos%, 1) = " " THEN
          ValueTxt% = 1
        ELSE
          ValuePos% = ValuePos% - 1
        END IF
      LOOP
      IF ValueTxt% = 1 THEN
        CALL ClearEol(75 - ValuePos%)
        Nam$ = RIGHT$(Acc$, 75 - ValuePos%)
        Acc$ = LEFT$(Acc$, ValuePos%)
      END IF
      C0978XXXXX$ = CHR$(13)
    END IF
  END IF
  IF CarrierLost > 0 THEN CLS: PRINT "Lost carrier...": C0BCAXXXXX$ = C0BCEXXXXX$: CALL GetNodes(""): IF C112CXXXX& > 0 THEN CALL CloseComm: END ELSE END
LOOP
C0978XXXXX$ = Acc$
CALL SendColorTx("", 0, 0, 0)
END SUB

' Flush buffers, close serial port/files, and exit cleanly to the BBS.
SUB CloseDoorEx
DIM VCXXXXX AS STRING * 1
C0E24XXX%(1) = C01D0XXXXX.F217
C0E24XXX%(2) = C01D0XXXXX.F266
C0E24XXX%(3) = C01D0XXXXX.F315
C0E24XXX%(4) = C01D0XXXXX.F364
C0E80XXX%(1) = C01D0XXXXX.F239
C0E80XXX%(2) = C01D0XXXXX.F288
C0E80XXX%(3) = C01D0XXXXX.F337
C0E80XXX%(4) = C01D0XXXXX.F386
C0EAEXXX$(1) = C01D0XXXXX.F200
C0EAEXXX$(2) = C01D0XXXXX.F249
C0EAEXXX$(3) = C01D0XXXXX.F298
C0EAEXXX$(4) = C01D0XXXXX.F347
FOR VEXXXXX% = 1 TO 4
  C0EAEXXX$(VEXXXXX%) = RTRIM$(C0EAEXXX$(VEXXXXX%))
NEXT
C0E52XXX%(1) = C01D0XXXXX.F221
C0E52XXX%(2) = C01D0XXXXX.F270
C0E52XXX%(3) = C01D0XXXXX.F319
C0E52XXX%(4) = C01D0XXXXX.F368
ValueCnt% = 0
IF C0030XXXXX.F250 = PadZeroS$(C0C14XXXXX$) AND C0030XXXXX.F280 = RegHashS$(C0C14XXXXX$) THEN ValueCnt% = 1
FOR VEXXXXX% = 1 TO 4
  IF C0E24XXX%(VEXXXXX%) > 10 AND ValueCnt% = 0 THEN C0E24XXX%(VEXXXXX%) = 10
NEXT
C0F38XXX&(1) = C01D0XXXXX.F235
C0F38XXX&(2) = C01D0XXXXX.F284
C0F38XXX&(3) = C01D0XXXXX.F333
C0F38XXX&(4) = C01D0XXXXX.F382
C0EDCXXX%(1) = C01D0XXXXX.F223
C0EDCXXX%(2) = C01D0XXXXX.F272
C0EDCXXX%(3) = C01D0XXXXX.F321
C0EDCXXX%(4) = C01D0XXXXX.F370
C0F0AXXX%(1) = C01D0XXXXX.F219
C0F0AXXX%(2) = C01D0XXXXX.F268
C0F0AXXX%(3) = C01D0XXXXX.F317
C0F0AXXX%(4) = C01D0XXXXX.F366
C0F66XXX%(1) = C01D0XXXXX.F225
C0F66XXX%(2) = C01D0XXXXX.F274
C0F66XXX%(3) = C01D0XXXXX.F323
C0F66XXX%(4) = C01D0XXXXX.F372
C0F94XXX%(1) = C01D0XXXXX.F227
C0F94XXX%(2) = C01D0XXXXX.F276
C0F94XXX%(3) = C01D0XXXXX.F325
C0F94XXX%(4) = C01D0XXXXX.F374
C0FC2XXX%(1) = C01D0XXXXX.F229
C0FC2XXX%(2) = C01D0XXXXX.F278
C0FC2XXX%(3) = C01D0XXXXX.F327
C0FC2XXX%(4) = C01D0XXXXX.F376
C0FF0XXX%(1) = C01D0XXXXX.F231
C0FF0XXX%(2) = C01D0XXXXX.F280
C0FF0XXX%(3) = C01D0XXXXX.F329
C0FF0XXX%(4) = C01D0XXXXX.F378
FOR VEXXXXX% = 1 TO 4
  IF (C0DE4XXX%(C0F66XXX%(VEXXXXX%)) AND 2 ^ (C0F0AXXX%(VEXXXXX%) - 1)) = 0 THEN
    CALL AdjustInvQt(C01D0XXXXX.F432, C0F66XXX%(VEXXXXX%), 1)
    C0F66XXX%(VEXXXXX%) = 0
  END IF
  IF (C0DE4XXX%(C0F94XXX%(VEXXXXX%)) AND 2 ^ (C0F0AXXX%(VEXXXXX%) - 1)) = 0 THEN
    CALL AdjustInvQt(C01D0XXXXX.F432, C0F94XXX%(VEXXXXX%), 1)
    C0F94XXX%(VEXXXXX%) = 0
  END IF
  IF (C0DE4XXX%(C0FC2XXX%(VEXXXXX%)) AND 2 ^ (C0F0AXXX%(VEXXXXX%) - 1)) = 0 THEN
    CALL AdjustInvQt(C01D0XXXXX.F432, C0FC2XXX%(VEXXXXX%), 1)
    C0FC2XXX%(VEXXXXX%) = 0
  END IF
  IF (C0DE4XXX%(C0FF0XXX%(VEXXXXX%)) AND 2 ^ (C0F0AXXX%(VEXXXXX%) - 1)) = 0 THEN
    CALL AdjustInvQt(C01D0XXXXX.F432, C0FF0XXX%(VEXXXXX%), 1)
    C0FF0XXX%(VEXXXXX%) = 0
  END IF
NEXT
IF C0E24XXX%(1) > 10 AND 1 = MinIntValue%(2) AND VAL(MID$(DATE$, 4, 1)) = VAL(MID$(TIME$, 4, 1)) THEN
  ValueAmt% = 1
  OPEN "ab2.cfg" FOR BINARY SHARED AS #2
  FOR VEXXXXX% = 251 TO 260
    GET #2, VEXXXXX%, VCXXXXX
    IF ASC(VCXXXXX) < 48 OR ASC(VCXXXXX) > 57 THEN ValueAmt% = 0
  NEXT
  FOR VEXXXXX% = 261 TO 263
    GET #2, VEXXXXX%, VCXXXXX
    IF ASC(VCXXXXX) < 97 OR ASC(VCXXXXX) > 122 THEN ValueAmt% = 0
  NEXT
  CLOSE #2
  IF ValueAmt% = 0 THEN
    VMi% = MinIntValue%(1)
    SELECT CASE VMi%
    CASE 1
      C0F38XXX&(1) = MinIntValue%(99)
      C0E24XXX%(1) = MinIntValue%(5)
      CALL DrawAnsiBox
    END SELECT
  END IF
END IF
END SUB

' Unpack the 9-bit map X coordinate from a 3-byte position string.
SUB DecodeGridX (ModeFlg%, NameStr$)
DIM VEXXXXW&
VRe% = (ASC(MID$(NameStr$, 2, 1)) AND 128) / 128
VEXXXXW& = VRe% * 256
ModeFlg% = ASC(LEFT$(NameStr$, 1)) + VEXXXXW&
END SUB

' Unpack the 9-bit map Y coordinate from a 3-byte position string.
SUB DecodeGridY (NodeNum%, MsgText$)
NodeNum% = ASC(RIGHT$(MsgText$, 1)) + (ASC(MID$(MsgText$, 2, 1)) AND 1) * 256
END SUB

' Display Arrow Bridge II registration details or unregistered notice.
SUB ShowRegInfo
CALL SendColorTx("", 0, 0, 0)
IF C0030XXXXX.F250 <> PadZeroS$(C0C14XXXXX$) OR C0030XXXXX.F280 <> RegHashS$(C0C14XXXXX$) THEN
  CALL SendColorTx("This copy of Arrowbridge II is ;", 12, 0, 0)
  CALL SendColorTx("* Unregistered *", 31, 0, 0)
  CALL SendColorTx("", 0, 0, 0)
  IF C0E24XXX%(1) > 5 THEN
    CALL SendColorTx("Note that players cannot exceed Level 10 in unregistered versions.", 7, 0, 0)
    CALL SendColorTx("", 0, 0, 0)
  END IF
  CALL SendColorTx("Please support the shareware concept and register this game for only $20US!", 11, 0, 0)
  CALL DelaySecond(6)
ELSE
  IF C0030XXXXX.F340 = "Y" THEN
    CALL SendColorTx("This copy of Arrowbridge II is registered to ;", 10, 0, 0)
    CALL SendColorTx(C0CD8XXX$, 29, 0, 0)
  END IF
END IF
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("IRONMONGER ;", 14, 0, 0)
CALL SendColorTx("(Graphical MUD) is available on the net...", 7, 0, 0)
CALL SendColorTx("Visit the Gargoyle home page - http://www.acay.com.au/~gargoyle", 5, 0, 0)
CALL PausePrompt
CALL ClearScr
CALL SendBeep("gargoyle.ans")
CALL SendColorTx("Returning to " + C0A2EXXXXX$ + "...", 12, 9, 1)
CALL DelaySecond(1)
C0BCAXXXXX$ = C0BCEXXXXX$
CALL GetNodes("")
IF C112CXXXX& > 0 THEN
  CALL CloseComm
END IF
END
END SUB

' Load a player's army composition record from ARMIES.ABR.
SUB LoadArmyRec (SlotN%, ItemI%, Count&, GoldA&, Value&, Scor&, Node%)
DIM VBufV AS T47
CALL LoadGame
VStrV% = 0
OPEN C0C0CXXXXX$ + "armies.abr" FOR RANDOM LOCK WRITE AS #2
DO WHILE VStrV% < C101EXXX%
  VStrV% = VStrV% + 1
  GET #2, VStrV%, VBufV
  IF SlotN% = VBufV.F0 AND ItemI% = VBufV.F2 AND VBufV.F16 > 0 THEN
    Count& = VBufV.F4
    GoldA& = VBufV.F8
    Value& = VBufV.F12
    Scor& = VBufV.F22
    Node% = VBufV.F16
  END IF
LOOP
CLOSE #2
END SUB

' Load a dungeon level map from DUNGEONS\*.DNG.
SUB LoadDungeon (Slot%, Item%)
DIM PADFFF4%, VNumV AS STRING * 80, Valid&, VarVa&, PADFF90 AS STRING * 12, VarNu AS T115, VecVal AS T47
CONST Z49F2A = 1
CONST Z49F2B = 1
CONST Z49F2C = 1
CONST Z49F2D = 1
CONST Z49F2E = 1
IF C0D76XXX% = 1 THEN
  C0A9AXXXXX$ = C0A96XXXXX$ + ".dng"
  OPEN C0C0CXXXXX$ + "dungeons\" + C0A9AXXXXX$ FOR INPUT SHARED AS #2
  CLOSE #2
  OPEN C0C0CXXXXX$ + "dungeons\" + C0A9AXXXXX$ FOR BINARY SHARED AS #2
  CodeVal$ = INPUT$(1, #2)
  C0D78XXX% = ASC(CodeVal$ + CHR$(0)) AND 15
  VoteVa% = (ASC(CodeVal$ + CHR$(0)) AND 128) / 128
  ByteVal$ = INPUT$(1, #2)
  BaseVal$ = INPUT$(1, #2)
  CastVal$ = INPUT$(4, #2)
  C0E1CXXX% = ASC(ByteVal$) * 256 + ASC(BaseVal$) + 1
  CLOSE #2
  CALL SetMapCh(Slot%, C0E1CXXX%)
  CALL SetMapCh(Item%, C0E1CXXX%)
  C0E1EXXX% = 80
  VIdxVa% = C0E1EXXX% \ 2
  VCntVa% = (Slot% - 1) \ 50
  VLenVa% = (Item% - 1) \ 50
  C0A9AXXXXX$ = C0A96XXXXX$ + ".dng"
  OPEN C0C0CXXXXX$ + "dungeons\" + C0A9AXXXXX$ FOR BINARY SHARED AS #2
  VMaxVa% = VCntVa% * C0E1CXXX% \ 50
  VarVa& = VMaxVa% + VLenVa%
  VarVa& = VarVa& * 6400
  FOR VMinVa% = 1 TO 80
    GET #2, 80 * VMinVa% - 80 + VarVa& + 48, VNumV
    IF VoteVa% = 1 THEN
      GV136XX$ = ""
      FOR VRecVa% = 1 TO 80
        GV136XX$ = GV136XX$ + CHR$(ASC(MID$(VNumV, VRecVa%, 1)) XOR ABS(COS(50 * VCntVa% + VRecVa% - 15)) * 255)
      NEXT
      C0B90XXXXX(VMinVa%) = GV136XX$
    ELSE
      C0B90XXXXX(VMinVa%) = VNumV
    END IF
  NEXT
  CLOSE #2
  C0A9AXXXXX$ = ""
  C1116XXX% = 50 * VCntVa% + 25
  C111CXXX% = 50 * VLenVa% + 25
  FOR VRecVa% = 1 TO C1026XXX%
    IF LEFT$(C0BD2XXXXX(VRecVa%), 1) <> "#" AND VRecVa% <> C108EXXX% THEN
      DeltaVa$ = RIGHT$(C0BD2XXXXX(VRecVa%), 3)
      CALL DecodeGridX(VStrVa%, DeltaVa$)
      CALL DecodeGridY(VNumVa%, DeltaVa$)
      IF VStrVa% = C1114XXX% AND VNumVa% = C111AXXX% THEN
        EV14AXX$ = LEFT$(C0BD2XXXXX(VRecVa%), 17)
        CALL LoadCharRec(EV14AXX$, ValueV%)
        VStrVa% = C0574XXXXX.F66
        VNumVa% = C0574XXXXX.F68
        ValidV% = ABS(VStrVa% - C1116XXX%)
        VMinVa% = ABS(VNumVa% - C111CXXX%)
        IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% THEN
          VarVal% = 0
          FOR VecNum% = 0 TO C0E18XXX%
            CALL SetNodeS(VecNum%, EV158XX$, ArmyV$)
            IF RTRIM$(LEFT$(C0BD2XXXXX(VRecVa%), 17)) = EV158XX$ THEN VarVal% = 1
          NEXT
          IF VarVal% = 0 AND VStrVa% <> 0 THEN
            CALL SplitPosXY3(CHR$(20), VStrVa%, VNumVa%)
          END IF
        END IF
      END IF
    END IF
  NEXT
  OPEN C0C0CXXXXX$ + "playdng/dngitems." + LTRIM$(STR$(C108EXXX%)) FOR BINARY SHARED AS #2
  DO WHILE LOC(2) < LOF(2)
    BoxVa$ = INPUT$(8, #2)
    IF CVI(LEFT$(BoxVa$, 2)) = C1114XXX% AND CVI(MID$(BoxVa$, 3, 2)) = C111AXXX% THEN
      VPosVa% = CVI(MID$(BoxVa$, 5, 2))
      VRowVa% = CVI(RIGHT$(BoxVa$, 2))
      ValidV% = ABS(VPosVa% - C1116XXX%)
      IF C0E1CXXX% - VIdxVa% < ValidV% THEN ValidV% = C0E1CXXX% - ValidV%
      VMinVa% = ABS(VRowVa% - C111CXXX%)
      IF C0E1CXXX% - VIdxVa% < VMinVa% THEN VMinVa% = C0E1CXXX% - VMinVa%
      IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% THEN
        Valid& = ReadTileId%(VPosVa%, VRowVa%) - 36
        IF Valid& = 1 OR Valid& = 3 OR Valid& = 5 OR Valid& = 9 OR Valid& = 19 THEN
          CALL SplitPosXY3(CHR$(0), (VPosVa%), (VRowVa%))
        END IF
      END IF
    END IF
  LOOP
  CLOSE #2
ELSE
  OPEN C0C0CXXXXX$ + "arrowmap.dat" FOR INPUT SHARED AS #2
  CLOSE #2
  OPEN C0C0CXXXXX$ + "arrowmap.dat" FOR BINARY SHARED AS #2
  FV180$ = INPUT$(43, #2)
  C0E1CXXX% = ASC(MID$(FV180$, 2, 1)) * 256 + ASC(MID$(FV180$, 3, 1)) + 1
  CALL SetMapCh(Slot%, C0E1CXXX%)
  CALL SetMapCh(Item%, C0E1CXXX%)
  C0E1EXXX% = 80
  VIdxVa% = C0E1EXXX% \ 2
  VCntVa% = (Slot% - 1) \ 50
  VLenVa% = (Item% - 1) \ 50
  VarVa& = VCntVa% * C0E1CXXX% \ 50 + VLenVa%
  VarVa& = VarVa& * 6400
  FOR VMinVa% = 1 TO 80
    GET #2, 80 * VMinVa% - 80 + VarVa& + 44, VNumV
    C0B90XXXXX(VMinVa%) = VNumV
  NEXT
  CLOSE #2
  OPEN C0C0CXXXXX$ + "signs.abr" FOR INPUT SHARED AS #2
  DO WHILE NOT EOF(2)
    LINE INPUT #2, GV186$
    IF LEN(GV186$) > 7 THEN
      VPosVa% = VAL(LEFT$(GV186$, 3))
      VRowVa% = VAL(MID$(GV186$, 4, 3))
      ValidV% = ABS(VPosVa% - C1116XXX%)
      IF C0E1CXXX% - VIdxVa% < ValidV% THEN ValidV% = C0E1CXXX% - ValidV%
      VMinVa% = ABS(VRowVa% - C111CXXX%)
      IF C0E1CXXX% - VIdxVa% < VMinVa% THEN VMinVa% = C0E1CXXX% - VMinVa%
      IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% THEN
        CALL SplitPosXY3(CHR$(ASC(GetMapCh$(VPosVa%, VRowVa%)) OR 128), (VPosVa%), (VRowVa%))
      END IF
    END IF
  LOOP
  CLOSE #2
  C1116XXX% = 50 * VCntVa% + 25
  C111CXXX% = 50 * VLenVa% + 25
  IF C1020XXX% = 1 THEN
    OPEN C0C0CXXXXX$ + "ibbs\castles.net" FOR RANDOM LOCK WRITE AS #13
    FOR VColVa% = 1 TO 99
      IF C0A00XXXXX$(VColVa%) <> "" AND VAL(C0A32XXXXX$) <> VColVa% THEN
        VarNu.F56 = 1
        VIdxNu% = 1
        DO WHILE VIdxNu% <= 100 AND VarNu.F56 <> 0
          GET #13, 100 * VColVa% + VIdxNu% - 100, VarNu
          IF VarNu.F56 > 0 AND VarNu.F56 <= 99 AND VarNu.F52 < 3 AND VarNu.F56 <> VAL(C0A32XXXXX$) THEN
            VPosVa% = VarNu.F20
            VRowVa% = VarNu.F22
            IF VPosVa% > 0 AND VRowVa% > 0 THEN
              ValidV% = ABS(VPosVa% - C1116XXX%)
              IF C0E1CXXX% - VIdxVa% < ValidV% THEN ValidV% = C0E1CXXX% - ValidV%
              VMinVa% = ABS(VRowVa% - C111CXXX%)
              IF C0E1CXXX% - VIdxVa% < VMinVa% THEN VMinVa% = C0E1CXXX% - VMinVa%
              IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% THEN
                CALL SplitPosXY3(CHR$(60), (VPosVa%), (VRowVa%))
              END IF
            END IF
          END IF
          VIdxNu% = VIdxNu% + 1
        LOOP
      END IF
    NEXT
    CLOSE #13
  END IF
  OPEN C0C0CXXXXX$ + "castles2.abr" FOR RANDOM SHARED AS #2
  FOR VRecVa% = 1 TO 99
    GET #2, VRecVa%, VarNu
    IF (VarNu.F24 > 0 AND VarNu.F24 <= C1026XXX% OR VarNu.F24 = 0 AND VarNu.F56 < 100 AND VarNu.F56 > 0) AND VarNu.F52 < 3 THEN
      VPosVa% = VarNu.F20
      VRowVa% = VarNu.F22
      ValidV% = ABS(VPosVa% - C1116XXX%)
      IF C0E1CXXX% - VIdxVa% < ValidV% THEN ValidV% = C0E1CXXX% - ValidV%
      VMinVa% = ABS(VRowVa% - C111CXXX%)
      IF C0E1CXXX% - VIdxVa% < VMinVa% THEN VMinVa% = C0E1CXXX% - VMinVa%
      IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% THEN
        CALL SplitPosXY3(CHR$(60), (VPosVa%), (VRowVa%))
      END IF
    END IF
  NEXT
  CLOSE #2
  OPEN C0C0CXXXXX$ + "armies.abr" FOR RANDOM SHARED AS #2
  FOR VRecVa% = 1 TO C101EXXX%
    GET #2, VRecVa%, VecVal
    VPosVa% = VecVal.F0
    VRowVa% = VecVal.F2
    ValidV% = ABS(VPosVa% - C1116XXX%)
    IF C0E1CXXX% - VIdxVa% < ValidV% THEN ValidV% = C0E1CXXX% - ValidV%
    VMinVa% = ABS(VRowVa% - C111CXXX%)
    IF C0E1CXXX% - VIdxVa% < VMinVa% THEN VMinVa% = C0E1CXXX% - VMinVa%
    IF VecVal.F16 < 0 OR VecVal.F16 > 100 THEN VecVal.F16 = 0
    IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% AND VecVal.F16 > 0 AND LEFT$(C0BD2XXXXX(VecVal.F16), 1) <> "#" THEN
      BoxVa$ = CHR$(58)
      IF VecVal.F16 = 100 THEN BoxVa$ = CHR$(62)
      CALL SplitPosXY3(BoxVa$, (VPosVa%), (VRowVa%))
    END IF
  NEXT
  CLOSE #2
  FOR VRecVa% = 1 TO C1026XXX%
    IF LEFT$(C0BD2XXXXX(VRecVa%), 1) <> "#" AND VRecVa% <> C108EXXX% THEN
      DeltaVa$ = RIGHT$(C0BD2XXXXX(VRecVa%), 3)
      CALL DecodeGridX(VStrVa%, DeltaVa$)
      CALL DecodeGridY(VNumVa%, DeltaVa$)
      ValidV% = ABS(VStrVa% - C1116XXX%)
      IF C0E1CXXX% - VIdxVa% < ValidV% THEN ValidV% = C0E1CXXX% - ValidV%
      VMinVa% = ABS(VNumVa% - C111CXXX%)
      IF C0E1CXXX% - VIdxVa% < VMinVa% THEN VMinVa% = C0E1CXXX% - VMinVa%
      IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% THEN
        Valid& = ASC(MID$(C0BD2XXXXX(VRecVa%), 19, 1))
        BoxVa$ = GetMapCh$(VStrVa%, VNumVa%)
        IF CHR$(11) <> BoxVa$ AND CHR$(12) <> BoxVa$ AND CHR$(13) <> BoxVa$ AND CHR$(15) <> BoxVa$ AND CHR$(16) <> BoxVa$ AND CHR$(17) <> BoxVa$ AND CHR$(60) <> BoxVa$ THEN
          IF CHR$(4) = BoxVa$ OR CHR$(6) = BoxVa$ OR CHR$(7) = BoxVa$ THEN
            CALL SplitPosXY3(CHR$(57), VStrVa%, VNumVa%)
          ELSE
            CALL SplitPosXY3(CHR$(56), VStrVa%, VNumVa%)
          END IF
        END IF
      END IF
    END IF
  NEXT
  IF C0DE2XXX% = 0 AND C0D76XXX% = 0 AND C01D0XXXXX.F62 > 0 THEN
    HV1D4$ = CHR$(57)
    ValidV% = ABS(C01D0XXXXX.F62 - C1116XXX%)
    IF C0E1CXXX% - VIdxVa% < ValidV% THEN ValidV% = C0E1CXXX% - ValidV%
    VMinVa% = ABS(C01D0XXXXX.F64 - C111CXXX%)
    IF C0E1CXXX% - VIdxVa% < VMinVa% THEN VMinVa% = C0E1CXXX% - VMinVa%
    IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% THEN
      CALL SplitPosXY3(HV1D4$, (C01D0XXXXX.F62), (C01D0XXXXX.F64))
    END IF
  END IF
  GOSUB L5F5E
END IF
EXIT SUB
L5F5E:
FOR VRecVa% = 1 TO 7
  IF C102AXXX%(VRecVa%) = 0 AND C1058XXX%(VRecVa%, 0) > 0 AND C1058XXX%(VRecVa%, 1) > 0 AND C1058XXX%(VRecVa%, 0) <= C0E1CXXX% AND C1058XXX%(VRecVa%, 1) <= C0E1CXXX% THEN
    ValidV% = ABS(C1058XXX%(VRecVa%, 0) - C1116XXX%)
    IF C0E1CXXX% - VIdxVa% < ValidV% THEN ValidV% = C0E1CXXX% - ValidV%
    VMinVa% = ABS(C1058XXX%(VRecVa%, 1) - C111CXXX%)
    IF C0E1CXXX% - VIdxVa% < VMinVa% THEN VMinVa% = C0E1CXXX% - VMinVa%
    IF ValidV% < VIdxVa% AND VMinVa% < VIdxVa% THEN
      CALL SplitPosXY3(CHR$(59), (C1058XXX%(VRecVa%, 0)), (C1058XXX%(VRecVa%, 1)))
    END IF
  END IF
NEXT
RETURN
END SUB

' Check remaining session time and warn or disconnect on timeout.
FUNCTION CheckTimeUp% (RowP%, ColP%)
SELECT CASE ColP%
CASE 1, 2, 4, 6
  VEXX% = 0
CASE 3, 5
  IF RowP% > 0 AND RowP% <= 20 THEN
    VEXX% = RowP% ^ 2.1 + 13
  ELSE
    VEXX% = 0
  END IF
END SELECT
CheckTimeUp% = VEXX%
END FUNCTION

' Clear pending characters from both local keyboard and COM input buffers.
SUB FlushInputB
CALL ClearInputBuffer
DO
  AVEXX$ = INKEY$
LOOP WHILE AVEXX$ <> ""
END SUB

' Draw an ANSI bordered box or menu frame on the screen.
SUB DrawAnsiBox
DIM VCntNu AS T932
C01D0XXXXX.F74 = C110CXXX%
IF C0DE2XXX% = 1 THEN
  C01D0XXXXX.F62 = C1112XXX%
  C01D0XXXXX.F64 = C1118XXX%
END IF
C01D0XXXXX.F200 = C0EAEXXX$(1)
C01D0XXXXX.F249 = C0EAEXXX$(2)
C01D0XXXXX.F298 = C0EAEXXX$(3)
C01D0XXXXX.F347 = C0EAEXXX$(4)
C01D0XXXXX.F219 = C0F0AXXX%(1)
C01D0XXXXX.F268 = C0F0AXXX%(2)
C01D0XXXXX.F317 = C0F0AXXX%(3)
C01D0XXXXX.F366 = C0F0AXXX%(4)
C01D0XXXXX.F239 = C0E80XXX%(1)
C01D0XXXXX.F288 = C0E80XXX%(2)
C01D0XXXXX.F337 = C0E80XXX%(3)
C01D0XXXXX.F386 = C0E80XXX%(4)
C01D0XXXXX.F221 = C0E52XXX%(1)
C01D0XXXXX.F270 = C0E52XXX%(2)
C01D0XXXXX.F319 = C0E52XXX%(3)
C01D0XXXXX.F368 = C0E52XXX%(4)
C01D0XXXXX.F223 = C0EDCXXX%(1)
C01D0XXXXX.F272 = C0EDCXXX%(2)
C01D0XXXXX.F321 = C0EDCXXX%(3)
C01D0XXXXX.F370 = C0EDCXXX%(4)
C01D0XXXXX.F217 = C0E24XXX%(1)
C01D0XXXXX.F266 = C0E24XXX%(2)
C01D0XXXXX.F315 = C0E24XXX%(3)
C01D0XXXXX.F364 = C0E24XXX%(4)
C01D0XXXXX.F235 = C0F38XXX&(1)
C01D0XXXXX.F284 = C0F38XXX&(2)
C01D0XXXXX.F333 = C0F38XXX&(3)
C01D0XXXXX.F382 = C0F38XXX&(4)
C01D0XXXXX.F225 = C0F66XXX%(1)
C01D0XXXXX.F274 = C0F66XXX%(2)
C01D0XXXXX.F323 = C0F66XXX%(3)
C01D0XXXXX.F372 = C0F66XXX%(4)
C01D0XXXXX.F227 = C0F94XXX%(1)
C01D0XXXXX.F276 = C0F94XXX%(2)
C01D0XXXXX.F325 = C0F94XXX%(3)
C01D0XXXXX.F374 = C0F94XXX%(4)
C01D0XXXXX.F229 = C0FC2XXX%(1)
C01D0XXXXX.F278 = C0FC2XXX%(2)
C01D0XXXXX.F327 = C0FC2XXX%(3)
C01D0XXXXX.F376 = C0FC2XXX%(4)
C01D0XXXXX.F231 = C0FF0XXX%(1)
C01D0XXXXX.F280 = C0FF0XXX%(2)
C01D0XXXXX.F329 = C0FF0XXX%(3)
C01D0XXXXX.F378 = C0FF0XXX%(4)
FOR VLenNu% = 1 TO 4
  IF 1 > C0E52XXX%(VLenNu%) THEN C0EDCXXX%(VLenNu%) = 0
NEXT
CALL DrawBarS
C01D0XXXXX.F72 = C1102XXX!
IF C01D0XXXXX.F72 < 0 THEN C01D0XXXXX.F72 = 0
VMaxNu% = C1112XXX%
VMinNu% = C1118XXX%
IF C0D76XXX% = 1 THEN
  C1112XXX% = C1114XXX%
  C1118XXX% = C111AXXX%
END IF
C0C04XXXXX$ = C0C08XXXXX$
ArgVa$ = C0BC6XXXXX$
VCntNu = C0574XXXXX
C0574XXXXX = C01D0XXXXX
C0574XXXXX.F192 = CalcExpNeed%(1)
C0574XXXXX.F194 = CalcExpNeed%(2)
C0574XXXXX.F196 = CalcExpNeed%(3)
C0574XXXXX.F198 = CalcExpNeed%(4)
CALL SaveCharRec(C0BCAXXXXX$, C1112XXX%, C1118XXX%, 1)
C1112XXX% = VMaxNu%
C1118XXX% = VMinNu%
C0BC6XXXXX$ = ArgVa$
C0574XXXXX = VCntNu
END SUB

' Extract X and Y coordinates from a 3-byte packed coordinate string.
SUB SplitPosXY3 (TextS$, Mode%, Char%)
DIM PADFFF2 AS STRING * 4
IF Mode% <= C0E1CXXX% AND Mode% > 0 AND Char% <= C0E1CXXX% AND Char% > 0 THEN
  AmtVal$ = TextS$
  VStrN% = Mode% - C1116XXX% + C0E1EXXX% / 2
  IF VStrN% > C0E1EXXX% THEN VStrN% = VStrN% - C0E1CXXX%
  IF VStrN% < 0 THEN VStrN% = VStrN% + C0E1CXXX%
  VNumN% = Char% - C111CXXX% + C0E1EXXX% / 2
  IF VNumN% > C0E1EXXX% THEN VNumN% = VNumN% - C0E1CXXX%
  IF VNumN% < 0 THEN VNumN% = VNumN% + C0E1CXXX%
  VarId% = VNumN%
  VarSt% = VStrN%
  VarRe% = 80
  C0B90XXXXX(VarId%) = LEFT$(C0B90XXXXX(VarId%), VarSt% - 1) + AmtVal$ + RIGHT$(C0B90XXXXX(VarId%), VarRe% - VarSt%)
END IF
END SUB

' Prompt the player to enter a single-line message.
SUB PromptMsgLn (Name$, Flag%)
CALL ShowHdrS("Enter Message")
CALL SendColorTx("[------------------------------------------------------------------------]", 10, 0, 0)
CALL SendColorTx(">;", 7, 0, 0)
CALL ReadLineStr(76, "")
ArmyVa$ = RTRIM$(C0978XXXXX$)
IF ArmyVa$ <> "" THEN
  IF Flag% = 0 THEN
    CALL AreaNote(ArmyVa$, CalcStatCrc%(Name$), 15, RTRIM$(C0BCAXXXXX$), 1)
  ELSE
    CALL PostNotice(ArmyVa$, Name$, 15, RTRIM$(C0BCAXXXXX$), Flag%)
  END IF
END IF
END SUB
CONST Z6B97A = 1

' Display a highlighted pause prompt and wait for a keypress.
SUB PausePrompt
CALL FlushInputB
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("[Enter];", 15.5, 0, 0)
C0978XXXXX$ = ""
DO WHILE CHR$(13) <> C0978XXXXX$
  CALL WaitKeyChar
LOOP
CALL SendColorTx("       ;", 15, CSRLIN, 1)
END SUB
CONST Z6C9FA = 1

' Display the party's current gold total.
SUB ShowGoldAmt
CALL SendColorTx("Thou have" + STR$(C01D0XXXXX.F30) + " gold pieces.", 14, 0, 0)
CALL SendColorTx("", 0, 0, 0)
END SUB

' Prompt for a Yes/No choice and return the selection code.
FUNCTION PickYesNoCh%
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Select a character:", 11.1, 0, 0)
CALL SendColorTx("", 0, 0, 0)
FOR VerVal% = 1 TO 4
  IF ASC(C0EAEXXX$(VerVal%) + CHR$(0)) > 0 THEN
    CALL SendColorTx(LTRIM$(STR$(VerVal%)) + ";", 15, 0, 0)
    CALL SendColorTx("  " + C0EAEXXX$(VerVal%) + SPACE$(20 - LEN(C0EAEXXX$(VerVal%))) + ";", 14, 0, 0)
    CALL SendColorTx(C01A2XXXXX$(C0F0AXXX%(VerVal%)) + ";", 13, 0, 0)
    CALL SendColorTx("  " + STR$(C0E52XXX%(VerVal%)) + "hp", 10, 0, 0)
  END IF
NEXT
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("Which;", 10, 0, 0)
CALL ReadKeyMenu
VoteNu% = VAL(C0978XXXXX$)
IF VoteNu% < 1 OR VoteNu% > 4 THEN
  VoteNu% = 0
ELSE
  IF LEFT$(C0EAEXXX$(VoteNu%), 1) = CHR$(0) THEN VoteNu% = 0
END IF
PickYesNoCh% = VoteNu%
END FUNCTION

' Load the active player index from PLAYERS.ABR.
SUB LoadPlayers
IF C1026XXX% > 0 THEN
  OPEN C0C0CXXXXX$ + "players.abr" FOR RANDOM LOCK WRITE AS #2 LEN = 1000
  FOR VEXXX% = 1 TO C1026XXX%
    GET #2, VEXXX%, C0574XXXXX
    C0BD2XXXXX(VEXXX%) = C0574XXXXX.F200 + PackGridPos$(C0574XXXXX.F58, C0574XXXXX.F60)
  NEXT
  CLOSE #2
END IF
C0BD2XXXXX(100) = "Zombre Bryan"
END SUB

' Compute the 15-bit integrity checksum over a player stat block.
FUNCTION CalcStatCrc% (NameS$)
AVEXXX$ = UCASE$(NameS$)
IF LEN(AVEXXX$) < 17 THEN AVEXXX$ = AVEXXX$ + SPACE$(17 - LEN(AVEXXX$))
VPosNu% = 0
VRowNu% = 0
DO WHILE VRowNu% < 100 AND VPosNu% = 0 AND VRowNu% < C1026XXX%
  VRowNu% = VRowNu% + 1
  IF UCASE$(RTRIM$(LEFT$(C0BD2XXXXX(VRowNu%), 17))) = RTRIM$(AVEXXX$) THEN VPosNu% = VRowNu%
LOOP
CalcStatCrc% = VPosNu%
END FUNCTION
CONST Z72F2AXXX = 1

' Decode a big-endian byte string into a 32-bit LONG integer.
FUNCTION DecodeLongS& (RowPo%)
SELECT CASE RowPo%
CASE IS > 16
  DecodeLongS& = CLNG(RowPo% - 16) * 200000 + 200000
CASE IS <= 2
  DecodeLongS& = 10
CASE ELSE
  DecodeLongS& = INT((1.79005 ^ RowPo% * 18 - 35) / 10) * 10
END SELECT
END FUNCTION
CONST Z7397AXXX = 1

' Load a character record from PLAYERS.ABR into the active record.
SUB LoadCharRec (MsgTe$, ColPo%)
AVEXXW$ = MsgTe$
IF LEN(AVEXXW$) < 17 THEN AVEXXW$ = AVEXXW$ + SPACE$(17 - LEN(AVEXXW$))
200 VColNu% = CalcStatCrc%(AVEXXW$)
IF VColNu% = 0 THEN
  ActiveV$ = "Player not found - " + AVEXXW$
  CALL LogErrorMsg(ActiveV$)
END IF
210 OPEN C0C0CXXXXX$ + "players.abr" FOR RANDOM LOCK WRITE AS #2 LEN = 1000
GET #2, VColNu%, C0574XXXXX
CLOSE #2
C0C00XXXXX$ = C0574XXXXX.F76
ColPo% = VColNu%
END SUB

' Save the active character record back to PLAYERS.ABR.
SUB SaveCharRec (DataSt$, TypeId%, ModeF%, TypeI%)
DIM PADFFDE AS STRING * 24
CONST Z74ABAXX = 1
AmountV$ = DataSt$
VLenId% = LEN(AmountV$)
IF VLenId% < 17 THEN AmountV$ = AmountV$ + SPACE$(17 - VLenId%)
VMaxId% = CalcStatCrc%(AmountV$)
IF VMaxId% = 0 THEN
  CALL SendColorTx("Saving - player not found : " + AmountV$, 0, 0, 0)
  CALL DelaySecond(5)
  CALL ShowRegInfo
ELSE
  AreaVal$ = C0C00XXXXX$
  IF TypeI% = 1 THEN AreaVal$ = C0A92XXXXX$
  C0574XXXXX.F76 = AreaVal$
  C0574XXXXX.F58 = TypeId%
  C0574XXXXX.F60 = ModeF%
END IF
OPEN C0C0CXXXXX$ + "players.abr" FOR RANDOM LOCK READ WRITE AS #2 LEN = 1000
PUT #2, VMaxId%, C0574XXXXX
CLOSE #2
END SUB

' Pack 9-bit X and Y map coordinates into a 3-byte string.
FUNCTION PackGridPos$ (NodeN%, CharI%)
VCXXX% = NodeN%
VEXXW% = CharI%
IF VCXXX% > 255 THEN VRecNu% = 128: VCXXX% = VCXXX% - 256
IF VEXXW% > 255 THEN VRecNu% = VRecNu% + 1: VEXXW% = VEXXW% - 256
IF VCXXX% < 1 OR VCXXX% > 255 THEN VCXXX% = 0
IF VEXXW% < 1 OR VEXXW% > 255 THEN VEXXW% = 0
PackGridPos$ = CHR$(VCXXX%) + CHR$(VRecNu%) + CHR$(VEXXW%)
END FUNCTION

' Initialize the QBSER serial driver for the configured COM port.
SUB InitComPort (DataS$, Delay!)
CALL SendColorTx(DataS$ + ";", Delay!, 23, 3)
IF LEFT$(DataS$, 4) <> "Comm" THEN CALL FlushInputB
CALL ReadKeyMenu
CALL SendColorTx(SPACE$(36), 1, 23, 3)
END SUB

' Return the smaller of two integer values.
FUNCTION MinIntValue% (Scale!) STATIC
G13ECXXX% = (G13ECXXX% + 1) MOD 256
RANDOMIZE TIMER + G13ECXXX%
MinIntValue% = INT(RND(1) * Scale! + 1)
END FUNCTION

' Save a player's army composition record to ARMIES.ABR.
SUB SaveArmyRec (NodeNu%, CharId%, CountL&, GoldAm&, ValueL&, Score&, FlagV%)
DIM VBufVa AS T47
CALL LoadGame
VStrNu% = 0
VNumNu% = 0
OPEN C0C0CXXXXX$ + "armies.abr" FOR RANDOM LOCK READ WRITE AS #2
FOR ValueN% = 1 TO C101EXXX%
  GET #2, ValueN%, VBufVa
  IF NodeNu% = VBufVa.F0 AND CharId% = VBufVa.F2 AND FlagV% = VBufVa.F16 THEN VStrNu% = ValueN%
  IF VBufVa.F16 = 0 AND VNumNu% = 0 THEN VNumNu% = ValueN%
NEXT
IF VStrNu% = 0 THEN
  IF VNumNu% = 0 THEN
    C101EXXX% = C101EXXX% + 1
    VStrNu% = C101EXXX%
  ELSE
    VStrNu% = VNumNu%
  END IF
  CALL SaveGame
END IF
VBufVa.F0 = NodeNu%
VBufVa.F2 = CharId%
VBufVa.F16 = FlagV%
VBufVa.F4 = CountL&
VBufVa.F8 = GoldAm&
VBufVa.F12 = ValueL&
VBufVa.F22 = Score&
IF CountL& + GoldAm& + ValueL& < 1 THEN
  VBufVa.F16 = 0
END IF
PUT #2, VStrNu%, VBufVa
CLOSE #2
IF VStrNu% = C101EXXX% AND VBufVa.F16 = 0 THEN
  C101EXXX% = C101EXXX% - 1
  CALL SaveGame
END IF
END SUB

' Draw the side HUD panel beside the wilderness/dungeon map.
SUB DrawMapHud1
VCXXW% = 41
CALL SendColorTx("┌(1)─────────────────────────────────┐", 7, 1, VCXXW%)
CALL SendColorTx("│ Name:                              │", 7, 2, VCXXW%)
CALL SendColorTx("│ HP:        MP:        ST:          │;", 7, 3, VCXXW%)
CALL SendColorTx("├(2)─────────────────────────────────┤", 7, 4, VCXXW%)
CALL SendColorTx("│ Name:                              │", 7, 5, VCXXW%)
CALL SendColorTx("│ HP:        MP:        ST:          │", 7, 6, VCXXW%)
CALL SendColorTx("├(3)─────────────────────────────────┤", 7, 7, VCXXW%)
CALL SendColorTx("│ Name:                              │", 7, 8, VCXXW%)
CALL SendColorTx("│ HP:        MP:        ST:          │", 7, 9, VCXXW%)
CALL SendColorTx("├(4)─────────────────────────────────┤", 7, 10, VCXXW%)
CALL SendColorTx("│ Name:                              │", 7, 11, VCXXW%)
CALL SendColorTx("│ HP:        MP:        ST:          │", 7, 12, VCXXW%)
CALL SendColorTx("├────────────────────────────────────┤", 7, 13, VCXXW%)
CALL SendColorTx("│                                      ││ Torches  :       Gems        :     │", 7, 14, 1)
CALL SendColorTx("│                                      ││ Potions  :       Keys        :     │", 7, 15, 1)
CALL SendColorTx("│                                      ││                                    │", 7, 16, 1)
CALL SendColorTx("│                                      ││ Gold     :          Auto Gold:     │", 7, 17, 1)
CALL SendColorTx("│                                      │├────────────────────────────────────┤", 7, 18, 1)
CALL SendColorTx("│                                      ││ Turns    :                         │", 7, 19, 1)
CALL SendColorTx("│                                      ││ Courage  :       Encumbrance :     │", 7, 20, 1)
CALL SendColorTx("│                                      │└────────────────────────────────────┘", 7, 21, 1)
CALL SendColorTx("├──────────────────────────────────────┤┌────────────────────────────────────┐", 7, 22, 1)
CALL SendColorTx("└──────────────────────────────────────┘└────────────────────────────────────┘;", 7, 24, 1)
AccumStr$ = "ARROWBRIDGE"
FOR VoteTmp% = 1 TO 11
  CALL SendColorTx(" " + MID$(AccumStr$, VoteTmp%, 1) + " ", 11.1, VoteTmp%, 1)
NEXT
END SUB

' Interactive spell selection and casting menu.
SUB CastSpellUi (OptCo%, MapPo%)
L807BXXX:
C0CD4XXXXX$ = ""
IF OptCo% < 1 OR OptCo% > 4 THEN
  C0CD4XXXXX$ = "Invalid Entry"
  EXIT SUB
END IF
VCXXV% = C0F0AXXX%(OptCo%)
IF VCXXV% <> 3 AND VCXXV% <> 5 THEN
  C0CD4XXXXX$ = "That character cannot cast"
  EXIT SUB
END IF
SELECT CASE VCXXV%
CASE 3
  VecIdx% = 10
  VerNum% = 0
CASE 5
  VecIdx% = 9
  VerNum% = 10
END SELECT
ArrayVa$ = "- Done"
4605 VPosId% = 0
C097CXXXXX% = 0
VRowId% = 0
CALL InitComPort("CAST SPELL (?=List)", 12)
IF C0978XXXXX$ = "?" THEN
  GOSUB 4690
  GOTO 4605
END IF
IF VCXXV% = 3 THEN
  VColId% = ASC(C0978XXXXX$) - 64
ELSE
  VColId% = VAL(C0978XXXXX$)
END IF
IF VColId% < 1 OR VColId% > VecIdx% THEN VColId% = 0
IF VColId% = 0 THEN
  C0CD4XXXXX$ = "Thou cannot cast that"
  C0978XXXXX$ = ""
  GOTO L8F52XXX
ELSE
  VColId% = VColId% + VerNum%
END IF
BankVal$ = RIGHT$(C0C4AXXXXX(VColId%), 14)
VCntId% = C0C78XXXXX%(VColId%)
IF MapPo% = 1 AND (1 AND C0CA6XXXXX%(VColId%)) = 0 OR MapPo% = 0 AND (C0CA6XXXXX%(VColId%) AND 2) = 0 THEN
  C0CD4XXXXX$ = "Thou cannot cast that now"
  C0978XXXXX$ = ""
ELSE
  CONST Z82D7A = 1
  IF C0E80XXX%(OptCo%) - VCntId% < 0 THEN
    C0CD4XXXXX$ = "Magic Points Low"
    C0978XXXXX$ = ""
    GOTO L8F52XXX
  END IF
  ON VColId% GOTO 4730, L84E2XXX, L8E6EXXX, L8E77XXX, L8E6EXXX, L8E6EXXX, L87A3XXX, L86FBXXX, L84F1XXX, L8E6EXXX, L851AXXX, L857FXXX, L8C6CXXX, L8E6EXXX, L8E6EXXX, L8E6EXXX, L8A64XXX, L86FBXXX, L85E4XXX
  GOTO L807BXXX
  4690 IF MapPo% = 0 THEN
    CALL SendWrapped("# Passive Spell  MP", 44)
  END IF
  FOR VLenSt% = 1 TO VecIdx%
    IF MapPo% = 0 AND (C0CA6XXXXX%(VLenSt% + VerNum%) AND 2) = 2 OR 1 = MapPo% AND 1 = (1 AND C0CA6XXXXX%(VLenSt% + VerNum%)) THEN
      IF MapPo% = 0 THEN
        CALL SendWrapped(C0C4AXXXXX(VLenSt% + VerNum%) + STR$(C0C78XXXXX%(VLenSt% + VerNum%)), 11)
      ELSE
        CALL WrapText(C0C4AXXXXX(VLenSt% + VerNum%) + STR$(C0C78XXXXX%(VLenSt% + VerNum%)), 11)
      END IF
    END IF
  NEXT
  RETURN
  L84E2XXX:
  C0E20XXX% = 97
  C097CXXXXX% = 1
  GOTO 4650
  L84F1XXX:
  IF C0D76XXX% = 1 THEN
    C0CD4XXXXX$ = "Cannot cast that in a dungeon"
  ELSE
    C0E20XXX% = 98
    C097CXXXXX% = 1
  END IF
  GOTO 4650
  L851AXXX:
  VMaxSt% = PickChar%(MapPo%)
  C0EDCXXX%(VMaxSt%) = C0EDCXXX%(VMaxSt%) AND 254
  IF VMaxSt% > 0 THEN
    C097CXXXXX% = 1
    ArrayVa$ = "Cured!"
  ELSE
    C0CD4XXXXX$ = "Invalid player"
  END IF
  GOTO 4650
  L857FXXX:
  VMaxSt% = PickChar%(MapPo%)
  C0EDCXXX%(VMaxSt%) = C0EDCXXX%(VMaxSt%) AND 253
  IF VMaxSt% > 0 THEN
    C097CXXXXX% = 1
    ArrayVa$ = "Awakened!"
  ELSE
    C0CD4XXXXX$ = "Invalid player"
  END IF
  GOTO 4650
  L85E4XXX:
  VMaxSt% = PickChar%(MapPo%)
  IF 1 > C0E52XXX%(VMaxSt%) AND VMaxSt% > 0 AND VMaxSt% < 5 THEN
    C097CXXXXX% = 1
    ArrayVa$ = "Resurrected!"
    C0E52XXX%(VMaxSt%) = CheckTil%(C0E24XXX%(VMaxSt%), C0F0AXXX%(VMaxSt%), C0EDCXXX%(VMaxSt%))
  ELSE
    C0CD4XXXXX$ = "Failed!"
  END IF
  GOTO 4650
  L86FBXXX:
  VMaxSt% = PickChar%(MapPo%)
  IF C0E52XXX%(VMaxSt%) > 0 AND VMaxSt% > 0 AND C0EDCXXX%(VMaxSt%) AND 24 <> 0 THEN
    C097CXXXXX% = 1
    ArrayVa$ = "Success!"
    C0EDCXXX%(VMaxSt%) = C0EDCXXX%(VMaxSt%) AND 231
  ELSE
    C0CD4XXXXX$ = "Failed!"
  END IF
  GOTO 4650
  L87A3XXX:
  CALL ShowHdrS("Disease Spell")
  C1024XXX% = 1
  L87C8:
  CALL SendColorTx("Enter target character;", 11, 0, 0)
  CALL PickUser(VMinV%, AuxV$, VBufN%, VStrI%, VNumI%, 0, 1)
  IF AuxV$ = "?" AND VMinV% = 0 THEN GOTO L87C8
  IF VBufN% > 0 THEN
    VarBu% = 8
    GOSUB L8999
  ELSEIF VMinV% > 0 THEN
    CALL LoadCharRec(AuxV$, VarFl%)
    C0574XXXXX.F223 = C0574XXXXX.F223 OR 8
    C0574XXXXX.F272 = C0574XXXXX.F272 OR 8
    C0574XXXXX.F321 = C0574XXXXX.F321 OR 8
    C0574XXXXX.F370 = C0574XXXXX.F370 OR 8
    CALL SaveCharRec(AuxV$, VStrI%, VNumI%, 0)
    VarV% = CalcStatCrc%(AuxV$)
    CALL AreaNote("A ~14disease spell~13 was cast on thee by ~11" + C0BCAXXXXX$, VarV%, 12, "", 1)
    C097CXXXXX% = 1
    CALL SendColorTx("Success!", 10, 0, 0)
    CALL PausePrompt
  END IF
  GOTO 4650
  L8999:
  OPEN C0C0CXXXXX$ + "spell.net" FOR APPEND LOCK READ WRITE AS #6
  PRINT #6, AuxV$
  PRINT #6, C0BCAXXXXX$
  PRINT #6, VarBu%
  PRINT #6, VBufN%
  CLOSE #6
  C097CXXXXX% = 1
  CALL SendColorTx("The spell has been cast!", 10, 0, 0)
  CALL PausePrompt
  RETURN
  L8A64XXX:
  CALL ShowHdrS("Curse")
  C1024XXX% = 1
  L8A8C:
  CALL SendColorTx("Enter target character;", 11, 0, 0)
  CALL PickUser(VMinV%, AuxV$, VBufN%, VStrI%, VNumI%, 0, 1)
  IF AuxV$ = "?" AND VMinV% = 0 THEN GOTO L8A8C
  IF VBufN% > 0 THEN
    VarBu% = 16
    GOSUB L8999
  ELSEIF VMinV% > 0 THEN
    CALL LoadCharRec(AuxV$, VarFl%)
    C0574XXXXX.F223 = C0574XXXXX.F223 OR 16
    C0574XXXXX.F272 = C0574XXXXX.F272 OR 16
    C0574XXXXX.F321 = C0574XXXXX.F321 OR 16
    C0574XXXXX.F370 = C0574XXXXX.F370 OR 16
    CALL SaveCharRec(AuxV$, VStrI%, VNumI%, 0)
    VarV% = CalcStatCrc%(AuxV$)
    CALL AreaNote("A ~14curse~13 was cast on thee by ~11" + C0BCAXXXXX$, VarV%, 12, "", 1)
    C097CXXXXX% = 1
    CALL SendColorTx("Success!", 10, 0, 0)
    CALL PausePrompt
  END IF
  GOTO 4650
  L8C6CXXX:
  VMaxSt% = PickChar%(MapPo%)
  IF VMaxSt% > 0 AND VMaxSt% < 5 THEN
    VDC% = C0E52XXX%(VMaxSt%)
    IF VDC% > 0 THEN
      C0E52XXX%(VMaxSt%) = MinIntValue%(CSNG(C0E24XXX%(VMaxSt%) * 6)) + C0E52XXX%(VMaxSt%) + 60
      VarV% = CheckTil%(C0E24XXX%(VMaxSt%), C0F0AXXX%(VMaxSt%), C0EDCXXX%(VMaxSt%))
      IF C0E52XXX%(VMaxSt%) > VarV% THEN C0E52XXX%(VMaxSt%) = VarV%
      C097CXXXXX% = 1
      VarV% = C0E52XXX%(VMaxSt%) - VDC%
      IF VarV% > 0 THEN
        ArrayVa$ = "+" + STR$(VarV%) + " hp"
      ELSE
        ArrayVa$ = "- No Effect"
      END IF
    ELSE
      ArrayVa$ = "That character is dead"
    END IF
  ELSE
    C0CD4XXXXX$ = "Invalid player"
  END IF
  GOTO 4650
  L8E6EXXX:
  C097CXXXXX% = 2
  GOTO 4650
  L8E77XXX:
  C097CXXXXX% = 2
  GOTO 4650
  4725 C097CXXXXX% = 2
  GOTO 4650
  4730 IF VColId% = 6 THEN C10F4XXX% = C10F4XXX% OR 4
  IF VColId% = 1 THEN C10F4XXX% = C10F4XXX% OR 1
  IF VColId% = 3 THEN C10F4XXX% = C10F4XXX% OR 2
  IF VColId% = 10 THEN C10F4XXX% = C10F4XXX% OR 16
  IF VColId% = 8 THEN C10F4XXX% = C10F4XXX% OR 8
  C097CXXXXX% = 1
  GOTO 4650
  4770 C097CXXXXX% = 2
  GOTO 4650
  4650 IF C097CXXXXX% = 1 THEN
    C0CD4XXXXX$ = "Spell : " + BankVal$ + ArrayVa$
  END IF
  IF C097CXXXXX% <> 0 THEN
    C0E80XXX%(OptCo%) = C0E80XXX%(OptCo%) - VCntId%
  END IF
  GOTO L8F52XXX
END IF
L8F52XXX: EXIT SUB
END SUB

' Format a boolean toggle flag as ON or off.
SUB ToggleState
FOR Vo% = 1 TO 4
  IF ASC(C0EAEXXX$(Vo%) + CHR$(0)) > 0 THEN
    VP% = C0F0AXXX%(Vo%)
    CALL SendColorTx(C0EAEXXX$(Vo%) + SPACE$(17 - LEN(C0EAEXXX$(Vo%))), 11.1, 3 * Vo% - 1, 49)
    CALL SendColorTx(C01A2XXXXX$(VP%), CSNG(VP% + 9), 3 * Vo% - 1, 67)
    CALL SendColorTx("L" + LTRIM$(STR$(C0E24XXX%(Vo%))), 15, 3 * Vo% - 1, 74)
    IF C01D0XXXXX.F112 = Vo% THEN
      CALL SendColorTx("H", 14.2, 3 * Vo% - 1, 77)
    ELSE
      CALL SendColorTx(" ", 7, 3 * Vo% - 1, 77)
    END IF
    Vot% = CheckTil%(C0E24XXX%(Vo%), VP%, C0EDCXXX%(Vo%))
    IF C0E52XXX%(Vo%) > Vot% THEN C0E52XXX%(Vo%) = Vot%
    Alig$ = LTRIM$(STR$(C0E52XXX%(Vo%))) + "/" + LTRIM$(STR$(Vot%))
    Alig$ = Alig$ + SPACE$(8 - LEN(Alig$))
    CALL SendColorTx(Alig$, 15, 3 * Vo%, 46)
    IF VP% = 3 OR VP% = 5 THEN
      Alig$ = LTRIM$(STR$(C0E80XXX%(Vo%))) + "/" + LTRIM$(STR$(CheckTimeUp%(C0E24XXX%(Vo%), VP%)))
      Alig$ = Alig$ + SPACE$(8 - LEN(Alig$))
      CALL SendColorTx(Alig$, 15, 3 * Vo%, 57)
    END IF
    CALL ShowCond(C0E52XXX%(Vo%), C0EDCXXX%(Vo%), Alig$, VCo%)
    CALL SendColorTx(Alig$ + ";", CSNG(VCo%), 3 * Vo%, 69)
  END IF
NEXT
CALL SendColorTx(STR$(GetInvQt%(C01D0XXXXX.F432, 102)) + " ", 15, 14, 53)
CALL SendColorTx(STR$(GetInvQt%(C01D0XXXXX.F432, 100)) + " ", 15, 14, 73)
CALL SendColorTx(STR$(GetInvQt%(C01D0XXXXX.F432, 101)) + " ", 15, 15, 53)
CALL SendColorTx(STR$(GetInvQt%(C01D0XXXXX.F432, 103)) + " ", 15, 15, 73)
Alig$ = STR$(C01D0XXXXX.F30)
Alig$ = Alig$ + SPACE$(10 - LEN(Alig$))
CALL SendColorTx(Alig$, 14, 17, 53)
IF (C01D0XXXXX.F94 AND 8) = 0 THEN
  CALL SendColorTx("off", 7, 17, 74)
ELSE
  CALL SendColorTx("ON ", 11, 17, 74)
END IF
VCo% = 15
IF C110CXXX% < 40 THEN VCo% = 28
CALL SendColorTx(STR$(C110CXXX%) + " ", CSNG(VCo%), 19, 53)
CALL SendColorTx(STR$(C01D0XXXXX.F88) + " ", 13, 20, 53)
IF TimeLeft& > 100 THEN VCol% = 1
Alig$ = STR$(TimeLeft&) + "%"
CALL SendColorTx(Alig$ + SPACE$(5 - LEN(Alig$)), CSNG(17 * VCol% + 11), 20, 73)
END SUB
