' ============================================================================
' UTIL.BAS - Arrow Bridge II Shared Utility, UI, and Inter-BBS Helpers
' ============================================================================
TYPE T58
    F0 AS STRING * 17
    F17 AS STRING * 17
    F34 AS INTEGER
    F36 AS INTEGER
    F38 AS STRING * 10
    F48 AS INTEGER
    F50 AS STRING * 8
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
DECLARE SUB AdjustInvQt (Arg$, Id%, No%)
DECLARE SUB SendWrapped (Id$, No%)
DECLARE SUB FormatDateS ()
DECLARE SUB DelaySecond (No!)
DECLARE SUB LookupItems (Idx%, Num%, Col%, Amt%, Cnt$, Flg%, Opt$, Msg%, Rec$, Arg%, Id$, No%)
DECLARE FUNCTION CalcExpNeed% (No%)
DECLARE SUB SendColorTx (Rec$, Arg!, Id%, No%)
DECLARE SUB WaitKeyChar ()
DECLARE SUB ReadKeyMenu ()
DECLARE SUB ReadLineStr (Id%, No$)
DECLARE SUB DecodeGridX (Id%, No$)
DECLARE SUB DecodeGridY (Id%, No$)
DECLARE SUB ShowRegInfo ()
DECLARE SUB LoadDungeon (Id%, No%)
DECLARE SUB FlushInputB ()
DECLARE SUB DrawAnsiBox ()
DECLARE SUB PausePrompt ()
DECLARE SUB LoadPlayers ()
DECLARE FUNCTION CalcStatCrc% (No$)
DECLARE SUB LoadCharRec (Id$, No%)
DECLARE SUB SaveCharRec (Rec$, Arg%, Id%, No%)
DECLARE SUB InitComPort (Id$, No!)
DECLARE FUNCTION MinIntValue% (No!)
DECLARE SUB LoadHitR (Id%, No AS T58)
DECLARE SUB SaveHitR (Id%, No AS T58)
DECLARE SUB ClearScr ()
DECLARE SUB ClearEol (No%)
DECLARE SUB FindLoot (Id%, No%)
DECLARE SUB LoadTown (Msg$, Rec%, Arg%, Id%, No%)
DECLARE SUB LoadGame ()
DECLARE SUB SaveGame ()
DECLARE SUB SetNodeS (Arg%, Id$, No$)
DECLARE SUB SetMapCh (Id%, No%)
DECLARE SUB ShowHdrS (No$)
DECLARE FUNCTION CheckTil% (Arg%, Id%, No%)
DECLARE SUB WrapText (Id$, No%)
DECLARE FUNCTION DateMnth& (No$)
DECLARE FUNCTION CalcDays& ()
DECLARE FUNCTION GetInvQt% (Id$, No%)
DECLARE SUB WriteLog (Id$, No$)
DECLARE SUB SendBeep (No$)
DECLARE SUB ListMenu ()
DECLARE SUB ViewFile (Rec$, Arg$, Id%, No%)
DECLARE SUB ListAdvs (No%)
DECLARE SUB DrawBarS ()
DECLARE SUB GetNodes (No$)
DECLARE SUB WaitTick (Rec$, Arg%, Id%, No%)
DECLARE SUB SendNotice (Arg$, Id%, No$)
DECLARE FUNCTION NetEncrypt$ (Id$, No%)
DECLARE SUB CloseComm CDECL ALIAS "_close_comm" ()
DECLARE FUNCTION DataWaiting% CDECL ALIAS "_data_waiting" ()
DECLARE FUNCTION ReadChar% CDECL ()
DECLARE FUNCTION CarrierLost% CDECL ALIAS "_carrier_state" ()
DECLARE SUB Transmit CDECL ALIAS "_transmit_string" (A0$)
DECLARE SUB StdOutLn (A0$)
DECLARE SUB DrawMenu (Rec&, Arg&, Id&, No&)
DECLARE FUNCTION IbbsStat% (Id%, No%)
DECLARE FUNCTION PickChar% (No%)
DECLARE SUB ChatMode ()
DECLARE SUB CheckMsg ()
DECLARE SUB MenuItem (No$)
DECLARE SUB LogDeath (Arg$, Id$, No%)
DECLARE FUNCTION TimeLeft& ()
DECLARE SUB PickUser (Flg%, Opt$, Msg%, Rec%, Arg%, Id%, No%)
DECLARE SUB FindGold (No&)
DECLARE SUB FreeHitS (No%)
DECLARE SUB ShowFlag (No%)
DECLARE SUB SyncCast (Msg%, Rec%, Arg%, Id%, No AS T115)
DECLARE SUB AddArmyC (Amt%, Cnt%, Flg%, Opt$, Msg&, Rec&, Arg&, Id&, No&)
DECLARE SUB ViewHelp ()
DECLARE FUNCTION PadZeroS$ (No$)
DECLARE FUNCTION RegHashS$ (No$)
DECLARE FUNCTION GetMapCh$ (Id%, No%)
DECLARE FUNCTION ReadStat% (Id%, No%)
DECLARE SUB NoFundsM ()
DECLARE SUB ViewNews (Id%, No%)
DECLARE SUB ShowCond (Rec%, Arg%, Id$, No%)
DECLARE SUB PostNetM (Msg$(), Rec$, Arg%, Id$, No%)
DECLARE SUB PostNote (Rec$(), Arg%, Id%, No$)
DECLARE SUB AreaNote (Msg$, Rec%, Arg%, Id$, No%)
DECLARE SUB SendGold (Rec$, Arg$, Id&, No%)
DECLARE SUB NewsMenu (No$)
DECLARE FUNCTION SumUnits& ()
DECLARE SUB CharStat ()
DECLARE SUB SendArmy (Msg&, Rec&, Arg&, Id&, No%)
DECLARE SUB ShowActv ()
COMMON SHARED C0030XXX AS T370, C01A2XXX$(), C01D0XXX AS T932, C0574XXX AS T932, C0918XXX$(), C0946XXX%, C0948XXX%, C094AXXX!(), C0978XXX$
COMMON SHARED C097CXXX%, PAD097EX AS STRING * 4, C0982XXX AS STRING * 79, C09D2XXX() AS STRING * 20, C0A00XXX$(), C0A2EXXX$
COMMON SHARED C0A32XXX$, C0A36XXX$(), C0A64XXX() AS STRING * 3, C0A92XXX$, C0A96XXX$, C0A9AXXX$, PAD0A9EX AS STRING * 62, PAD0ADCX AS STRING * 17, PAD0AEDX AS STRING * 16, C0AFEXXX() AS STRING * 1
COMMON SHARED C0B2CXXX() AS STRING * 2, PAD0B5AX AS STRING * 4, C0B5EXXX$(), C0B8CXXX$, C0B90XXX() AS STRING * 80, PAD0BBEX AS STRING * 8
COMMON SHARED C0BC6XXX$, C0BCAXXX$, C0BCEXXX$, C0BD2XXX() AS STRING * 20, C0C00XXX$, C0C04XXX$, C0C08XXX$, C0C0CXXX$, C0C10XXX$, C0C14XXX$
COMMON SHARED C0C18XXX$, C0C1CXXX() AS STRING * 1, C0C4AXXX() AS STRING * 16, C0C78XXX%(), C0CA6XXX%(), C0CD4XXX$, C0CD8XXX$, C0CDCXXX$
COMMON SHARED C0CE0XXX$(), C0D0EXXX$(), PAD0D3CX AS STRING * 2, C0D3EXXX%, C0D40XXX%, C0D42XXX%(), C0D70XXX%, C0D72XXX%, PAD0D74X AS STRING * 2
COMMON SHARED C0D76XXX%, C0D78XXX%, PAD0D7AX AS STRING * 4, C0D7EXXX%(), C0DACXXX%, PAD0DAEX AS STRING * 2, C0DB0XXX%(), PAD0DDEX AS STRING * 4
COMMON SHARED C0DE2XXX%, C0DE4XXX%(), C0E12XXX%, PAD0E14X AS STRING * 2, C0E16XXX%, C0E18XXX%, C0E1AXXX%, C0E1CXXX%, C0E1EXXX%, C0E20XXX%
COMMON SHARED PAD0E22X AS STRING * 2, C0E24XXX%(), C0E52XXX%(), C0E80XXX%(), C0EAEXXX$(), C0EDCXXX%(), C0F0AXXX%(), C0F38XXX&()
COMMON SHARED C0F66XXX%(), C0F94X%(), C0FC2X%(), C0FF0X%(), C101EX%, C1020X%, PAD1022 AS STRING * 2, C1024X%, C1026X%
COMMON SHARED PAD1028 AS STRING * 2, C102AX%(), C1058X%(), C1086X%, PAD1088 AS STRING * 6, C108EX%, PAD1090 AS STRING * 6
COMMON SHARED C1096X!(), PAD10C4 AS STRING * 2, C10C6X%(), C10F4X%, PAD10F6 AS STRING * 4, C10FAX!, C10FEX!, C1102X!
COMMON SHARED PAD1106 AS STRING * 2, C1108X!, C110CX%, C110EX%, C1110X%, C1112X%, C1114X%, C1116X%, C1118X%, C111AX%
COMMON SHARED C111CX%, C111EX%, C1120X!, PAD1124 AS STRING * 4, C1128X!, C112CX&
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
CONST K10XXX = 10
CONST K11XXX = 11
CONST K12XXX = 12
CONST K13XXX = 13
CONST K14XXX = 14
CONST K15XXX = 15
CONST K16XXX = 16
CONST K17XXX = 17
CONST K18XXX = 18
CONST K19XXX = 19
CONST K20XXX = 20
CONST K21XXX = 21
CONST K22XXX = 22
L0030X: IF ERR = 70 THEN CALL DelaySecond(1): RESUME
IF ERR = 53 AND C0DACXXX% = 1 THEN C0DACXXX% = 2: RESUME NEXT
CALL SendColorTx("Error #" + STR$(ERR) + " in Arrowbridge", 15, 0, 0)
END
CONST Z00E8AXX = 1

' Render a multi-column numeric menu or troop summary.
SUB DrawMenu (AmountLVa&, TotalLvVa&, CountLvV&, GoldAmtV&)
VEXXXXXX& = 27
VarValBuf& = AmountLVa&
IF VarValBuf& < 1 THEN VarValBuf& = 1
VecValBuf& = TotalLvVa& * VEXXXXXX& \ VarValBuf&
IF TotalLvVa& > 0 AND VecValBuf& = 0 THEN
  IF GoldAmtV& = 1 THEN
    AuxValBufI$ = "▌"
  ELSE
    AuxValBufI$ = "▐"
  END IF
  VecValBuf& = 1
ELSE
  AuxValBufI$ = "█"
END IF
IF GoldAmtV& = -1 THEN
  Vot& = 34
  VPosValBu& = -6
  VRowValBu& = 10
  VColValBu& = Vot& - VEXXXXXX& + VPosValBu&
  ArmyValBuf$ = SPACE$(VEXXXXXX& - VecValBuf& + 6) + STRING$(VecValBuf&, AuxValBufI$)
ELSE
  Vot& = 45
  VColValBu& = 46
  VPosValBu& = 1
  VRowValBu& = 12
  ArmyValBuf$ = STRING$(VecValBuf&, AuxValBufI$) + SPACE$(VEXXXXXX& - VecValBuf& + 6)
END IF
CALL SendColorTx(ArmyValBuf$, CSNG(VRowValBu& * 1), CountLvV& * 1, VColValBu& * 1)
CALL SendColorTx(STR$(TotalLvVa&), 15, CountLvV& * 1, GoldAmtV& * VecValBuf& + Vot& + VPosValBu&)
END SUB
CONST Z03A6A = 1

' Read an assassin contract record from ASSASSIN.ABR.
SUB LoadHitR (SlotNumV%, DropRecV AS T58)
OPEN C0C0CXXX$ + "assassin.abr" FOR RANDOM LOCK WRITE AS #2 LEN = 100
GET #2, SlotNumV%, DropRecV
CLOSE #2
END SUB

' Write an assassin contract record to ASSASSIN.ABR.
SUB SaveHitR (SlotNumN%, DropRecN AS T58)
OPEN C0C0CXXX$ + "assassin.abr" FOR RANDOM LOCK READ AS #2 LEN = 100
PUT #2, SlotNumN%, DropRecN
CLOSE #2
END SUB

' Read a node status flag from IBBS\STATUS.NET.
FUNCTION IbbsStat% (SlotNumI%, ItemIdxV%)
DIM VCXXXXXX AS STRING * 2
IF C1020X% = 1 AND SlotNumI% > 0 AND SlotNumI% <= 99 THEN
  OPEN C0C0CXXX$ + "ibbs\status.net" FOR BINARY AS #10
  GET #10, SlotNumI% * 2, VCXXXXXX
  CLOSE #10
  IF ItemIdxV% = 1 THEN
    VEXXXXXXX% = ASC(LEFT$(VCXXXXXX, 1))
  ELSE
    VEXXXXXXX% = ASC(RIGHT$(VCXXXXXX, 1))
  END IF
  IF VEXXXXXXX% < 0 OR VEXXXXXXX% > 3 THEN VEXXXXXXX% = 1
ELSE
  VEXXXXXXX% = 1
END IF
IbbsStat% = VEXXXXXXX%
END FUNCTION

' Prompt the player to select a party member (1-4).
FUNCTION PickChar% (SlotNumVa%)
CALL InitComPort("Cast on which character (1-4)", 10)
VCntValBuf% = VAL(C0978XXX$)
IF VCntValBuf% < 1 OR VCntValBuf% > 4 THEN
  VCntValBuf% = 0
ELSE
  IF ASC(C0EAEXXX$(VCntValBuf%) + CHR$(0)) = 0 THEN VCntValBuf% = 0
END IF
PickChar% = VCntValBuf%
END FUNCTION

' Run interactive local-sysop to remote-user split chat mode.
SUB ChatMode
DIM VEXXXXXXW!
CALL ShowHdrS("Chat Mode")
CALL SendColorTx("_;", 7, 2, 1)
DO WHILE ASC(AccumValBuf$ + CHR$(0)) <> 27
  VEXXXXXXW! = 9
  C0978XXX$ = INKEY$
  AccumValBuf$ = C0978XXX$
  IF DataWaiting AND C0978XXX$ = "" THEN C0978XXX$ = CHR$(ReadChar): VEXXXXXXW! = 14
  IF C0978XXX$ <> "" AND CHR$(27) <> C0978XXX$ THEN
    VMaxValBuf% = POS(0) - 1
    IF VMaxValBuf% < 1 THEN VMaxValBuf% = 1
    IF CHR$(8) = C0978XXX$ THEN
      VMaxValBuf% = VMaxValBuf% - 1
      IF VMaxValBuf% < 1 THEN VMaxValBuf% = 1
      CALL SendColorTx(" ;", 7, CSRLIN, VMaxValBuf% + 1)
      CALL SendColorTx("_;", 7, CSRLIN, VMaxValBuf%)
    ELSE
      IF CHR$(13) <> C0978XXX$ THEN
        IF VMaxValBuf% > 78 THEN
          CALL SendColorTx(C0978XXX$, VEXXXXXXW!, CSRLIN, VMaxValBuf%)
        ELSE
          CALL SendColorTx(C0978XXX$ + ";", VEXXXXXXW!, CSRLIN, VMaxValBuf%)
        END IF
      ELSE
        CALL SendColorTx(" ", 7, CSRLIN, VMaxValBuf%)
      END IF
      CALL SendColorTx("_;", 7, 0, 0)
    END IF
  END IF
  IF CarrierLost > 0 THEN CLS: PRINT "Lost carrier...": C0BCAXXX$ = C0BCEXXX$: CALL GetNodes(""): IF C112CX& > 0 THEN CALL CloseComm: END ELSE END
LOOP
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx("*** Leaving Chat ***", 7, 0, 0)
END SUB

' Check QUICKMSG.ABR for incoming inter-node messages.
SUB CheckMsg
DIM VMinValBuf AS STRING * 80
OPEN C0C0CXXX$ + "quickmsg.abr" FOR BINARY SHARED AS #2
GET #2, C108EX%, VMinValBuf
CLOSE #2
IF LEFT$(VMinValBuf, 1) = CHR$(100) THEN EXIT SUB
AlignValBuf$ = VMinValBuf
VMinValBuf = CHR$(100)
OPEN C0C0CXXX$ + "quickmsg.abr" FOR BINARY SHARED AS #2
PUT #2, C108EX%, VMinValBuf
CLOSE #2
VBufValBuf% = ASC(RIGHT$(AlignValBuf$, 1))
IF VBufValBuf% > C1026X% THEN EXIT SUB
CALL ShowHdrS("Incoming Message")
CALL SendColorTx("A pigeon flies in with this message from ;", 7, 0, 0)
CALL SendColorTx(LEFT$(C0BD2XXX(VBufValBuf%), 17), 15, 0, 0)
CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx(LEFT$(AlignValBuf$, 76), 5, 0, 0)
CALL PausePrompt
C1024X% = 1
END SUB

' Reset ANSI color attributes and clear the terminal screen.
SUB ClearScr
COLOR 7, 0
CLS
C0C10XXX$ = CHR$(27) + "[0;37m" + CHR$(27) + "[2J"
CALL Transmit(C0C10XXX$)
LOCATE 25, 1
COLOR 0, 7
PRINT SPACE$(79);
LOCATE 1, 1
CALL DrawBarS
FOR VCXXXXXXX% = 1 TO 80
  FOR VEXXXXXXV% = 1 TO 24
    C10C6X%(VCXXXXXXX%, VEXXXXXXV%) = 32
  NEXT
NEXT
CALL FlushInputB
END SUB
CONST Z0DC4A = 1

' Print a formatted menu option with highlighted hotkey.
SUB MenuItem (TextStrVa$)
CALL SendColorTx("(;", 3, 0, 0)
CALL SendColorTx(LEFT$(TextStrVa$, 1) + ";", 10, 0, 0)
CALL SendColorTx(");", 3, 0, 0)
CALL SendColorTx(RIGHT$(TextStrVa$, LEN(TextStrVa$) - 1), 2, 0, 0)
END SUB
CONST Z0EF9A = 1

' Position cursor and send ANSI clear-to-end-of-line sequence.
SUB ClearEol (SlotNumNu%)
IF SlotNumNu% > 0 AND SlotNumNu% <= 80 THEN
  VCXXXXXXW% = POS(0) - SlotNumNu%
  IF VCXXXXXXW% < 1 THEN VCXXXXXXW% = 1
  LOCATE CSRLIN, VCXXXXXXW%
  CALL StdOutLn(CHR$(27) + "[K")
  C0C10XXX$ = CHR$(27) + "[" + LTRIM$(STR$(SlotNumNu%)) + "D" + CHR$(27) + "[K"
  CALL Transmit(C0C10XXX$)
END IF
END SUB

' Record a character death or battle event to daily/death logs.
SUB LogDeath (ParamTextStr$, ParamNameSt$, ParamRowPos%)
DIM VStrValBufId AS T58, VNumValBufId&
AttackValBu$ = "a ~12"
IF ParamRowPos% = 1 THEN AttackValBu$ = "~14"
IF ParamRowPos% = 2 THEN AttackValBu$ = "~10"
C0978XXX$ = DATE$
CALL FormatDateS
AttackValBu$ = "~07 was slain by " + AttackValBu$ + ParamNameSt$
CALL WriteLog("~06" + C0978XXX$ + " ~11" + RTRIM$(ParamTextStr$) + AttackValBu$, "death")
CALL WriteLog("~11" + RTRIM$(ParamTextStr$) + AttackValBu$, "daily")
IF LEN(ParamTextStr$) < 17 THEN ParamTextStr$ = ParamTextStr$ + SPACE$(17 - LEN(ParamTextStr$))
IF CalcStatCrc%(ParamTextStr$) = C108EX% THEN
  C0D76XXX% = 0
  C0BC6XXX$ = C0BCAXXX$
  C01D0XXX.F104 = C0D40XXX% - C110CX% + C01D0XXX.F104
  IF C0030XXX.F343 <> "N" THEN
    C0D40XXX% = C0D40XXX% - C110CX%
    C110CX% = 0
  END IF
  CALL DrawAnsiBox
  C0574XXX = C01D0XXX
  GOSUB 20000
  CALL SendBeep("grim.ans")
  CALL SendColorTx("THOU ART SLAIN!", 12, 1, 1)
  GOTO 22000
ELSE
  GOSUB 20000
  CALL LoadDungeon(C1112X%, C1118X%)
  EXIT SUB
END IF
20000 V% = 0
VA% = 0
V% = CalcStatCrc%(ParamTextStr$)
CALL LoadGame
FOR VB% = 1 TO 7
  IF C102AX%(VB%) = V% THEN
    C102AX%(VB%) = 0
    CALL SaveGame
  END IF
NEXT
IF C1020X% = 1 AND C0574XXX.F217 > 5 THEN
  IF C0A00XXX$(VAL(C0A32XXX$)) <> "" THEN
    C0978XXX$ = DATE$
    CALL FormatDateS
    CALL SendNotice("~06" + C0978XXX$ + " ~11" + RTRIM$(ParamTextStr$) + "~09 of " + C0A00XXX$(VAL(C0A32XXX$)) + AttackValBu$, 100, "death.log")
    IF C0574XXX.F217 >= 10 THEN CALL SendNotice("~11" + RTRIM$(ParamTextStr$) + "~09 of " + C0A00XXX$(VAL(C0A32XXX$)) + AttackValBu$, 100, "daily.log")
  END IF
END IF
IF V% = 0 THEN CALL ShowRegInfo
FOR VB% = 1 TO 62
  DO WHILE GetInvQt%(C0574XXX.F432, VB%) > 0 AND C0D42XXX%(VB%) > 0
    IF C0BC6XXX$ <> C0BCAXXX$ THEN CALL FindLoot(VB%, 1)
    CALL AdjustInvQt(C0574XXX.F432, VB%, -1)
  LOOP
NEXT
IF C0BC6XXX$ <> C0BCAXXX$ THEN
  IF C0574XXX.F30 > 0 THEN
    CALL WrapText("+" + STR$(C0574XXX.F30) + " gold", 14)
    C01D0XXX.F30 = C01D0XXX.F30 + C0574XXX.F30
  END IF
END IF
C0574XXX.F30 = 0
IF C0574XXX.F217 < 2 THEN 21000
CALL LoadTown(Bann$, VarVal%, VAAXXX%, 1, 3)
C0574XXX.F38 = 0
C0574XXX.F42 = 0
C0574XXX.F46 = 0
C0574XXX.F50 = 0
C0574XXX.F54 = 0
C0574XXX.F86 = 0
C0574XXX.F96 = 100
C0574XXX.F221 = CheckTil%(C0574XXX.F217, C0574XXX.F219, 0)
C0574XXX.F223 = 0
VNumValBufId& = C0574XXX.F235 * 4 \ 100
C0574XXX.F235 = C0574XXX.F235 - VNumValBufId&
IF C0574XXX.F235 < 0 THEN C0574XXX.F235 = 0
IF C0574XXX.F34 < 0 THEN C0574XXX.F34 = 0
IF C0D3EXXX% > 0 THEN
  FOR VB% = 1 TO C0D3EXXX%
    CALL LoadHitR(VB%, VStrValBufId)
    IF RTRIM$(UCASE$(VStrValBufId.F0)) = RTRIM$(UCASE$(ParamTextStr$)) THEN
      VStrValBufId.F0 = C0BCEXXX$
      CALL SaveHitR(VB%, VStrValBufId)
    END IF
  NEXT
END IF
C0574XXX.F192 = CalcExpNeed%(1)
C0574XXX.F194 = CalcExpNeed%(2)
C0574XXX.F196 = CalcExpNeed%(3)
C0574XXX.F198 = CalcExpNeed%(4)
CALL SaveCharRec(ParamTextStr$, VarVal%, VAAXXX%, 0)
CALL LoadPlayers
CALL LoadDungeon(C1112X%, C1118X%)
RETURN
21000
VA% = 1
C0574XXX.F200 = "#" + RIGHT$(C0574XXX.F200, 16)
C0BD2XXX(V%) = C0574XXX.F200
OPEN C0C0CXXX$ + "players.abr" FOR RANDOM LOCK READ AS #2 LEN = 1000
PUT #2, V%, C0574XXX
CLOSE #2
RETURN
22000 CALL DelaySecond(3)
CALL PausePrompt
IF VA% <> 1 THEN
  CALL ClearScr
  CALL SendColorTx("Merxon Resurrects Thee!", 15.4, 3, 1)
  CALL SendColorTx("Thou art penalised" + STR$(VNumValBufId&) + " experience points", 13, 5, 1)
  CALL SendColorTx("Please come back and try again tomorrow...", 7, 7, 1)
  CALL PausePrompt
  C0E52XXX%(1) = CheckTil%(C0E24XXX%(1), C0F0AXXX%(1), 0)
  C1112X% = VarVal%
  C1118X% = VAAXXX%
  C0D76XXX% = 0
END IF
CALL ShowRegInfo
END SUB

' Return remaining session time in seconds.
FUNCTION TimeLeft&
DIM VEXXX&
VecVal% = 0
FOR VerVal% = 1 TO 4
  IF C0E52XXX%(VerVal%) > 0 THEN VecVal% = VecVal% + C0E24XXX%(VerVal%)
NEXT
IF (C01D0XXX.F94 AND 16) > 0 THEN VecVal% = VecVal% + 25
FOR VerVal% = 1 TO 62
  VEXXX& = GetInvQt%(C01D0XXX.F432, VerVal%) * C0D7EXXX%(VerVal%) + VEXXX&
NEXT
VEXXX& = GetInvQt%(C01D0XXX.F432, 101) * 5 + VEXXX&
VEXXX& = C01D0XXX.F30 \ 500 + VEXXX&
VEXXX& = VEXXX& * 100 \ (30 * VecVal% + 100)
IF VEXXX& > 999 THEN VEXXX& = 999
IF C0DE2XXX% = 1 THEN VEXXX& = 0
TimeLeft& = VEXXX&
END FUNCTION

' Search and confirm a target player by full or partial name.
SUB PickUser (SlotNu%, NameSt$, RowPos%, ColPos%, ModeFl%, TypeI%, NodeN%)
DIM VoteVa AS STRING * 10, PADFFE8 AS STRING * 4, VPosVa&, VRowVa AS STRING * 64
CONST Z1CDFA = 1
CONST Z1CDFB = 1
CALL SendColorTx(" (Full or Partial,?=List);", 0, 0, 0)
CALL ReadLineStr(17, "")
C0978XXX$ = RTRIM$(C0978XXX$)
C0BC6XXX$ = C0978XXX$
VColVa% = 0
RowPos% = 0
NameSt$ = ""
SlotNu% = 0
IF C0978XXX$ = "" OR C0978XXX$ = "?" THEN
  NameSt$ = C0978XXX$
  IF C0978XXX$ = "?" THEN
    CALL ListAdvs(NodeN%)
  END IF
  EXIT SUB
END IF
CALL SendColorTx("", 0, 0, 0)
IF CalcStatCrc%(C0BC6XXX$) = 0 THEN
  VIdxVa% = LEN(C0BC6XXX$)
  FOR VCntVa% = 1 TO C1026X%
    IF LCASE$(LEFT$(C0BD2XXX(VCntVa%), VIdxVa%)) = LCASE$(C0BC6XXX$) THEN
      Arra$ = C0BD2XXX(VCntVa%)
      Bloc$ = ""
      GOSUB L26C3
    END IF
  NEXT
ELSE
  VColVa% = 1
END IF
IF C1020X% = 1 AND NodeN% > 0 AND VColVa% = 0 THEN GOSUB L211F
CALL SendColorTx("", 0, 0, 0)
IF CalcStatCrc%(C0BC6XXX$) > 0 AND RowPos% = 0 THEN
  IF LCASE$(C0BC6XXX$) = LCASE$(RTRIM$(C0BCAXXX$)) AND TypeI% = 0 THEN
    CALL SendColorTx("I doubt thou would like to do that to one's self!", 12, 0, 0)
    CALL PausePrompt
    EXIT SUB
  END IF
  CALL LoadCharRec(C0BC6XXX$, VAAXXW%)
  CALL WaitTick(C0BD2XXX(VAAXXW%), ColPos%, ModeFl%, VMinVa%)
  SlotNu% = C0574XXX.F217
ELSE
  IF RowPos% = 0 OR VColVa% = 0 THEN
    CALL SendColorTx("Adventurer not on record", 12, 0, 0)
    CALL PausePrompt
  END IF
END IF
NameSt$ = C0BC6XXX$
EXIT SUB
L211F:
OPEN C0C0CXXX$ + "net.plr" FOR BINARY SHARED AS #4
FOR VCntVa% = 1 TO 99
  VPosVa& = VCntVa% - 1
  VPosVa& = VPosVa& * 6400
  GET #4, VPosVa& + 1, VoteVa
  IF DateMnth&(VoteVa) >= DateMnth&(DATE$) - 1 AND VCntVa% <> VAL(C0A32XXX$) AND C0A00XXX$(VCntVa%) <> "" THEN
    VRowVa = SPACE$(64)
    VRecVa% = 1
    DO WHILE ASC(VRowVa + CHR$(0)) <> 0 AND VColVa% = 0
      GET #4, VRecVa% * 64 - 64 + VPosVa& + 11, VRowVa
      Amou$ = RTRIM$(LEFT$(VRowVa, 17))
      VIdxVa% = LEN(C0BC6XXX$)
      IF LCASE$(LEFT$(Amou$, VIdxVa%)) = LCASE$(C0BC6XXX$) THEN
        Arra$ = Amou$
        Bloc$ = C0A00XXX$(VCntVa%)
        GOSUB L26C3
        IF VColVa% = 1 THEN
          RowPos% = VCntVa%
          SlotNu% = ASC(MID$(VRowVa, 18, 1))
          C0574XXX.F217 = SlotNu%
          C0574XXX.F200 = Amou$
          C0574XXX.F110 = 2
          C0574XXX.F219 = ASC(MID$(VRowVa, 23, 1))
          C0574XXX.F94 = CVI(MID$(VRowVa, 28, 2))
          C0574XXX.F268 = ASC(MID$(VRowVa, 35, 1))
          C0574XXX.F266 = ASC(MID$(VRowVa, 36, 1))
          C0574XXX.F432 = STRING$(500, 0)
          CALL AdjustInvQt(C0574XXX.F432, ASC(MID$(VRowVa, 32, 1)) + 200, 1)
          CALL AdjustInvQt(C0574XXX.F432, ASC(MID$(VRowVa, 33, 1)) + 200, 1)
          C0574XXX.F225 = ASC(MID$(VRowVa, 37, 1))
          C0574XXX.F227 = ASC(MID$(VRowVa, 38, 1))
          C0574XXX.F229 = ASC(MID$(VRowVa, 39, 1))
          C0574XXX.F231 = ASC(MID$(VRowVa, 40, 1))
          C0574XXX.F124 = CVL(MID$(VRowVa, 41, 4))
          C0574XXX.F221 = CheckTil%(SlotNu%, C0574XXX.F219, 0)
        END IF
      END IF
      VRecVa% = VRecVa% + 1
    LOOP
  END IF
NEXT
CLOSE #4
RETURN
L26C3:
CALL SendColorTx("Does thou mean ;", 9, 0, 0)
CALL SendColorTx(RTRIM$(LEFT$(Arra$, 17)) + ";", 11, 0, 0)
IF Bloc$ <> "" THEN
  CALL SendColorTx(" of ;", 9, 0, 0)
  CALL SendColorTx(Bloc$ + ";", 14, 0, 0)
END IF
CALL SendColorTx(" <y/N>;", 9, 0, 0)
CALL ReadKeyMenu
IF C0978XXX$ = "Y" THEN
  C0BC6XXX$ = RTRIM$(LEFT$(Arra$, 17))
  VColVa% = 1
END IF
RETURN
END SUB

' Award a found gold cache and prompt for amount to keep.
SUB FindGold (Amoun&)
DIM VEXXW&
IF Amoun& = 0 THEN EXIT SUB
CALL SendWrapped("Thou has found" + STR$(Amoun&) + " gold pieces", 14)
IF (C01D0XXX.F94 AND 8) = 0 THEN
  DO
    CALL SendColorTx("Amount to keep (<cr>=All);", 11, 23, 3)
    CALL ReadLineStr(6, "")
    CALL SendColorTx(SPACE$(35), 1, 23, 3)
    VEXXW& = VAL(C0978XXX$)
  LOOP UNTIL Amoun& >= VEXXW& AND VEXXW& >= 0
ELSE
  VEXXW& = Amoun&
END IF
IF C0978XXX$ = "" THEN VEXXW& = Amoun&
CALL SendWrapped(LTRIM$(STR$(VEXXW&)) + " gold collected!", 7)
C01D0XXX.F30 = C01D0XXX.F30 + VEXXW&
IF C01D0XXX.F30 > 9999999 THEN C01D0XXX.F30 = 9999999
END SUB

' Award a found item (gem, potion, torch, key, or gear).
SUB FindLoot (SlotN%, ItemI%)
VCXXX% = SlotN%
SELECT CASE VCXXX%
CASE 0
  EXIT SUB
CASE 100
  Answ$ = "a gem"
CASE 101
  Answ$ = "a potion"
CASE 102
  Answ$ = "a torch"
CASE 103
  Answ$ = "a key"
CASE 104
  Answ$ = "a life potion"
CASE ELSE
  Answ$ = C0918XXX$(VCXXX%)
END SELECT
IF VCXXX% <= 62 THEN
  VNumVa% = 10
  IF C0D7EXXX%(VCXXX%) = 0 THEN VNumVa% = 28
  SELECT CASE C0AFEXXX(VCXXX%)
  CASE "a"
    Answ$ = Answ$ + " " + LCASE$(C0B5EXXX$(2))
  CASE "s"
    Answ$ = "a " + Answ$ + " shield"
  END SELECT
ELSE
  ValueV% = 1
  VNumVa% = 11
END IF
IF ItemI% = 0 THEN
  CALL SendWrapped("Thou find " + Answ$, VNumVa%)
ELSE
  CALL WrapText("Thou find " + Answ$, VNumVa%)
END IF
CALL InitComPort("Does thou wish to keep (Y/n)", 11)
IF C0978XXX$ = "N" THEN EXIT SUB
CALL AdjustInvQt(C01D0XXX.F432, SlotN%, 1)
END SUB

' Find a free [None] slot in ASSASSIN.ABR or allocate a new one.
SUB FreeHitS (RowPo%)
DIM ValidV AS T58
RowPo% = 0
VarNum% = 0
CALL LoadGame
DO WHILE RowPo% < C0D3EXXX% AND VarNum% = 0
  RowPo% = RowPo% + 1
  CALL LoadHitR(RowPo%, ValidV)
  Area$ = ValidV.F0
  IF RTRIM$(Area$) = "[None]" THEN VarNum% = 1
LOOP
IF VarNum% = 0 THEN
  C0D3EXXX% = C0D3EXXX% + 1
  RowPo% = C0D3EXXX%
  CALL SaveGame
END IF
END SUB

' Load town metadata from TOWNS.ABR.
SUB LoadTown (TextSt$, ItemId%, TypeId%, ColPo%, ModeF%)
OPEN C0C0CXXX$ + "towns.abr" FOR BINARY SHARED AS #3
VCXXW% = 0
ItemId% = 0
DO WHILE VCXXW% <= 98 AND ItemId% = 0
  VCXXW% = VCXXW% + 1
  Ansi$ = INPUT$(42, #3)
  IF ModeF% = 3 THEN
    VoteNu% = ASC(MID$(Ansi$, 32, 1))
  ELSE
    VoteNu% = ASC(MID$(Ansi$, 34, 1))
  END IF
  IF ColPo% = (ColPo% AND VoteNu%) THEN
    ItemId% = VAL(MID$(Ansi$, 35, 3))
    TypeId% = VAL(MID$(Ansi$, 38, 3))
    TextSt$ = RTRIM$(LEFT$(Ansi$, 31))
  END IF
LOOP
CLOSE #3
END SUB

' Display a castle's custom banner flag from CASTLES2.ABR.
SUB ShowFlag (CharI%)
DIM VPosNu AS T115
CALL ClearScr
FOR VRowNu% = 1 TO 5
  CALL SendColorTx("▐", 6, VRowNu%, 59)
NEXT
IF CharI% > 0 THEN
  IF C110EX% > 0 THEN
    OPEN C0C0CXXX$ + "ibbs\castles.net" FOR RANDOM LOCK WRITE AS #2
    GET #2, CharI%, VPosNu
    CLOSE #2
  ELSEIF CharI% <= 99 THEN
    OPEN C0C0CXXX$ + "castles2.abr" FOR RANDOM SHARED AS #2
    GET #2, CharI%, VPosNu
    CLOSE #2
  END IF
  Arch$ = VPosNu.F28
  Arch$ = RTRIM$(Arch$)
  VIdxNu% = VPosNu.F38
ELSE
  Arch$ = "*"
  VIdxNu% = 1
END IF
IF VIdxNu% > 7 THEN VIdxNu% = 1
CALL SendColorTx("              ", CSNG(VIdxNu% / 10 + 15), 1, 60)
VCntNu% = LEN(Arch$)
VLenVa% = INT((14 - VCntNu%) / 2)
Boar$ = Arch$
IF VLenVa% > 0 THEN CALL SendColorTx(SPACE$(VLenVa%) + Boar$ + SPACE$(14 - VCntNu% - VLenVa%), CSNG(VIdxNu% / 10 + 15), CSRLIN, 60)
CALL SendColorTx("              ", CSNG(VIdxNu% / 10 + 15), CSRLIN, 60)
CALL SendColorTx("(Flag)", 15, 5, 64)
CALL SendColorTx("", 0, 2, 1)
END SUB

' Load global game counters and ruler state from GAMEDATA.ABR.
SUB LoadGame
C0A9AXXX$ = "gamedata.abr"
OPEN C0C0CXXX$ + C0A9AXXX$ FOR INPUT SHARED AS #12
INPUT #12, C1026X%, AVEXXX$, C0D72XXX%, C111EX%, C1110X%, C0B8CXXX$, C0D3EXXX%
FOR VMinNu% = 1 TO 7
  INPUT #12, C102AX%(VMinNu%)
NEXT
INPUT #12, C101EX%
IF EOF(12) THEN
  C1086X% = 0
ELSE
  INPUT #12, C1086X%
END IF
CLOSE #12
END SUB

' Save global game counters and ruler state to GAMEDATA.ABR.
SUB SaveGame
OPEN C0C0CXXX$ + "gamedata.abr" FOR OUTPUT LOCK READ WRITE AS #12
PRINT #12, C1026X%
PRINT #12, C0BCAXXX$
PRINT #12, C0D72XXX%
PRINT #12, C111EX%
PRINT #12, C1110X%
PRINT #12, C0B8CXXX$
PRINT #12, C0D3EXXX%
FOR VCXXV% = 1 TO 7
  PRINT #12, C102AX%(VCXXV%)
NEXT
PRINT #12, C101EX%
PRINT #12, C1086X%
CLOSE #12
END SUB

' Synchronize castle records with IBBS\CASTLES.NET.
SUB SyncCast (NodeNu%, CharId%, FlagVa%, FlagV%, TownR AS T115)
NodeNu% = 0
IF C1020X% = 0 THEN
  GOSUB L37D3
ELSE
  OPEN C0C0CXXX$ + "\ibbs\castles.net" FOR RANDOM SHARED AS #3
  FOR VCXXU% = 1 TO 99
    IF C0A00XXX$(VCXXU%) <> "" AND VCXXU% <> VAL(C0A32XXX$) AND NodeNu% = 0 THEN
      TownR.F56 = 1
      VRecNu% = 1
      DO WHILE VRecNu% <= 100 AND TownR.F56 <> 0 AND NodeNu% = 0
        VBufVa% = 100 * VCXXU% + VRecNu% - 100
        GET #3, VBufVa%, TownR
        IF TownR.F56 > 0 AND TownR.F56 <= 99 AND TownR.F52 < 3 AND TownR.F56 <> VAL(C0A32XXX$) THEN
          VStrVa% = TownR.F20
          VNumNu% = TownR.F22
          IF FlagVa% = VStrVa% AND FlagV% = VNumNu% THEN
            NodeNu% = 1
            CharId% = VBufVa%
            C110EX% = VCXXU%
            TownR.F24 = 0
          END IF
        END IF
        VRecNu% = VRecNu% + 1
      LOOP
    ELSEIF VCXXU% = VAL(C0A32XXX$) AND NodeNu% = 0 THEN
      GOSUB L37D3
    END IF
  NEXT
  CLOSE #3
END IF
EXIT SUB
L37D3:
IF NodeNu% = 0 THEN
  OPEN C0C0CXXX$ + "castles2.abr" FOR RANDOM SHARED AS #2
  VBufVa% = 0
  NodeNu% = 0
  DO WHILE VBufVa% <= 98 AND NodeNu% = 0
    VBufVa% = VBufVa% + 1
    GET #2, VBufVa%, TownR
    VStrVa% = TownR.F20
    VNumNu% = TownR.F22
    IF FlagVa% = VStrVa% AND FlagV% = VNumNu% AND (TownR.F24 > 0 AND C1026X% >= TownR.F24 OR TownR.F24 = 0 AND TownR.F56 < 100 AND TownR.F56 > 0) AND TownR.F52 < 3 THEN
      NodeNu% = 1
      CharId% = VBufVa%
      C110EX% = 0
    END IF
  LOOP
  CLOSE #2
END IF
RETURN
END SUB

' Update this node's activity record in USERNODE.ABR.
SUB SetNodeS (OptCod%, NameS$, MsgTe$)
DIM Value AS STRING * 30
OPEN C0C0CXXX$ + "usernode.abr" FOR BINARY ACCESS READ AS #9
GET #9, OptCod% * 30 + 1, Value
CLOSE #9
NameS$ = RTRIM$(LEFT$(Value, 17))
MsgTe$ = RTRIM$(RIGHT$(Value, 12))
END SUB

' Append an inter-BBS army command record to ARMYCOM.NET.
SUB AddArmyC (SlotNumVal%, ItemIdxVal%, RowPosNVal%, DataStrVal$, ValueLvVal&, ScoreLvVal&, UnitsLvVal&, IndexLvVa&, AmountLNu&)
DIM VCXXXXXXV AS STRING * 2, Vot AS STRING * 17
CONST Z39CFAXXXX = 1
VCXXXXXXV = DataStrVal$
Vot = C0EAEXXX$(1)
IF SlotNumVal% >= 0 AND SlotNumVal% <= 100 THEN
  AuxValBufId$ = CHR$(SlotNumVal%) + Vot + VCXXXXXXV + MKI$(ItemIdxVal%) + MKI$(RowPosNVal%) + MKL$(ValueLvVal&) + MKL$(ScoreLvVal&) + MKL$(UnitsLvVal&) + MKL$(IndexLvVa&) + MKL$(AmountLNu&)
  OPEN C0C0CXXX$ + "armycom.net" FOR BINARY LOCK WRITE AS #2
  PUT #2, LOF(2) + 1, AuxValBufId$
  CLOSE #2
END IF
END SUB

' Display the Arrow Bridge II help file (AB2.TXT).
SUB ViewHelp
CALL ClearScr
CALL ViewFile(C0C0CXXX$ + "ab2.txt", "", 0, 0)
CALL PausePrompt
END SUB

' Zero-pad a numeric value to a fixed string width.
FUNCTION PadZeroS$ (Text$)
IF C0030XXX.F250 = "" THEN
  PadZeroS$ = STR$(-MinIntValue%(100))
  EXIT FUNCTION
END IF
DIM VarVa&, VecVa&, VerVa&, VoteV&, VPosV&, VRowV AS STRING * 30
CONST Z3C0DA = 1
Area$ = ""
FOR VColV% = 1 TO LEN(Text$) STEP 2
  Area$ = Area$ + MID$(Text$, VColV%, 1)
NEXT
VarVa& = 2376423
FOR VIdxV% = 1 TO LEN(Area$)
  Alia$ = MID$(Area$, VIdxV%, 1)
  FOR VColV% = 1 TO 7
    VLenV% = 2 ^ VColV%
    VMaxV% = (ASC(Alia$ + CHR$(0)) AND VLenV%) \ VLenV%
    VPosV& = (8 AND VarVa&) \ 8 XOR (1073741823 AND VarVa&) \ 1073741823 XOR VMaxV%
    VarVa& = ((VarVa& AND 1073741823) * 2 OR VPosV&) AND 2147483647
  NEXT
  IF VIdxV% = 2 THEN VecVa& = VarVa&
  IF VIdxV% = 6 THEN VerVa& = VarVa&
  IF VIdxV% = 9 THEN VoteV& = VarVa&
NEXT
Alia$ = LTRIM$(STR$(VarVa&))
VRowV = STRING$(10 - LEN(Alia$), "0") + Alia$ + CHR$(VecVa& MOD 26 + 97) + CHR$(VerVa& MOD 26 + 97) + CHR$(VoteV& MOD 26 + 97)
PadZeroS$ = VRowV
END FUNCTION

' Compute the registration verification hash for the BBS.
FUNCTION RegHashS$ (Name$)
DIM VEXX&, VMinV&, VRecV&, VBufV&, Vot&, VStrV AS STRING * 30
CONST Z3EB2A = 1
AmtV$ = ""
FOR Valid% = 2 TO LEN(Name$) STEP 2
  AmtV$ = AmtV$ + MID$(Name$, Valid%, 1)
NEXT
VEXX& = 121423
FOR VarNu% = 1 TO LEN(AmtV$)
  Attr$ = MID$(AmtV$, VarNu%, 1)
  FOR Valid% = 1 TO 7
    VecNu% = 2 ^ Valid%
    VerV% = (ASC(Attr$ + CHR$(0)) AND VecNu%) \ VecNu%
    Vot& = (8 AND VEXX&) \ 8 XOR (1073741823 AND VEXX&) \ 1073741823 XOR VerV%
    VEXX& = ((VEXX& AND 1073741823) * 2 OR Vot&) AND 2147483647
  NEXT
  IF VarNu% = 2 THEN VMinV& = VEXX&
  IF VarNu% = 4 THEN VRecV& = VEXX&
  IF VarNu% = 8 THEN VBufV& = VEXX&
NEXT
Attr$ = LTRIM$(STR$(VEXX&))
VStrV = STRING$(10 - LEN(Attr$), "0") + Attr$ + CHR$(VMinV& MOD 26 + 97) + CHR$(VRecV& MOD 26 + 97) + CHR$(VBufV& MOD 26 + 97)
RegHashS$ = VStrV
END FUNCTION

' Write a single tile character into the loaded map grid.
SUB SetMapCh (Slot%, Item%)
VCXX% = Slot%
IF Slot% < 1 THEN VCXX% = Slot% + Item%
IF Slot% > Item% THEN VCXX% = Slot% - Item%
Slot% = VCXX%
END SUB

' Read a single tile character from the loaded map grid.
FUNCTION GetMapCh$ (RowP%, ColP%)
VCXW% = RowP%
VEXW% = ColP%
CALL SetMapCh(VCXW%, C0E1CXXX%)
CALL SetMapCh(VEXW%, C0E1CXXX%)
VPo% = RowP% - C1116X% + C0E1EXXX% / 2
IF VPo% > C0E1EXXX% THEN VPo% = VPo% - C0E1CXXX%
IF VPo% < 0 THEN VPo% = VPo% + C0E1CXXX%
VRo% = ColP% - C111CX% + C0E1EXXX% / 2
IF VRo% > C0E1EXXX% THEN VRo% = VRo% - C0E1CXXX%
IF VRo% < 0 THEN VRo% = VRo% + C0E1CXXX%
IF VRo% > 80 OR VRo% < 1 OR VPo% > 80 OR VPo% < 1 THEN
  GetMapCh$ = CHR$(4)
ELSE
  GetMapCh$ = MID$(C0B90XXX(VRo%), VPo%, 1)
END IF
END FUNCTION

' Clear the screen and display a centered -*) Title (*- banner.
SUB ShowHdrS (MsgT$)
CALL ClearScr
CALL SendColorTx("-*) " + MsgT$ + " (*-", 11.1, 1, 1)
CALL SendColorTx("", 0, 0, 0)
END SUB

' Test map tile passability and terrain flags at (X, Y).
FUNCTION CheckTil% (Slo%, Mode%, Node%)
DIM VEXV!
SELECT CASE Mode%
CASE 1
  VEXV! = 1.4
CASE 2
  VEXV! = .8
CASE 3
  VEXV! = .6
CASE ELSE
  VEXV! = 1
END SELECT
VRo% = INT(1.127 ^ (Slo% - 1) * 40 * VEXV!)
IF (Node% AND 8) > 0 THEN
  CheckTil% = VRo% \ 2
ELSE
  CheckTil% = VRo%
END IF
END FUNCTION

' Word-wrap and output a long string with ANSI color handling.
SUB WrapText (Path$, Char%) STATIC
'$STATIC
DIM G1406$(9), G142E%(9)
G1442% = 5
IF (Char% AND 32) > 0 THEN
  G1444% = 0
  Char% = Char% AND 223
END IF
IF Path$ <> "" THEN
  G1444% = G1444% + 1
  G1406$(G1444%) = Path$
  G142E%(G1444%) = Char%
END IF
CONST Z44C4A = 1
IF G1444% > G1442% THEN
  FOR G1448% = 1 TO G1442%
    G1406$(G1448%) = G1406$(G1444% - G1442% + G1448%)
    G142E%(G1448%) = G142E%(G1444% - G1442% + G1448%)
  NEXT
  G1444% = G1442%
END IF
FOR G1448% = 1 TO G1442%
  IF G1448% <= G1444% THEN
    IF LEN(G1406$(G1448%)) < 36 THEN
      G144C$ = G1406$(G1448%) + SPACE$(36 - LEN(G1406$(G1448%)))
    ELSE
      G144C$ = LEFT$(G1406$(G1448%), 36)
    END IF
    CALL SendColorTx(">;", 7, G1448% + 16, 2)
    G145C% = G142E%(G1448%)
    G145E$ = ""
    G1462% = 1
    DO WHILE LEN(G144C$) >= G1462%
      G1464$ = MID$(G144C$, G1462%, 1)
      G1462% = G1462% + 1
      IF G1464$ = "~" THEN
        IF G145E$ <> "" THEN CALL SendColorTx(G145E$ + ";", CSNG(G145C%), 80, 0)
        G145E$ = ""
        G145C% = VAL(MID$(G144C$, G1462%, 2))
        G1462% = G1462% + 2
      ELSE
        G145E$ = G145E$ + G1464$
      END IF
    LOOP
    IF G145E$ <> "" THEN CALL SendColorTx(G145E$, CSNG(G145C%), 80, 0)
  ELSE
    CALL SendColorTx(SPACE$(37), 0, G1448% + 16, 2)
  END IF
NEXT
END SUB

' Convert a date string to a monotonic month count.
FUNCTION DateMnth& (Code$)
IF LEN(Code$) = 10 THEN
  VCXV% = VAL(LEFT$(Code$, 2)) + (VAL(RIGHT$(Code$, 4)) * 12 - 23964)
ELSE
  VCXV% = 0
END IF
DateMnth& = VCXV%
END FUNCTION
CONST Z483CA = 1

' Compute elapsed days between two game dates.
FUNCTION CalcDays&
CalcDays& = C01D0XXX.F38 + C01D0XXX.F42 + C01D0XXX.F46 + C01D0XXX.F54
END FUNCTION
CONST Z487AA = 1

' Read an adventure statistic from ADVSTATS.ABR.
FUNCTION ReadStat% (Flag%, OptC%)
DIM VCXU AS STRING * 1
IF Flag% > 0 AND OptC% > 0 THEN
  OPEN C0C0CXXX$ + "advstats.abr" FOR BINARY SHARED AS #2
  GET #2, Flag% * 100 + OptC% - 100, VCXU
  CLOSE
  VEXU% = ASC(VCXU)
ELSE
  VEXU% = 1
END IF
IF VEXU% < 0 OR VEXU% > 4 THEN VEXU% = 1
ReadStat% = VEXU%
END FUNCTION

' Display the standard insufficient-funds error message.
SUB NoFundsM
CALL SendColorTx("Insufficent funds", 28, 0, 0)
CALL PausePrompt
END SUB

' Read a packed 16-bit item quantity from an inventory string.
FUNCTION GetInvQt% (Prom$, MapP%)
IF MapP% > 0 AND MapP% < 250 THEN
  GetInvQt% = CVI(MID$(Prom$, MapP% * 2 - 1, 2))
ELSE
  GetInvQt% = 0
END IF
END FUNCTION

' Display daily, regional, or inter-BBS news and noticeboards.
SUB ViewNews (MaxL%, ArgV%)
ON ERROR GOTO L0030X
Bas$ = "notices"
IF MaxL% = 1 THEN Bas$ = "daily"
IF MaxL% = 2 THEN
  Bas$ = "dailyall"
END IF
Bas$ = C0C0CXXX$ + "maps\" + Bas$ + "." + LTRIM$(STR$(ArgV%))
VColValBuf! = 7
VIdxValBuf% = 2
C0DACXXX% = 1
OPEN "I", #2, Bas$
IF C0DACXXX% = 1 THEN
  CALL ClearScr
  IF MaxL% = 2 THEN
    CALL ShowHdrS("Recent News")
  ELSEIF MaxL% = 1 THEN
    CALL SendColorTx("The following happened while thou slept:", 11, 0, 0)
    CALL SendColorTx("", 0, 0, 0)
  ELSEIF MaxL% = 0 THEN
    CALL SendColorTx("Thou have messages on the noticeboard, read them? (Y/n);", 11, 1, 1)
    CALL ReadKeyMenu
    IF C0978XXX$ = "N" THEN
      CLOSE #2
      EXIT SUB
    END IF
    CALL ShowHdrS("Noticeboard")
  END IF
  VIdxValBuf% = 3
  VColValBuf! = 7
  DO WHILE NOT EOF(2)
    AlignValBu1$ = INPUT$(1, #2)
    IF AlignValBu1$ = "~" THEN
      BuffValBufI$ = INPUT$(2, #2)
      VMaxValBu1% = VAL(BuffValBufI$)
      IF VMaxValBu1% < 1 OR VMaxValBu1% > 31 THEN
        CALL SendColorTx(AlignValBu1$ + BuffValBufI$ + ";", VColValBuf!, 0, 0)
      ELSE
        VColValBuf! = VMaxValBu1%
      END IF
    ELSE
      IF CHR$(13) = AlignValBu1$ THEN
        CALL SendColorTx("", VColValBuf!, 0, 0)
        VIdxValBuf% = VIdxValBuf% + 1
      ELSE
        CALL SendColorTx(AlignValBu1$ + ";", VColValBuf!, 0, 0)
      END IF
    END IF
    IF VIdxValBuf% = 22 THEN
      CALL PausePrompt
      CALL SendColorTx("", 0, 0, 0)
      VIdxValBuf% = 1
    END IF
  LOOP
  IF VIdxValBuf% <> 22 THEN CALL PausePrompt
  CLOSE #2
  IF MaxL% = 0 THEN
    CALL ClearScr
    CALL SendColorTx("Delete these messages? (Y/n);", 11, 1, 1)
    CALL ReadKeyMenu
    IF C0978XXX$ <> "N" THEN
      KILL Bas$
    END IF
  ELSEIF MaxL% = 1 THEN
    KILL Bas$
  END IF
END IF
C0DACXXX% = 0
ON ERROR GOTO 0
END SUB

' Display a character's health condition (Healthy/Diseased/Cursed/Poisoned).
SUB ShowCond (SlotNumNum%, ItemIdxNum%, MsgTextVa$, ColPosNVa%)
MsgTextVa$ = "Healthy  "
ColPosNVa% = 7
IF (ItemIdxNum% AND 8) = 8 THEN MsgTextVa$ = "Diseased ": ColPosNVa% = 14
IF (ItemIdxNum% AND 16) = 16 THEN MsgTextVa$ = "Cursed   ": ColPosNVa% = 11
IF (ItemIdxNum% AND 1) = 1 THEN MsgTextVa$ = "Poisoned ": ColPosNVa% = 10
IF (ItemIdxNum% AND 2) = 2 THEN MsgTextVa$ = "Sleeping ": ColPosNVa% = 13
IF (ItemIdxNum% AND 4) = 4 THEN MsgTextVa$ = "Paralysed": ColPosNVa% = 9
IF SlotNumNum% <= 15 THEN MsgTextVa$ = "Critical ": ColPosNVa% = 28
IF SlotNumNum% < 1 THEN MsgTextVa$ = "D E A D  ": ColPosNVa% = 8
END SUB

' Post a multi-line encrypted inter-BBS message to NOTICES.NET.
SUB PostNetM (TextStrVal$(), P12XXXXXXV$, P10XXXXXXV%, P8XXXXXXV$, P6XXXXXXS%)
BVEXXXXXXX$ = C0C0CXXX$ + "notices.net"
ChatValBu$ = P8XXXXXXV$
IF P8XXXXXXV$ <> "" THEN ChatValBu$ = "~07 From : ~14" + P8XXXXXXV$ + "~07 of ~12" + C0A00XXX$(VAL(C0A32XXX$))
C0978XXX$ = DATE$
CALL FormatDateS
C0978XXX$ = "[" + C0978XXX$ + "]"
OPEN BVEXXXXXXX$ FOR BINARY LOCK READ AS #2
Atta$ = CHR$(200) + CHR$(P6XXXXXXS%) + P12XXXXXXV$ + CHR$(200)
ArgN$ = "~09" + C0978XXX$ + ChatValBu$ + CHR$(13) + "~12Inter-BBS Message" + CHR$(13)
Boun$ = LTRIM$(STR$(P10XXXXXXV%))
IF LEN(Boun$) = 1 THEN Boun$ = "0" + Boun$
ArgN$ = ArgN$ + "~" + Boun$
FOR VNumVal% = 1 TO 20
  IF TextStrVal$(VNumVal%) <> "" THEN
    CacheVal$ = TextStrVal$(VNumVal%)
    IF LEN(CacheVal$) > 79 THEN CacheVal$ = LEFT$(CacheVal$, 79)
    ArgN$ = ArgN$ + CacheVal$ + CHR$(13)
  END IF
NEXT
Atta$ = Atta$ + NetEncrypt$(ArgN$, VAL(C0A32XXX$)) + CHR$(201)
PUT #2, LOF(2) + 1, Atta$
CLOSE #2
END SUB

' Post a multi-line notice to a regional MAPS\NOTICES file.
SUB PostNote (TextStr$(), P10XXXX%, P8XXXX%, P6XXXX$)
DIM VCXXXX AS STRING * 2
SELECT CASE P10XXXX%
CASE 1 TO 99
  ValidVa% = P10XXXX%
  GOSUB L5392XXXX
CASE 100
  FOR ValidVa% = 1 TO C1026X%
    IF LEFT$(C0BD2XXX(ValidVa%), 1) <> "#" THEN
      GOSUB L5392XXXX
    END IF
  NEXT
END SELECT
EXIT SUB
L5392XXXX:
AccumVal$ = C0C0CXXX$ + "maps\notices." + LTRIM$(STR$(ValidVa%))
BlockVal$ = P6XXXX$
IF P6XXXX$ <> "" THEN BlockVal$ = "~07 From : ~12" + P6XXXX$
C0978XXX$ = DATE$
CALL FormatDateS
C0978XXX$ = "[" + C0978XXX$ + "]"
AccumNum$ = "~09" + C0978XXX$ + BlockVal$
OPEN AccumVal$ FOR APPEND LOCK READ AS #2
PRINT #2, AccumNum$; CHR$(13);
IF P10XXXX% = 100 THEN
  PRINT #2, "~11Message to All"; CHR$(13);
ELSE
  PRINT #2, "~10Private Message"; CHR$(13);
END IF
VCXXXX = LTRIM$(STR$(P8XXXX%))
IF 2 = 1 THEN VCXXXX = "0" + VCXXXX
PRINT #2, "~"; VCXXXX;
FOR VoteVal% = 1 TO 20
  IF TextStr$(VoteVal%) <> "" THEN
    BlockNum$ = TextStr$(VoteVal%)
    IF LEN(BlockNum$) > 79 THEN BlockNum$ = LEFT$(BlockNum$, 79)
    PRINT #2, BlockNum$; CHR$(13);
  END IF
NEXT
CLOSE #2
RETURN
END SUB

' Append a dated single-line notice to a daily or regional log.
SUB AreaNote (NameStr$, ItemIdx%, RowPosN%, DataSt$, MapPos%)
SELECT CASE MapPos%
CASE 1
  C0A9AXXX$ = "daily"
CASE ELSE
  C0A9AXXX$ = "notices"
END SELECT
SELECT CASE ItemIdx%
CASE 1 TO 99
  VRowVal% = ItemIdx%
  GOSUB L5704X
CASE 100
  FOR VRowVal% = 1 TO C1026X%
    IF LEFT$(C0BD2XXX(VRowVal%), 1) <> "#" THEN
      GOSUB L5704X
    END IF
  NEXT
END SELECT
EXIT SUB
L5704X:
BlockIdx$ = C0C0CXXX$ + "maps\" + C0A9AXXX$ + "." + LTRIM$(STR$(VRowVal%))
CheckVal$ = DataSt$
IF DataSt$ <> "" THEN CheckVal$ = "~07" + " From : ~12" + DataSt$
C0978XXX$ = DATE$
CALL FormatDateS
C0978XXX$ = "[" + C0978XXX$ + "]"
Active$ = "~09" + C0978XXX$ + CheckVal$
OPEN BlockIdx$ FOR APPEND LOCK READ AS #8
PRINT #8, Active$; CHR$(13);
BuffVa$ = LTRIM$(STR$(RowPosN%))
IF LEN(BuffVa$) < 2 THEN BuffVa$ = "0" + BuffVa$
PRINT #8, "~" + BuffVa$;
CardVa$ = NameStr$
PRINT #8, CardVa$; CHR$(13);
CLOSE #8
RETURN
END SUB

' Append a timestamped line to a game .LOG file.
SUB WriteLog (Titl$, File$)
OPEN C0C0CXXX$ + File$ + ".log" FOR APPEND AS #13
PRINT #13, Titl$
CLOSE #13
END SUB

' Queue an inter-BBS gold transfer in GOLD.NET.
SUB SendGold (TextS$, DataS$, Coun&, Para%)
OPEN C0C0CXXX$ + "gold.net" FOR APPEND LOCK READ WRITE AS #6
PRINT #6, TextS$
PRINT #6, DataS$
PRINT #6, STR$(Coun&)
PRINT #6, STR$(Para%)
CLOSE #6
END SUB

' Send an audible bell character to the terminal.
SUB SendBeep (BufT$)
OPEN C0C0CXXX$ + BufT$ FOR INPUT SHARED AS #2
DO WHILE NOT EOF(2)
  LINE INPUT #2, AVEXX$
  CALL StdOutLn(AVEXX$)
  C0C10XXX$ = AVEXX$ + CHR$(13) + CHR$(10)
  CALL Transmit(C0C10XXX$)
LOOP
CLOSE #2
END SUB

' Display a numbered list of menu entries.
SUB ListMenu
DIM VMinN AS STRING * 5, VRecN AS STRING * 8
CONST Z5AA3A = 1
CALL ClearScr
CALL SendColorTx("ITEM   NAME                QTY  MASS    ITEM   NAME                QTY  MASS  ", 15.4, 1, 1)
CALL SendColorTx(C0982XXX, 2, 2, 1)
VBufN% = 0
FOR VStrN% = 1 TO 62
  IF GetInvQt%(C01D0XXX.F432, VStrN%) > 0 THEN
    VMinN = STR$(GetInvQt%(C01D0XXX.F432, VStrN%))
    AreaVa$ = STR$(VStrN%) + ". "
    IF VStrN% < 10 THEN AreaVa$ = " " + AreaVa$
    AreaVa$ = AreaVa$ + "  "
    VRecN = STR$(GetInvQt%(C01D0XXX.F432, VStrN%) * C0D7EXXX%(VStrN%))
    VBufN% = VBufN% + 1
    Batch$ = AreaVa$ + C0918XXX$(VStrN%) + SPACE$(20 - LEN(C0918XXX$(VStrN%))) + VMinN + VRecN
    IF VBufN% / 2 <> INT(VBufN% / 2) THEN
      Batch$ = Batch$ + ";"
    END IF
    CALL SendColorTx(Batch$, 15, 0, 0)
  END IF
NEXT
IF VBufN% / 2 <> INT(VBufN% / 2) THEN CALL SendColorTx("", 0, 0, 0)
CALL SendColorTx(C0982XXX, 2, 0, 0)
END SUB

' Paginated text/ANSI file viewer with Continue (Y/n) prompt.
SUB ViewFile (PathS$, LineS$, Par1%, Par2%)
CONST Z5EB6A = 1
VEXT! = 7
C0A9AXXX$ = PathS$
C0DACXXX% = 1
OPEN PathS$ FOR INPUT SHARED AS #3
IF C0DACXXX% = 1 THEN
  IF LineS$ <> "" THEN
    VarId% = 0
    BufV$ = LTRIM$(STR$(Par1%))
    IF LEN(BufV$) = 1 THEN BufV$ = "0" + BufV$
    DO WHILE NOT EOF(3) AND VarId% <> 1
      LINE INPUT #3, Army$
      IF LCASE$(MID$(Army$, 2, LEN(LineS$) + 2)) = BufV$ + LCASE$(LineS$) THEN VarId% = 1
    LOOP
  END IF
  IF LineS$ <> "" AND VarId% = 0 THEN
    CALL SendColorTx("no information", 12, 0, 0)
  ELSE
    VerNu% = 0
    VoteN% = 1
    DO WHILE NOT EOF(3) AND Par2% < 99
      IF VerNu% > 0 OR LineS$ = "" THEN LINE INPUT #3, Army$
      VerNu% = 1
      DO WHILE LEN(Army$) >= VerNu%
        Byte$ = MID$(Army$, VerNu%, 1)
        VerNu% = VerNu% + 1
        IF Byte$ = "~" THEN
          IF Cell$ <> "" AND Par2% < 99 THEN CALL SendColorTx(Cell$ + ";", VEXT!, 80, 0)
          Cell$ = ""
          VEXT! = VAL(MID$(Army$, VerNu%, 2))
          IF VEXT! < 1 OR VEXT! > 31 THEN VEXT! = 7
          VerNu% = VerNu% + 2
          IF LineS$ <> "" AND Par1% = VEXT! AND VoteN% = 0 THEN
            Par2% = 99
          END IF
        ELSE
          Cell$ = Cell$ + Byte$
        END IF
      LOOP
      IF Par2% < 99 THEN CALL SendColorTx(Cell$, VEXT!, 80, 0)
      Cell$ = ""
      Par2% = Par2% + 1
      IF Par2% = 23 THEN
        CALL SendColorTx("Continue (Y/n);", 13, 0, 0)
        CALL WaitKeyChar
        Par2% = 0
        IF C0978XXX$ = "N" THEN Par2% = 99
        CALL ClearEol(14)
      END IF
      VoteN% = 0
    LOOP
  END IF
  CLOSE #3
END IF
C0DACXXX% = 0
END SUB

' Display the News & Rumors menu (Recent News, List of Deaths).
SUB NewsMenu (Par3$)
DIM VEXS!
SELECT CASE Par3$
CASE "daily"
  Atta$ = "Recent News"
CASE "death"
  Atta$ = "List of Deaths"
CASE ELSE
  Atta$ = "Castle Events"
END SELECT
CALL ShowHdrS(Atta$)
VEXS! = 7
CALL ViewFile(C0C0CXXX$ + Par3$ + ".log", "", 0, 2)
CALL PausePrompt
END SUB

' List local and inter-BBS adventurers from PLAYERS.ABR and NET.PLR.
SUB ListAdvs (Par4%)
DIM VColN AS STRING * 10, PADFFE8 AS STRING * 4, VIdxN&, VCntV AS STRING * 64
CONST Z6433A = 1
CONST Z6433B = 1
VLenN% = 20
VMaxN% = 0
OPEN C0C0CXXX$ + "players.abr" FOR RANDOM LOCK WRITE AS #2 LEN = 1000
FOR VMinI% = 1 TO C1026X%
  IF VLenN% = 20 THEN
    IF C1020X% = 1 AND Par4% = 1 THEN
      CALL ShowHdrS(C0A00XXX$(VAL(C0A32XXX$)) + " Adventurers")
    ELSE
      CALL ShowHdrS("Adventurer List")
    END IF
    CALL SendColorTx(C0982XXX, 2, 2, 1)
    CALL SendColorTx("CHARACTER        LV TYPE   CHARACTER        LV TYPE   CHARACTER        LV TYPE", 10, 3, 1)
    CALL SendColorTx(C0982XXX, 2, 4, 1)
    VLenN% = 0
  END IF
  IF LEFT$(C0BD2XXX(VMinI%), 1) <> "#" THEN
    GET #2, VMinI%, C0574XXX
    VMaxN% = VMaxN% + 1
    GOSUB L6C7C
  END IF
NEXT
CALL SendColorTx(C0982XXX, 2, 0, 0)
CLOSE #2
IF C1020X% = 0 OR Par4% = 0 THEN GOTO L6C79
GOSUB L6E2E
IF VMinI% = 100 THEN EXIT SUB
VMinI% = 1
OPEN C0C0CXXX$ + "net.plr" FOR BINARY SHARED AS #4
DO WHILE VMinI% <= 99
  VLenN% = 20
  VMaxN% = 0
  VIdxN& = VMinI% - 1
  VIdxN& = VIdxN& * 6400
  GET #4, VIdxN& + 1, VColN
  IF DateMnth&(VColN) >= DateMnth&(DATE$) - 1 AND VMinI% <> VAL(C0A32XXX$) AND C0A00XXX$(VMinI%) <> "" THEN
    VCntV = SPACE$(64)
    VRecI% = 1
    GET #4, VRecI% * 64 - 64 + VIdxN& + 11, VCntV
    DO WHILE ASC(VCntV + CHR$(0)) <> 0 AND VBufI% = 0
      IF VLenN% = 20 THEN
        CALL ShowHdrS(C0A00XXX$(VMinI%) + " Players")
        C0978XXX$ = VColN
        CALL FormatDateS
        CALL SendColorTx(C0978XXX$, 5, 1, 68)
        CALL SendColorTx(C0982XXX, 2, 2, 1)
        CALL SendColorTx("CHARACTER        LV TYPE   CHARACTER        LV TYPE   CHARACTER        LV TYPE", 10, 3, 1)
        CALL SendColorTx(C0982XXX, 2, 4, 1)
        VLenN% = 0
      END IF
      C0574XXX.F200 = RTRIM$(LEFT$(VCntV, 17))
      IF LEFT$(C0574XXX.F200, 1) <> "#" THEN
        C0574XXX.F217 = ASC(MID$(VCntV, 18, 1))
        C0574XXX.F219 = ASC(MID$(VCntV, 23, 1))
        IF C0574XXX.F219 > 6 THEN C0574XXX.F219 = 1
        VMaxN% = VMaxN% + 1
        GOSUB L6C7C
      END IF
      VRecI% = VRecI% + 1
      GET #4, VRecI% * 64 - 64 + VIdxN& + 11, VCntV
    LOOP
    IF VRecI% > 1 THEN
      CALL SendColorTx(C0982XXX, 2, 0, 0)
      GOSUB L6E2E
    END IF
  END IF
  VMinI% = VMinI% + 1
LOOP
CLOSE #4
L6C79:
EXIT SUB
L6C7C:
VStrI% = (VMaxN% - 1) MOD 3
VNumV% = 27 * VStrI% + 1
VarSt% = (VMaxN% - 1) \ 3 + 5
VarRe% = 15
IF Par4% = 3 AND C0574XXX.F217 + 4 < C0E24XXX%(1) THEN VarRe% = 7
CALL SendColorTx(C0574XXX.F200, CSNG(VarRe%), VarSt%, VNumV%)
CALL SendColorTx(STR$(C0574XXX.F217), 3, VarSt%, VNumV% + 16)
VarV% = C0574XXX.F219
IF VarV% < 0 OR VarV% > 6 THEN VarV% = 1
CALL SendColorTx(LEFT$(C01A2XXX$(VarV%), 3), 4, VarSt%, VNumV% + 20)
RETURN
L6E2E:
CALL SendColorTx("Continue (Y/n);", 13, 0, 0)
CALL WaitKeyChar
IF C0978XXX$ = "N" THEN VMinI% = 100
CALL SendColorTx("", 0, 0, 0)
RETURN
END SUB

' Return the combined total of active army units.
FUNCTION SumUnits&
SumUnits& = C0E24XXX%(1) ^ 1.4 * 4 + 3 + CalcDays& * 2
END FUNCTION

' Display the full character status sheet (Name, Level, Gold, gear).
SUB CharStat
FOR VCXT% = 1 TO 4
  IF ASC(C0EAEXXX$(VCXT%) + CHR$(0)) <> 0 THEN
    CALL ClearScr
    CALL DrawBarS
    CALL SendColorTx(C0982XXX, 2, 0, 0)
    CALL SendColorTx("Name         : ;", 7, 0, 0)
    CALL SendColorTx(C0EAEXXX$(VCXT%) + ";", 15.4, 0, 0)
    CALL SendColorTx("Type         : " + C01A2XXX$(C0F0AXXX%(VCXT%)), 15, CSRLIN, 40)
    CALL SendColorTx(C0982XXX, 2, 0, 0)
    CALL SendColorTx("Level        :" + STR$(C0E24XXX%(VCXT%)) + ";", 15, 4, 1)
    CALL SendColorTx("Experience   :" + STR$(C0F38XXX&(VCXT%)), 0, 4, 40)
    CALL LookupItems(C0F66XXX%(VCXT%), C0F94X%(VCXT%), C0FC2X%(VCXT%), C0FF0X%(VCXT%), BitV$, VerId%, Alig$, VerId%, Body$, VerId%, Bank$, VerId%)
    CALL SendColorTx("Weapon       : " + BitV$, 0, 6, 1)
    IF VCXT% = 1 THEN
      CALL SendColorTx("Alignment    :" + STR$(C01D0XXX.F92), 0, 6, 40)
      CALL SendColorTx("Gold         :" + STR$(C01D0XXX.F30), 14, 7, 40)
    END IF
    CALL SendColorTx("Projectile   : " + Bank$, 15, 7, 1)
    AVAE$ = RTRIM$(C0B5EXXX$(2))
    AVAE$ = AVAE$ + SPACE$(13 - LEN(AVAE$)) + ": "
    CALL SendColorTx(AVAE$ + Alig$, 0, 8, 1)
    CALL SendColorTx("Shield       : " + Body$, 0, 9, 1)
    CALL SendColorTx(C0982XXX, 2, 0, 0)
    CALL PausePrompt
  END IF
NEXT
IF CalcDays& > 0 THEN
  CALL ClearScr
  CALL SendColorTx(C0982XXX, 2, 0, 0)
  CALL SendColorTx("ARMY - ", 15, 0, 0)
  CALL SendColorTx(C0982XXX, 2, 0, 0)
  CALL SendColorTx("Guards       :" + STR$(C01D0XXX.F38), 15, 0, 0)
  CALL SendColorTx("Knights      :" + STR$(C01D0XXX.F42), 15, 0, 0)
  CALL SendColorTx("Bowmen       :" + STR$(C01D0XXX.F46), 15, 0, 0)
  CALL SendColorTx("Catapults    :" + STR$(C01D0XXX.F50), 15, 0, 0)
  CALL SendColorTx(C0982XXX, 2, 0, 0)
  CALL PausePrompt
END IF
CALL ListMenu
CALL PausePrompt
VerId% = C108EX%
VCol% = 0
CALL LoadGame
FOR VCXT% = 1 TO 7
  IF C102AX%(VCXT%) = VerId% THEN VCol% = 1
NEXT
IF VCol% = 1 OR 17 > 0 AND C01D0XXX.F94 OR C01D0XXX.F134 > 0 OR GetInvQt%(C01D0XXX.F432, 104) > 0 THEN
  CALL ClearScr
  CALL SendColorTx(C0982XXX, 2, 0, 0)
  CALL SendColorTx("SPECIAL ITEMS", 15, 0, 0)
  CALL SendColorTx(C0982XXX, 2, 0, 0)
  FOR VCXT% = 1 TO 7
    IF C102AX%(VCXT%) = VerId% THEN CALL SendColorTx("Orb Fragment" + STR$(VCXT%), 14, 0, 0)
  NEXT
  IF C01D0XXX.F94 AND 1 THEN CALL SendColorTx("Sextant", 10, 0, 0)
  IF C01D0XXX.F94 AND 16 THEN CALL SendColorTx("Mule", 11, 0, 0)
  IF C01D0XXX.F134 > 0 THEN CALL SendColorTx(LTRIM$(STR$(C01D0XXX.F134)) + " Skull Keys", 9, 0, 0)
  IF GetInvQt%(C01D0XXX.F432, 104) > 0 THEN CALL SendColorTx(LTRIM$(STR$(GetInvQt%(C01D0XXX.F432, 104))) + " Life Potions", 13, 0, 0)
  CALL SendColorTx(C0982XXX, 2, 0, 0)
  CALL PausePrompt
END IF
CALL ClearScr
CALL SendColorTx(C0982XXX, 2, 0, 0)
CALL SendColorTx("RUNES", 15, 0, 0)
FOR VCXT% = 1 TO 9
  VIdx% = 8
  IF C01D0XXX.F98 AND 2 ^ (VCXT% - 1) THEN VIdx% = C1096X!(VCXT%)
  CALL SendColorTx(C0C1CXXX(VCXT%), CSNG(VIdx%), 2, 3 * VCXT% + 10)
NEXT
IF C01D0XXX.F98 AND 2 ^ 9 THEN CALL SendColorTx("O", 21, 2, 50)
CALL SendColorTx(C0982XXX, 2, 0, 0)
CALL PausePrompt
CALL ClearScr
END SUB

' Draw the row-25 local sysop status bar.
SUB DrawBarS
DIM VEXR!
C1102X! = TIMER - C10FAX!
IF C1102X! <= 0 THEN C1102X! = C1102X! + 8.64D+04
C1102X! = INT(C1102X! / 60)
C1108X! = C10FEX! - C1102X!
VCntN% = C0030XXX.F338
IF C110CX% < 0 THEN C110CX% = 0
VEXR! = VCntN% - C110CX%
VEXR! = VEXR! * 16
VEXR! = VEXR! / VCntN%
VLenI% = 0
FOR VMaxI% = 1 TO 6
  VLenI% = VLenI% + VAL(C0CE0XXX$(VMaxI%))
  IF VLenI% > VEXR! THEN
    C0CDCXXX$ = RIGHT$(C0CE0XXX$(VMaxI%), LEN(C0CE0XXX$(VMaxI%)) - 1)
    EXIT FOR
  END IF
NEXT
CONST Z8254A = 1
VMinS% = POS(0)
VRecS% = CSRLIN
COLOR 0, 7
LOCATE 25, 2
PRINT RTRIM$(C0C08XXX$);
PRINT " │ Char: "; RTRIM$(C0BCAXXX$);
LOCATE 25, 53
PRINT "│"; C1108X!; "mins  ";
LOCATE 25, 64
PRINT "│ Baud :"; C112CX&;
COLOR C1120X!, C0E16XXX%
LOCATE VRecS%, VMinS%
END SUB
CONST Z8362AXXXXXX = 1

' Dispatch an army for battle or inter-castle troop transfer.
SUB SendArmy (AmountLId&, TotalLvNu&, CountLvVa&, GoldAmtN&, ModeFlgV%)
DIM VCXXXXXW%
IF VBufValBu& = 1 THEN
  CALL ShowHdrS("SEND ARMY TO BATTLE")
ELSE
  CALL ShowHdrS("ARMY TRANSFER")
END IF
CALL SendColorTx("                PERSONAL ARMY            DEPLOYED ARMY", 13, 3, 1)
CALL SendColorTx("Guards", 7, 5, 1)
CALL SendColorTx("Knights", 7, 0, 0)
CALL SendColorTx("Bowmen", 7, 0, 0)
CALL SendColorTx("Catapults", 7, 0, 0)
CALL SendColorTx("Hit <F> to finish", 9, 10, 1)
CALL SendColorTx("<7> <== Transferx100 ==> <9>", 11, 10, 20)
CALL SendColorTx("<4> <== Transferx10  ==> <6>", 11, 11, 20)
CALL SendColorTx("<1> <== Transferx1   ==> <3>", 11, 12, 20)
CALL SendColorTx("<0> <== Transfer ALL ==> <.>", 10, 13, 20)
VStrValBu& = 0
C0978XXX$ = ""
DO WHILE C0978XXX$ <> "F"
  VNumValBu& = VAL(C0978XXX$)
  IF C0978XXX$ = "." THEN VNumValBu& = 10
  IF C0978XXX$ = "0" THEN VNumValBu& = 11
  ValueValB& = 1
  IF VNumValBu& = 4 OR VNumValBu& = 6 THEN ValueValB& = 10: VNumValBu& = VNumValBu& - 3
  IF VNumValBu& = 7 OR VNumValBu& = 9 THEN ValueValB& = 100: VNumValBu& = VNumValBu& - 6
  SELECT CASE VNumValBu&
  CASE 11
    C01D0XXX.F38 = AmountLId& + C01D0XXX.F38
    AmountLId& = 0
    C01D0XXX.F42 = TotalLvNu& + C01D0XXX.F42
    TotalLvNu& = 0
    C01D0XXX.F46 = CountLvVa& + C01D0XXX.F46
    CountLvVa& = 0
    C01D0XXX.F50 = GoldAmtN& + C01D0XXX.F50
    GoldAmtN& = 0
  CASE 10
    AmountLId& = C01D0XXX.F38 + AmountLId&
    C01D0XXX.F38 = 0
    TotalLvNu& = C01D0XXX.F42 + TotalLvNu&
    C01D0XXX.F42 = 0
    CountLvVa& = C01D0XXX.F46 + CountLvVa&
    C01D0XXX.F46 = 0
    GoldAmtN& = C01D0XXX.F50 + GoldAmtN&
    C01D0XXX.F50 = 0
  CASE 2
    VStrValBu& = VStrValBu& + 1
  CASE 8
    VStrValBu& = VStrValBu& - 1
  CASE 1
    SELECT CASE VStrValBu&
    CASE 0
      IF AmountLId& > 0 THEN
        C01D0XXX.F38 = C01D0XXX.F38 + ValueValB&
        AmountLId& = AmountLId& - ValueValB&
        IF AmountLId& < 0 THEN C01D0XXX.F38 = AmountLId& + C01D0XXX.F38: AmountLId& = 0
      END IF
    CASE 1
      IF TotalLvNu& > 0 THEN
        C01D0XXX.F42 = C01D0XXX.F42 + ValueValB&
        TotalLvNu& = TotalLvNu& - ValueValB&
        IF TotalLvNu& < 0 THEN C01D0XXX.F42 = TotalLvNu& + C01D0XXX.F42: TotalLvNu& = 0
      END IF
    CASE 2
      IF CountLvVa& > 0 THEN
        C01D0XXX.F46 = C01D0XXX.F46 + ValueValB&
        CountLvVa& = CountLvVa& - ValueValB&
        IF CountLvVa& < 0 THEN C01D0XXX.F46 = CountLvVa& + C01D0XXX.F46: CountLvVa& = 0
      END IF
    CASE 3
      IF GoldAmtN& > 0 THEN
        C01D0XXX.F50 = C01D0XXX.F50 + ValueValB&
        GoldAmtN& = GoldAmtN& - ValueValB&
        IF GoldAmtN& < 0 THEN C01D0XXX.F50 = GoldAmtN& + C01D0XXX.F50: GoldAmtN& = 0
      END IF
    END SELECT
  CASE 3
    SELECT CASE VStrValBu&
    CASE 0
      IF C01D0XXX.F38 > 0 THEN
        C01D0XXX.F38 = C01D0XXX.F38 - ValueValB&
        AmountLId& = ValueValB& + AmountLId&
        IF C01D0XXX.F38 < 0 THEN AmountLId& = C01D0XXX.F38 + AmountLId&: C01D0XXX.F38 = 0
      END IF
    CASE 1
      IF C01D0XXX.F42 > 0 THEN
        C01D0XXX.F42 = C01D0XXX.F42 - ValueValB&
        TotalLvNu& = ValueValB& + TotalLvNu&
        IF C01D0XXX.F42 < 0 THEN TotalLvNu& = C01D0XXX.F42 + TotalLvNu&: C01D0XXX.F42 = 0
      END IF
    CASE 2
      IF C01D0XXX.F46 > 0 THEN
        C01D0XXX.F46 = C01D0XXX.F46 - ValueValB&
        CountLvVa& = ValueValB& + CountLvVa&
        IF C01D0XXX.F46 < 0 THEN CountLvVa& = C01D0XXX.F46 + CountLvVa&: C01D0XXX.F46 = 0
      END IF
    CASE 3
      IF C01D0XXX.F50 > 0 THEN
        C01D0XXX.F50 = C01D0XXX.F50 - ValueValB&
        GoldAmtN& = ValueValB& + GoldAmtN&
        IF C01D0XXX.F50 < 0 THEN GoldAmtN& = C01D0XXX.F50 + GoldAmtN&: C01D0XXX.F50 = 0
      END IF
    END SELECT
  END SELECT
  ValidValB& = 4
  IF ValidValB& - 1 < VStrValBu& THEN VStrValBu& = VStrValBu& - ValidValB&
  IF VStrValBu& < 0 THEN VStrValBu& = VStrValBu& + ValidValB&
  CALL SendColorTx(STR$(C01D0XXX.F38) + SPACE$(5), 15, 5, 20)
  CALL SendColorTx(STR$(AmountLId&) + SPACE$(5), 15, 5, 45)
  CALL SendColorTx(STR$(C01D0XXX.F42) + SPACE$(5), 15, 6, 20)
  CALL SendColorTx(STR$(TotalLvNu&) + SPACE$(5), 15, 6, 45)
  CALL SendColorTx(STR$(C01D0XXX.F46) + SPACE$(5), 15, 7, 20)
  CALL SendColorTx(STR$(CountLvVa&) + SPACE$(5), 15, 7, 45)
  CALL SendColorTx(STR$(C01D0XXX.F50) + SPACE$(5), 15, 8, 20)
  CALL SendColorTx(STR$(GoldAmtN&) + SPACE$(5), 15, 8, 45)
  VCXXXXXW% = 35
  SELECT CASE VStrValBu&
  CASE 0
    CALL SendColorTx("<--->", 14, 5, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 6, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 7, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 8, VCXXXXXW%)
  CASE 1
    CALL SendColorTx("<--->", 14, 6, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 5, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 7, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 8, VCXXXXXW%)
  CASE 2
    CALL SendColorTx("<--->", 14, 7, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 6, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 5, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 8, VCXXXXXW%)
  CASE 3
    CALL SendColorTx("<--->", 14, 8, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 6, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 5, VCXXXXXW%)
    CALL SendColorTx("     ", 14, 7, VCXXXXXW%)
  END SELECT
  CALL WaitKeyChar
LOOP
END SUB
CONST Z969AA = 1

' Read active node entries from USERNODE.ABR.
SUB GetNodes (TextStrV$)
DIM VarValBu1 AS STRING * 30
VarValBu1 = C0BCAXXX$ + SPACE$(18 - LEN(C0BCAXXX$)) + TextStrV$
OPEN C0C0CXXX$ + "usernode.abr" FOR BINARY ACCESS WRITE LOCK READ AS #9
PUT #9, 30 * C0E1AXXX% + 1, VarValBu1
CLOSE #9
END SUB

' Display active users across all BBS nodes.
SUB ShowActv
CALL ShowHdrS("Activity")
FOR VecValBu1% = 0 TO C0E18XXX%
  CALL SetNodeS(VecValBu1%, ArrayValBu$, AliasValBu$)
  ArrayValBu$ = ArrayValBu$ + SPACE$(18 - LEN(ArrayValBu$))
  IF ASC(ArrayValBu$) > 64 THEN
    CALL SendColorTx("Line " + STR$(VecValBu1%) + " : ;", 10, 0, 0)
    CALL SendColorTx(ArrayValBu$ + ";", 14, 0, 0)
    CALL SendColorTx("- " + AliasValBu$, 11, 0, 0)
  END IF
NEXT
C1024X% = 1
END SUB

' Short idle delay loop yielding time slices to DESQview.
SUB WaitTick (Tex$, Ite%, Ro%, Co%)
Co% = 0
Ali$ = RIGHT$(Tex$, 3)
IF (ASC(MID$(Ali$, 2, 1) + CHR$(0)) AND 2) = 2 THEN Co% = 1
CALL DecodeGridX(Ite%, Ali$)
CALL DecodeGridY(Ro%, Ali$)
END SUB
