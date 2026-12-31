' ============================================================================
' REGISTER.BAS - Arrow Bridge Registration Encryption Utility
'
' Prompts for credit card details and product selection, then writes an
' encoded registration block to REGISTER.TXT for email submission.
' ============================================================================
CONST FirstCharacterPosition = 1
CONST ProductChoiceMinimum = 1
CONST FirstProductIndex = 1
CONST FirstOptionIndex = 1
CONST OrderOutputChannelNumber = 1
CONST ChoiceIndexStart = 1
' Load product descriptions and supported credit card names from DATA tables
FOR I! = FirstProductIndex TO 3!
  READ OPTIONS$(I!)
NEXT
FOR I! = FirstOptionIndex TO 3!
  READ PRODUCTS$(I!)
NEXT
V$ = "v1.01"
CLS
COLOR 13
PRINT "Arrowbridge Registration Encryption Form "; REV$
PRINT
COLOR 12
PRINT "(C)opyright 1997-98 Gargoyle Productions"
PRINT
COLOR 7
PRINT "This program will encrypt your credit card details so that they can be"
PRINT "more reliably transmitted over the internet.  Please note that this"
PRINT "program will offer a higher level of security, but does not provide"
PRINT "guaranteed security.  This program shall be used at your own risk."
PRINT
COLOR 11
INPUT "Card Type (1=American Express, 2=Mastercard, 3=Visa)"; ORDERCOUNT$
IF VAL(ORDERCOUNT$) < 1# OR VAL(ORDERCOUNT$) > 3# THEN
  COLOR 12
  PRINT
  PRINT "Invalid Selection!"
  END
END IF
INPUT "Card Number"; FM$
INPUT "Name as it appears on card"; NAME$
INPUT "Expiry Date"; CITY$
CLS
PRINT "Select product:"
PRINT
FOR I! = ChoiceIndexStart TO 3!
  PRINT I!; "  "; OPTIONS$(I!)
NEXT
PRINT
COLOR 7
PRINT "Note: All prices will be charged in Australian dollars and converted to"
PRINT "the currency of your country automatically by your card provider."
PRINT
COLOR 10
INPUT "Which (1-3)"; TYPEE$
ID! = VAL(TYPEE$)
IF ID! < ProductChoiceMinimum OR ID! > 3! THEN
  COLOR 12
  PRINT
  PRINT "Invalid Selection!"
  END
END IF
' Build the registration payload and write the XOR-obfuscated block
P$ = UCASE$(V$ + ORDERCOUNT$ + NAME$ + "*" + FM$ + ":" + CITY$ + "!" + TYPEE$)
OPEN "register.txt" FOR OUTPUT AS #2
PRINT #2, "begin:"
FOR I! = FirstCharacterPosition TO LEN(P$)
  INVOICECHARACTERINDEX! = INT(COS(I!) * 127!) + 128! AND 63& OR 64&
  INVOICECHARACTERINDEX! = ASC(MID$(P$, I!, 1)) + -32 XOR INVOICECHARACTERINDEX!
  OUTPUTCHR$ = CHR$(INVOICECHARACTERINDEX!)
  PRINT #2, OUTPUTCHR$;
  REQUESTSTRING$ = REQUESTSTRING$ + OUTPUTCHR$
NEXT
PRINT #2,
PRINT #2, "end"
CLOSE #2
' Display confirmation summary and mailing instructions
CLS
COLOR 7
PRINT "Card Type    :"
PRINT "Name on Card :"
PRINT "Card Number  :"
PRINT "Card Expiry  :"
PRINT "Product      :"
COLOR 10
LOCATE 1, 15
PRINT PRODUCTS$(VAL(ORDERCOUNT$))
LOCATE 2, 15
PRINT NAME$
LOCATE 3, 15
PRINT FM$
LOCATE 4, 15
PRINT CITY$
LOCATE 5, 15
PRINT OPTIONS$(VAL(TYPEE$))
PRINT
COLOR 14
PRINT "Creating REGISTER.TXT"
PRINT
COLOR 15
PRINT "Please email this file (register.txt) to gargoyle@acay.com.au"
PRINT
COLOR 11
PRINT "Thank you for taking the time to register these products."
DATA "Arrowbridge I          $18AU"
DATA "Arrowbridge II         $29AU"
DATA "Arrowbridge I & II     $38AU"
DATA "American Express","Mastercard", "Visa"
