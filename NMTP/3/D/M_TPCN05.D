BEGIN M_TPCN05
////表演技能
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 1 
SAY @1000
IF ~~ THEN REPLY @1001
GOTO 2
IF ~~ THEN REPLY @1002
EXIT
END
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 2 
SAY @1010
IF ~NumItemsPartyGT("M_TPIG1",19)~ THEN REPLY @1011
DO ~TakePartyItemNum("M_TPIG1",20)
~
JOURNAL @100
GOTO 3
IF ~NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",19)~ THEN REPLY @1011
DO ~TakePartyItemNum("M_TPIG2",2)
~
JOURNAL @100
GOTO 3
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",19)~ THEN REPLY @1011
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,8,1,0)
~
JOURNAL @100
GOTO 3
IF ~PartyGoldGT(999)
!NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",19)~ THEN REPLY @1011
DO ~TakePartyGold(1000)
~
JOURNAL @100
GOTO 3
IF ~~ THEN REPLY @1012
JOURNAL @100
EXIT
END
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
DO ~SETGlobal("M_TPDL10","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",1)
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
DO ~SETGlobal("M_TPDL10","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1022
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
EXIT
END
//SECOND SEE
IF ~Global("M_TPDL10","LOCALS",1)
Global("M_TPPS13","GLOBAL",0)~ THEN BEGIN 10
SAY @1040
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
~ THEN REPLY @1041
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",1)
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
~ THEN REPLY @1041
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1002
EXIT
END
//选择
IF ~Global("M_TPDL10","LOCALS",1)
Global("M_TPPS13","GLOBAL",6)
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
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1034
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF01",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1035
DO ~SETGlobal("M_TPPS13","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END
//CHIOCE 2
IF ~Global("M_TPDL10","LOCALS",1)
Global("M_TPPS13","GLOBAL",6)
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
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),2)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
Level(LastTalkedToBy(Myself),1)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1031
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",2)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",15)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),3)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
Level(LastTalkedToBy(Myself),2)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1032
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
LevelGT(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",14)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),15)
GlobalLT("M_TPSS0","GLOBAL",13)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),14)
GlobalLT("M_TPSS0","GLOBAL",12)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),13)
GlobalLT("M_TPSS0","GLOBAL",11)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),12)
GlobalLT("M_TPSS0","GLOBAL",10)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),11)
GlobalLT("M_TPSS0","GLOBAL",9)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),10)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",7)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),8)
GlobalLT("M_TPSS0","GLOBAL",6)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),7)
GlobalLT("M_TPSS0","GLOBAL",5)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),6)
GlobalLT("M_TPSS0","GLOBAL",4)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),5)
GlobalLT("M_TPSS0","GLOBAL",3)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),4)
GlobalLT("M_TPSS0","GLOBAL",2)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",2)
Level(LastTalkedToBy(Myself),3)
Global("M_TPSS0","GLOBAL",0)~ THEN REPLY @1033
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",4)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",0)
GlobalLT("M_TPSS0","GLOBAL",16)~ THEN REPLY @1034
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",5)
~
EXIT
IF ~~ THEN REPLY @1035
DO ~SETGlobal("M_TPPS13","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END