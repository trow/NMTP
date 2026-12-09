BEGIN M_TPCN04
////¿ª³¡°×
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 1 
SAY @1000
IF ~GlobalLT("M_RNPC","LOCALS",60)~ THEN REPLY @1001
GOTO 2
IF ~GlobalGT("M_RNPC","LOCALS",59)~ THEN REPLY @1002
GOTO 2A
IF ~~ THEN REPLY @1009
DO ~ChangeAIScript("M_RNPC",SPECIFICS)~
EXIT
END
IF ~Global("M_TPDL10","LOCALS",2)~ THEN BEGIN 1A
SAY @1000
IF ~~ THEN REPLY @1003
GOTO 2B
IF ~~ THEN REPLY @1009
DO ~ChangeAIScript("M_RNPC",SPECIFICS)~
EXIT
END
////2
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 2 
SAY @1010
IF ~!Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @1011
JOURNAL @100
DO ~ChangeAIScript("M_RNPC",SPECIFICS)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
Global("M_RNPCG","LOCALS",0)~ THEN REPLY @1011
JOURNAL @100
DO ~ChangeAIScript("M_RNPC",SPECIFICS)
SETGlobal("M_TPPVNP","LOCALS",1)
SETGlobal("M_TPPNPL","GLOBAL",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPD14B","GLOBAL",1)
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS16","GLOBAL",1)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V3","GLOBAL",1)~
EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
Global("M_RNPCG","LOCALS",1)
~ THEN REPLY @1011
JOURNAL @100
DO ~ChangeAIScript("M_TPPVNP",SPECIFICS)
SETGlobal("M_TPPVNP","LOCALS",1)
SETGlobal("M_TPPNPL","GLOBAL",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPD14B","GLOBAL",1)
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS16","GLOBAL",1)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V3","GLOBAL",1)
~ EXIT
END
////2A
IF ~Global("M_TPDL10","LOCALS",0)~ THEN BEGIN 2A 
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
////2B
IF ~Global("M_TPDL10","LOCALS",2)~ THEN BEGIN 2B
SAY @1014 = @1015 = @1016 = @1017
IF ~~ THEN REPLY @1018
GOTO 3
END
////3
IF ~GlobalLT("M_TPDL10","LOCALS",3)~ THEN BEGIN 3 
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
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ApplySpellRES("M_RNPCA5",Myself)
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
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ApplySpellRES("M_RNPCA5",Myself)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPSF02",SPECIFICS))
SETGlobal("M_TPSF10","GLOBAL",1)
SETGlobal("M_TPPNPB","GLOBAL",1)
SETGlobal("M_TPPS13","GLOBAL",1)
~
EXIT
IF ~~ THEN REPLY @1022
DO ~SETGlobal("M_TPDL10","LOCALS",3)
ApplySpellRES("M_RNPCA5",Myself)~
EXIT
END
////SECOND
IF ~Global("M_TPDL10","LOCALS",3)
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
IF ~~ THEN REPLY @1042
EXIT
END
//Ñ¡Ôñ
IF ~Global("M_TPDL10","LOCALS",3)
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
IF ~Global("M_TPDL10","LOCALS",3)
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