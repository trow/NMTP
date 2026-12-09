BEGIN M_TPCN00
////SKILL OVER
//S5结果
IF ~
Global("M_TPPS5","GLOBAL",6)
Global("M_TPPVNP","LOCALS",4)
Global("M_TPPNPL","GLOBAL",1)
~ THEN BEGIN 2000 
SAY @2000 
IF ~~ THEN DO ~SETGlobal("M_TPPNPB","GLOBAL",0)
SETGlobal("M_TPPVNP","LOCALS",0)
SETGlobal("M_TPPNPL","GLOBAL",0)
SETGlobal("M_TPPS5","GLOBAL",0)
~ 
GOTO 3A
END
IF ~
Global("M_TPPS5","GLOBAL",4)
Global("M_TPPVNP","LOCALS",4)
Global("M_TPPNPL","GLOBAL",1)
~ THEN BEGIN 2001
SAY @2001
IF ~~ THEN DO ~SETGlobal("M_TPPNPB","GLOBAL",0)
SETGlobal("M_TPPVNP","LOCALS",0)
SETGlobal("M_TPPNPL","GLOBAL",0)
SETGlobal("M_TPPS5","GLOBAL",0)
~
GOTO 3B
END
////开场白对话
//GOOD
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 1
SAY @1000
IF ~~ THEN REPLY @1001 GOTO 2
END
//2
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 2
SAY @1010
IF ~~ THEN REPLY @1011 GOTO 3
END
//3
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 3
SAY @1020
IF ~NumItemsPartyGT("M_TPIG1",19)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG1",20)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",19)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG2",2)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG1",19)
!NumItemsPartyGT("M_TPIG2",1)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,8,1,0)~
GOTO 10
IF ~PartyGoldGT(999)
!NumItemsPartyGT("M_TPIG1",19)
!NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG3",0)~ THEN REPLY @1021 
DO ~TakePartyGold(1000)~
GOTO 10
IF ~Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @1022
DO ~ChangeAIScript("M_TPPVNP",SPECIFICS)
SETGlobal("M_TPPVNP","LOCALS",1)
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
ActionOverride(LastTalkedToBy(Myself),ForceSpellRES("M_TPPS5",Myself))
SETGlobal("M_TPD14B","GLOBAL",1)
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS5","GLOBAL",1)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SetGlobalTimer("M_TPTDW","GLOBAL",6)~
EXIT
IF ~~ THEN REPLY @1023
GOTO 4
IF ~~ THEN REPLY @1024
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
EXIT
END
//3A
IF ~Global("M_TPDL10","LOCALS",0)
~ THEN BEGIN 3A
SAY @1025
IF ~NumItemsPartyGT("M_TPIG1",11)~ THEN REPLY @1026
DO ~TakePartyItemNum("M_TPIG1",12)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",11)~ THEN REPLY @1026
DO ~TakePartyItemNum("M_TPIG2",2)
GiveItemCreate("M_TPIG1",Player1,8,1,0)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG1",1)
!NumItemsPartyGT("M_TPIG2",11)~ THEN REPLY @1026 
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,8,1,0)
GiveItemCreate("M_TPIG1",Player1,8,1,0)~
GOTO 10
IF ~PartyGoldGT(599)
!NumItemsPartyGT("M_TPIG1",11)
!NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG3",0)~ THEN REPLY @1026
DO ~TakePartyGold(600)~
GOTO 10
IF ~~ THEN REPLY @1027
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
EXIT
END
//3B
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 3B
SAY @1028
IF ~NumItemsPartyGT("M_TPIG1",19)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG1",20)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",19)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG2",2)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG1",19)
!NumItemsPartyGT("M_TPIG2",1)~ THEN REPLY @1021 
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,8,1,0)~
GOTO 10
IF ~PartyGoldGT(999)
!NumItemsPartyGT("M_TPIG1",19)
!NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG3",0)~ THEN REPLY @1021 
DO ~TakePartyGold(1000)~
GOTO 10
IF ~~ THEN REPLY @1023
GOTO 4
IF ~~ THEN REPLY @1024
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
EXIT
END
//3C
IF ~OR(2)
Global("M_TPDL10","LOCALS",1)
Global("M_TPDL10","LOCALS",2)~ THEN BEGIN 3C
SAY @1070
IF ~NumItemsPartyGT("M_TPIG1",19)
Global("M_TPDL10","LOCALS",1)~ THEN REPLY @1071 
DO ~TakePartyItemNum("M_TPIG1",20)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",19)
Global("M_TPDL10","LOCALS",1)~ THEN REPLY @1071 
DO ~TakePartyItemNum("M_TPIG2",2)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG1",19)
!NumItemsPartyGT("M_TPIG2",1)
Global("M_TPDL10","LOCALS",1)~ THEN REPLY @1071 
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,8,1,0)~
GOTO 10
IF ~PartyGoldGT(999)
!NumItemsPartyGT("M_TPIG1",19)
!NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG3",0)
Global("M_TPDL10","LOCALS",1)~ THEN REPLY @1071 
DO ~TakePartyGold(1000)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG1",11)
Global("M_TPDL10","LOCALS",2)~ THEN REPLY @1071
DO ~TakePartyItemNum("M_TPIG1",12)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",11)
Global("M_TPDL10","LOCALS",2)~ THEN REPLY @1071
DO ~TakePartyItemNum("M_TPIG2",2)
GiveItemCreate("M_TPIG1",Player1,8,1,0)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG1",1)
!NumItemsPartyGT("M_TPIG2",11)
Global("M_TPDL10","LOCALS",2)~ THEN REPLY @1071 
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,8,1,0)
GiveItemCreate("M_TPIG1",Player1,8,1,0)~
GOTO 10
IF ~PartyGoldGT(599)
!NumItemsPartyGT("M_TPIG1",11)
!NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG3",0)
Global("M_TPDL10","LOCALS",2)~ THEN REPLY @1071
DO ~TakePartyGold(600)~
GOTO 10
IF ~~ THEN REPLY @1072
EXIT
END
//4
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 4
SAY @1030
IF ~~ THEN REPLY @1031 
GOTO 5
IF ~~ THEN REPLY @1032
DO ~SETGlobal("M_TPDL10","LOCALS",1)~
EXIT
END
//
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 5
SAY @1040 = @1041
IF ~~ THEN REPLY @1042 GOTO 6
END
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 6
SAY @1050 = @1051
IF ~NumItemsPartyGT("M_TPIG1",11)~ THEN REPLY @1052
DO ~TakePartyItemNum("M_TPIG1",12)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG1",11)~ THEN REPLY @1052
DO ~TakePartyItemNum("M_TPIG2",2)
GiveItemCreate("M_TPIG1",Player1,8,1,0)~
GOTO 10
IF ~NumItemsPartyGT("M_TPIG3",0)
!NumItemsPartyGT("M_TPIG1",1)
!NumItemsPartyGT("M_TPIG2",11)~ THEN REPLY @1052 
DO ~TakePartyItemNum("M_TPIG3",1)
GiveItemCreate("M_TPIG2",Player1,8,1,0)
GiveItemCreate("M_TPIG1",Player1,8,1,0)~
GOTO 10
IF ~PartyGoldGT(599)
!NumItemsPartyGT("M_TPIG1",11)
!NumItemsPartyGT("M_TPIG2",1)
!NumItemsPartyGT("M_TPIG3",0)~ THEN REPLY @1052
DO ~TakePartyGold(600)~
GOTO 10
IF ~~ THEN REPLY @1053
DO ~SETGlobal("M_TPDL10","LOCALS",2)~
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
IF ~~ THEN REPLY @1063
DO ~SETGlobal("M_TPDL10","LOCALS",3)~
EXIT
END
////SECOND MEET
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS3","GLOBAL",0)
Global("M_TPPS5","GLOBAL",0)~ THEN BEGIN 10A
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
IF ~~ THEN REPLY @1103
EXIT
END
////CHOICE
IF ~Global("M_TPDL10","LOCALS",3)
Global("M_TPPS3","GLOBAL",6)
GlobalLT("M_TPSS0","GLOBAL",8)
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
LevelGT(LastTalkedToBy(Myself),7)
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
LevelGT(LastTalkedToBy(Myself),7)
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
LevelGT(LastTalkedToBy(Myself),7)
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
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1114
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
GlobalLT("M_TPSS0","GLOBAL",8)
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
LevelGT(LastTalkedToBy(Myself),7)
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
LevelGT(LastTalkedToBy(Myself),7)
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
LevelGT(LastTalkedToBy(Myself),7)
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
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1114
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
GlobalLT("M_TPSS0","GLOBAL",8)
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
LevelGT(LastTalkedToBy(Myself),7)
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
LevelGT(LastTalkedToBy(Myself),7)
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
LevelGT(LastTalkedToBy(Myself),7)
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
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1124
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
GlobalLT("M_TPSS0","GLOBAL",8)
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
LevelGT(LastTalkedToBy(Myself),7)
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
Level(LastTalkedToBy(Myself),9)
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1122
DO ~ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS5","GLOBAL",3)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPPS0","GLOBAL",1)
LevelGT(LastTalkedToBy(Myself),7)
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
LevelGT(LastTalkedToBy(Myself),7)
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
GlobalLT("M_TPSS0","GLOBAL",8)~ THEN REPLY @1124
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
////技能等级高于8
IF ~Global("M_TPDL10","LOCALS",3)
OR(2)
Global("M_TPPS3","GLOBAL",6)
Global("M_TPPS5","GLOBAL",6)
GlobalGT("M_TPSS0","GLOBAL",7)~ THEN BEGIN 15
SAY @1150
IF ~~ THEN REPLY @1151
DO ~SETGlobal("M_TPPS5","GLOBAL",0)
SETGlobal("M_TPPS0","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)~
EXIT
END