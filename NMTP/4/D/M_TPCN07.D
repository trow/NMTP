BEGIN M_TPCN07
////¿ª³¡°×
//0
IF ~Global("M_TPDL10","LOCALS",0)
Global("M_TPCN07R","GLOBAL",1)~ THEN BEGIN 0
SAY @2000
IF ~~ THEN REPLY @2001
GOTO 0A
END
IF ~Global("M_TPDL10","LOCALS",0)
Global("M_TPCN07R","GLOBAL",1)~ THEN BEGIN 0A
SAY @2002
IF ~~ THEN REPLY @2003
GOTO 2R
IF ~~ THEN REPLY @2004
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
GOTO 14
//
IF ~!Global("M_TPDL20","LOCALS",1)
Global("M_TPPNPB","GLOBAL",0)
OR(12)
Time(0)
Time(1)
Time(2)
Time(3)
Time(4)
Time(5)
Time(18)
Time(19)
Time(20)
Time(21)
Time(22)
Time(23)~ THEN REPLY @2005
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
GOTO 15
IF ~!Global("M_TPDL20","LOCALS",2)
Global("M_TPPNPB","GLOBAL",0)
OR(6)
Time(6)
Time(7)
Time(8)
Time(9)
Time(10)
Time(11)~ THEN REPLY @2005
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
GOTO 15
IF ~!Global("M_TPDL20","LOCALS",3)
Global("M_TPPNPB","GLOBAL",0)
OR(6)
Time(12)
Time(13)
Time(14)
Time(15)
Time(16)
Time(17)~ THEN REPLY @2005
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
GOTO 15
//
IF ~~ THEN REPLY @2006
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
EXIT
END
//1
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 1 
SAY @1000
IF ~~ THEN REPLY @1001
GOTO 1A
END
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 1A
SAY @1002
IF ~GlobalLT("M_RNPC","LOCALS",60)~ THEN REPLY @1003
JOURNAL @100
GOTO 2
IF ~GlobalGT("M_RNPC","LOCALS",59)~ THEN REPLY @1003
JOURNAL @100
GOTO 2R
IF ~~ THEN REPLY @1004
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
JOURNAL @100
GOTO 14
//
IF ~!Global("M_TPDL20","LOCALS",1)
Global("M_TPPNPB","GLOBAL",0)
OR(12)
Time(0)
Time(1)
Time(2)
Time(3)
Time(4)
Time(5)
Time(18)
Time(19)
Time(20)
Time(21)
Time(22)
Time(23)~ THEN REPLY @1005
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
JOURNAL @100
GOTO 15
IF ~!Global("M_TPDL20","LOCALS",2)
Global("M_TPPNPB","GLOBAL",0)
OR(6)
Time(6)
Time(7)
Time(8)
Time(9)
Time(10)
Time(11)~ THEN REPLY @1005
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
JOURNAL @100
GOTO 15
IF ~!Global("M_TPDL20","LOCALS",3)
Global("M_TPPNPB","GLOBAL",0)
OR(6)
Time(12)
Time(13)
Time(14)
Time(15)
Time(16)
Time(17)~ THEN REPLY @1005
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
JOURNAL @100
GOTO 15
//
IF ~~ THEN REPLY @1006
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
JOURNAL @100
EXIT
END
//2
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 2 
SAY @1010
IF ~NumItemsPartyGT("M_TPIG1",5)~ THEN REPLY @1011
DO ~TakePartyItemNum("M_TPIG1",6)
~
GOTO 3
IF ~NumItemsPartyGT("M_TPIG2",0)
!NumItemsPartyGT("M_TPIG1",5)~ THEN REPLY @1011
DO ~TakePartyItemNum("M_TPIG2",1)
GiveItemCreate("M_TPIG1",Player1,4,1,0)
~
GOTO 3
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG2",0)
!NumItemsPartyGT("M_TPIG1",5)~ THEN REPLY @1011
DO ~TakePartyItemNum("M_TPIG3",4)
GiveItemCreate("M_TPIG2",Player1,9,1,0)
~
GOTO 3
IF ~PartyGoldGT(299)
!NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG2",0)
!NumItemsPartyGT("M_TPIG1",5)~ THEN REPLY @1011
DO ~TakePartyGold(300)
~
GOTO 3
IF ~~ THEN REPLY @1012
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
EXIT
END
//2R
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 2R 
SAY @1013
IF ~Global("M_TPPNPB","GLOBAL",0)
OR(8)
Class(LastTalkedToBy(Myself),MAGE_ALL)
Class(LastTalkedToBy(Myself),SORCERER)
Class(LastTalkedToBy(Myself),MONK)
Class(LastTalkedToBy(Myself),CLERIC_ALL)
Class(LastTalkedToBy(Myself),DRUID_ALL)
Class(LastTalkedToBy(Myself),FIGHTER_ALL)
Class(LastTalkedToBy(Myself),PALADIN_ALL)
Class(LastTalkedToBy(Myself),RANGER_ALL)
~ THEN REPLY @1021
DO ~SETGlobal("M_TPDL10","LOCALS",2)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",1)
~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
!Class(LastTalkedToBy(Myself),MAGE_ALL)
!Class(LastTalkedToBy(Myself),SORCERER)
!Class(LastTalkedToBy(Myself),MONK)
!Class(LastTalkedToBy(Myself),CLERIC_ALL)
!Class(LastTalkedToBy(Myself),DRUID_ALL)
!Class(LastTalkedToBy(Myself),FIGHTER_ALL)
!Class(LastTalkedToBy(Myself),PALADIN_ALL)
!Class(LastTalkedToBy(Myself),RANGER_ALL)
OR(2)
Class(LastTalkedToBy(Myself),BARD_ALL)
Class(LastTalkedToBy(Myself),THIEF_ALL)
~ THEN REPLY @1021
DO ~SETGlobal("M_TPDL10","LOCALS",2)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1022
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
EXIT
END
//3
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 3 
SAY @1020
IF ~Global("M_TPPNPB","GLOBAL",0)
OR(8)
Class(LastTalkedToBy(Myself),MAGE_ALL)
Class(LastTalkedToBy(Myself),SORCERER)
Class(LastTalkedToBy(Myself),MONK)
Class(LastTalkedToBy(Myself),CLERIC_ALL)
Class(LastTalkedToBy(Myself),DRUID_ALL)
Class(LastTalkedToBy(Myself),FIGHTER_ALL)
Class(LastTalkedToBy(Myself),PALADIN_ALL)
Class(LastTalkedToBy(Myself),RANGER_ALL)
~ THEN REPLY @1021
DO ~SETGlobal("M_TPDL10","LOCALS",2)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",1)
~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
!Class(LastTalkedToBy(Myself),MAGE_ALL)
!Class(LastTalkedToBy(Myself),SORCERER)
!Class(LastTalkedToBy(Myself),MONK)
!Class(LastTalkedToBy(Myself),CLERIC_ALL)
!Class(LastTalkedToBy(Myself),DRUID_ALL)
!Class(LastTalkedToBy(Myself),FIGHTER_ALL)
!Class(LastTalkedToBy(Myself),PALADIN_ALL)
!Class(LastTalkedToBy(Myself),RANGER_ALL)
OR(2)
Class(LastTalkedToBy(Myself),BARD_ALL)
Class(LastTalkedToBy(Myself),THIEF_ALL)
~ THEN REPLY @1021
DO ~SETGlobal("M_TPDL10","LOCALS",2)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1022
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
EXIT
END
//10-SECOND SEE
IF ~GlobalGT("M_TPDL10","LOCALS",0)
Global("M_TPPS17","GLOBAL",0)~ THEN BEGIN 10
SAY @1040
IF ~Global("M_TPDL10","LOCALS",1)
NumItemsPartyGT("M_TPIG1",5)~ THEN REPLY @1041
DO ~TakePartyItemNum("M_TPIG1",6)
~
GOTO 10A
IF ~Global("M_TPDL10","LOCALS",1)
NumItemsPartyGT("M_TPIG2",0)
!NumItemsPartyGT("M_TPIG1",5)~ THEN REPLY @1041
DO ~TakePartyItemNum("M_TPIG2",1)
GiveItemCreate("M_TPIG1",Player1,4,1,0)
~
GOTO 10A
IF ~Global("M_TPDL10","LOCALS",1)
NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG2",0)
!NumItemsPartyGT("M_TPIG1",5)~ THEN REPLY @1041
DO ~TakePartyItemNum("M_TPIG3",4)
GiveItemCreate("M_TPIG2",Player1,9,1,0)
~
GOTO 10A
IF ~Global("M_TPDL10","LOCALS",1)
PartyGoldGT(299)
!NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG2",0)
!NumItemsPartyGT("M_TPIG1",5)~ THEN REPLY @1041
DO ~TakePartyGold(300)
~
GOTO 10A
IF ~Global("M_TPDL10","LOCALS",2)
Global("M_TPPNPB","GLOBAL",0)
OR(8)
Class(LastTalkedToBy(Myself),MAGE_ALL)
Class(LastTalkedToBy(Myself),SORCERER)
Class(LastTalkedToBy(Myself),MONK)
Class(LastTalkedToBy(Myself),CLERIC_ALL)
Class(LastTalkedToBy(Myself),DRUID_ALL)
Class(LastTalkedToBy(Myself),FIGHTER_ALL)
Class(LastTalkedToBy(Myself),PALADIN_ALL)
Class(LastTalkedToBy(Myself),RANGER_ALL)
~ THEN REPLY @1042
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",1)
~
EXIT
IF ~Global("M_TPDL10","LOCALS",2)
Global("M_TPPNPB","GLOBAL",0)
!Class(LastTalkedToBy(Myself),MAGE_ALL)
!Class(LastTalkedToBy(Myself),SORCERER)
!Class(LastTalkedToBy(Myself),MONK)
!Class(LastTalkedToBy(Myself),CLERIC_ALL)
!Class(LastTalkedToBy(Myself),DRUID_ALL)
!Class(LastTalkedToBy(Myself),FIGHTER_ALL)
!Class(LastTalkedToBy(Myself),PALADIN_ALL)
!Class(LastTalkedToBy(Myself),RANGER_ALL)
OR(2)
Class(LastTalkedToBy(Myself),BARD_ALL)
Class(LastTalkedToBy(Myself),THIEF_ALL)
~ THEN REPLY @1042
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1043
GOTO 14
//
IF ~!Global("M_TPDL20","LOCALS",1)
Global("M_TPPNPB","GLOBAL",0)
OR(12)
Time(0)
Time(1)
Time(2)
Time(3)
Time(4)
Time(5)
Time(18)
Time(19)
Time(20)
Time(21)
Time(22)
Time(23)~ THEN REPLY @1044
GOTO 15
IF ~!Global("M_TPDL20","LOCALS",2)
Global("M_TPPNPB","GLOBAL",0)
OR(6)
Time(6)
Time(7)
Time(8)
Time(9)
Time(10)
Time(11)~ THEN REPLY @1044
GOTO 15
IF ~!Global("M_TPDL20","LOCALS",3)
Global("M_TPPNPB","GLOBAL",0)
OR(6)
Time(12)
Time(13)
Time(14)
Time(15)
Time(16)
Time(17)~ THEN REPLY @1044
GOTO 15
//
IF ~~ THEN REPLY @1045
EXIT
END
//10A
IF ~Global("M_TPDL10","LOCALS",1)~ THEN BEGIN 10A
SAY @1020
IF ~Global("M_TPPNPB","GLOBAL",0)
OR(8)
Class(LastTalkedToBy(Myself),MAGE_ALL)
Class(LastTalkedToBy(Myself),SORCERER)
Class(LastTalkedToBy(Myself),MONK)
Class(LastTalkedToBy(Myself),CLERIC_ALL)
Class(LastTalkedToBy(Myself),DRUID_ALL)
Class(LastTalkedToBy(Myself),FIGHTER_ALL)
Class(LastTalkedToBy(Myself),PALADIN_ALL)
Class(LastTalkedToBy(Myself),RANGER_ALL)
~ THEN REPLY @1021
DO ~SETGlobal("M_TPDL10","LOCALS",2)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",1)
~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
!Class(LastTalkedToBy(Myself),MAGE_ALL)
!Class(LastTalkedToBy(Myself),SORCERER)
!Class(LastTalkedToBy(Myself),MONK)
!Class(LastTalkedToBy(Myself),CLERIC_ALL)
!Class(LastTalkedToBy(Myself),DRUID_ALL)
!Class(LastTalkedToBy(Myself),FIGHTER_ALL)
!Class(LastTalkedToBy(Myself),PALADIN_ALL)
!Class(LastTalkedToBy(Myself),RANGER_ALL)
OR(2)
Class(LastTalkedToBy(Myself),BARD_ALL)
Class(LastTalkedToBy(Myself),THIEF_ALL)
~ THEN REPLY @1021
DO ~SETGlobal("M_TPDL10","LOCALS",2)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1022
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
EXIT
END
//Ñ¡Ôñ
IF ~Global("M_TPDL10","LOCALS",2)
Global("M_TPPS17","GLOBAL",6)
OR(8)
Class(LastTalkedToBy(Myself),MAGE_ALL)
Class(LastTalkedToBy(Myself),SORCERER)
Class(LastTalkedToBy(Myself),MONK)
Class(LastTalkedToBy(Myself),CLERIC_ALL)
Class(LastTalkedToBy(Myself),DRUID_ALL)
Class(LastTalkedToBy(Myself),FIGHTER_ALL)
Class(LastTalkedToBy(Myself),PALADIN_ALL)
Class(LastTalkedToBy(Myself),RANGER_ALL)~ THEN BEGIN 11
SAY @1030
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)~ THEN REPLY @1034
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1035
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END
//CHIOCE 2
IF ~Global("M_TPDL10","LOCALS",2)
Global("M_TPPS17","GLOBAL",6)
!Class(LastTalkedToBy(Myself),MAGE_ALL)
!Class(LastTalkedToBy(Myself),SORCERER)
!Class(LastTalkedToBy(Myself),MONK)
!Class(LastTalkedToBy(Myself),CLERIC_ALL)
!Class(LastTalkedToBy(Myself),DRUID_ALL)
!Class(LastTalkedToBy(Myself),FIGHTER_ALL)
!Class(LastTalkedToBy(Myself),PALADIN_ALL)
!Class(LastTalkedToBy(Myself),RANGER_ALL)
OR(2)
Class(LastTalkedToBy(Myself),BARD_ALL)
Class(LastTalkedToBy(Myself),THIEF_ALL)~ THEN BEGIN 12
SAY @1030
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)~ THEN REPLY @1034
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS17","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1035
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END
//SHOP
IF ~Global("M_TPPNPB","GLOBAL",0)
Global("M_TPPS17","GLOBAL",0)~ THEN BEGIN 14
SAY @1060
IF ~~ THEN DO ~StartStore("M_TPST2",LastTalkedToBy(Myself))~ 
EXIT
END
//COOK
IF ~
Global("M_TPPNPB","GLOBAL",0)
Global("M_TPPS17","GLOBAL",0)~ THEN BEGIN 15
SAY @1061
IF ~OR(12)
Time(0)
Time(1)
Time(2)
Time(3)
Time(4)
Time(5)
Time(18)
Time(19)
Time(20)
Time(21)
Time(22)
Time(23)~ THEN DO ~CreateCreature("M_TPCVB",[-1.-1],0)
SETGlobal("M_TPDL20","LOCALS",1)~ 
EXIT
IF ~OR(6)
Time(6)
Time(7)
Time(8)
Time(9)
Time(10)
Time(11)~ THEN DO ~CreateCreature("M_TPCVB",[-1.-1],0)
SETGlobal("M_TPDL20","LOCALS",2)~
EXIT
IF ~OR(6)
Time(12)
Time(13)
Time(14)
Time(15)
Time(16)
Time(17)~ THEN DO ~CreateCreature("M_TPCVB",[-1.-1],0)
SETGlobal("M_TPDL20","LOCALS",3)~
EXIT
END