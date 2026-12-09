BEGIN M_TPCN01
////SKILL OVER
//S5结果
////开场白对话
//GOOD
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 1
SAY @1000
IF ~~ THEN REPLY @1001 GOTO 2
END
//2
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 2
SAY @1010
IF ~~ THEN REPLY @1011 GOTO 2B
END
//2B
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 2B
SAY @1012
IF ~~ THEN REPLY @1013 GOTO 3
END
//3
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 3
SAY @1020
IF ~NumItemsPartyGT("M_TPIG1",39)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG1",40)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG2",3)
!NumItemsPartyGT("M_TPIG1",39)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG2",4)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG1",39)
!NumItemsPartyGT("M_TPIG2",3)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,6,1,0)~
GOTO 10
IF ~PartyGoldGT(1999)
!NumItemsPartyGT("M_TPIG1",39)
!NumItemsPartyGT("M_TPIG2",3)
!NumItemsPartyGT("M_TPIG3",0)~ THEN REPLY @1021 
DO ~TakePartyGold(2000)~
GOTO 10
IF ~~ THEN REPLY @1024
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
EXIT
END
//3C
IF ~Global("M_TPDL10","LOCALS",1)~ THEN BEGIN 3C
SAY @1070
IF ~NumItemsPartyGT("M_TPIG1",39)~ THEN REPLY @1071 
DO ~TakePartyItemNum("M_TPIG1",40)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG2",3)
!NumItemsPartyGT("M_TPIG1",39)~ THEN REPLY @1071 
DO ~TakePartyItemNum("M_TPIG2",4)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG1",39)
!NumItemsPartyGT("M_TPIG2",3)~ THEN REPLY @1071 
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,6,1,0)~
GOTO 10
IF ~PartyGoldGT(1999)
!NumItemsPartyGT("M_TPIG1",39)
!NumItemsPartyGT("M_TPIG2",3)
!NumItemsPartyGT("M_TPIG3",0)~ THEN REPLY @1071 
DO ~TakePartyGold(2000)~
GOTO 10
IF ~~ THEN REPLY @1072
EXIT
END
////10
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 10
SAY @1060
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
~ THEN REPLY @1061
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",1)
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
~ THEN REPLY @1061
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",1)
~
EXIT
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
~ THEN REPLY @1062
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",1)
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
~ THEN REPLY @1062
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",1)
~
EXIT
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
~ THEN REPLY @1063
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",1)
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
~ THEN REPLY @1063
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1064
DO ~SETGlobal("M_TPDL10","LOCALS",3)~
EXIT
END
////SECOND MEET
////10A
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS3","GLOBAL",0)
Global("M_TPPS5","GLOBAL",0)
Global("M_TPPS6","GLOBAL",0)~ THEN BEGIN 10A
SAY @1100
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
~ THEN REPLY @1101
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",1)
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
~ THEN REPLY @1101
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",1)
~
EXIT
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
~ THEN REPLY @1102
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",1)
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
~ THEN REPLY @1102
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",1)
~
EXIT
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
~ THEN REPLY @1103
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",1)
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
~ THEN REPLY @1103
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1104
EXIT
END
////CHOICE
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS3","GLOBAL",6)
OR(8)
Class(LastTalkedToBy(Myself),MAGE_ALL)
Class(LastTalkedToBy(Myself),SORCERER)
Class(LastTalkedToBy(Myself),MONK)
Class(LastTalkedToBy(Myself),CLERIC_ALL)
Class(LastTalkedToBy(Myself),DRUID_ALL)
Class(LastTalkedToBy(Myself),FIGHTER_ALL)
Class(LastTalkedToBy(Myself),PALADIN_ALL)
Class(LastTalkedToBy(Myself),RANGER_ALL)~ THEN BEGIN 11
SAY @1110
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1114
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1115
DO ~SETGlobal("M_TPPS3","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END
//CHIOCE 2
////S3
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS3","GLOBAL",6)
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
SAY @1110
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1111
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1112
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1113
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1114
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS3","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1115
DO ~SETGlobal("M_TPPS3","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS5","GLOBAL",6)
OR(8)
Class(LastTalkedToBy(Myself),MAGE_ALL)
Class(LastTalkedToBy(Myself),SORCERER)
Class(LastTalkedToBy(Myself),MONK)
Class(LastTalkedToBy(Myself),CLERIC_ALL)
Class(LastTalkedToBy(Myself),DRUID_ALL)
Class(LastTalkedToBy(Myself),FIGHTER_ALL)
Class(LastTalkedToBy(Myself),PALADIN_ALL)
Class(LastTalkedToBy(Myself),RANGER_ALL)~ THEN BEGIN 13
SAY @1120
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1124
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1125
DO ~SETGlobal("M_TPPS5","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END
//CHIOCE 2
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS5","GLOBAL",6)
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
Class(LastTalkedToBy(Myself),THIEF_ALL)~ THEN BEGIN 14
SAY @1120
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1121
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1123
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1124
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1125
DO ~SETGlobal("M_TPPS5","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END

////CHOICE
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS6","GLOBAL",6)
OR(8)
Class(LastTalkedToBy(Myself),MAGE_ALL)
Class(LastTalkedToBy(Myself),SORCERER)
Class(LastTalkedToBy(Myself),MONK)
Class(LastTalkedToBy(Myself),CLERIC_ALL)
Class(LastTalkedToBy(Myself),DRUID_ALL)
Class(LastTalkedToBy(Myself),FIGHTER_ALL)
Class(LastTalkedToBy(Myself),PALADIN_ALL)
Class(LastTalkedToBy(Myself),RANGER_ALL)~ THEN BEGIN 11
SAY @1130
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1134
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1135
DO ~SETGlobal("M_TPPS6","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END
//CHIOCE 2
////S3
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS6","GLOBAL",6)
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
SAY @1130
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1131
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1132
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1133
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1134
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS6","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1135
DO ~SETGlobal("M_TPPS6","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END