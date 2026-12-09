BEGIN M_TPIB1
////辩论结果
////LOST
IF ~Global("M_TPPS3","GLOBAL",6)
Global("M_TPDIB1","GLOBAL",2)
Global("M_TPIB2","GLOBAL",1)
!PartyHasItem("M_TPIB1")
~ THEN BEGIN LOST 
SAY @1002 
IF ~~ THEN DO ~SETGlobal("M_TPPNPB","GLOBAL",0)
SETGlobal("M_TPDIB1","GLOBAL",3)
SETGlobal("M_TPPS3","GLOBAL",0)
SETGlobal("M_TPIB2","GLOBAL",3)
~ EXIT
END
//S3结果
IF ~Global("M_TPPS3","GLOBAL",6)
Global("M_TPDIB1","GLOBAL",2)
Global("M_TPIB2","GLOBAL",1)
PartyHasItem("M_TPIB1")
~ THEN BEGIN 2000 
SAY @2000 
IF ~~ THEN DO ~SETGlobal("M_TPPNPB","GLOBAL",0)
TakePartyItem("M_TPIB1")
SETGlobal("M_TPDIB1","GLOBAL",3)
SETGlobal("M_TPPS3","GLOBAL",0)
SETGlobal("M_TPIB2","GLOBAL",2)
SetGlobalTimer("M_TPTIB1","GLOBAL",6)
~ EXIT
END
IF ~Global("M_TPPS3","GLOBAL",4)
Global("M_TPDIB1","GLOBAL",2)
Global("M_TPIB2","GLOBAL",1)
~ THEN BEGIN 2020 
SAY @2020 
IF ~~ THEN DO ~SETGlobal("M_TPPNPB","GLOBAL",0)
SETGlobal("M_TPDIB1","GLOBAL",3)
SETGlobal("M_TPPS3","GLOBAL",0)
SETGlobal("M_TPIB2","GLOBAL",3)
~ EXIT
END
////唬骗开始
IF ~Global("M_TPDIB1","GLOBAL",2)
Global("M_TPIB2","GLOBAL",1)~ THEN BEGIN 1000 
SAY @1000
IF ~Global("M_TPDIB2","GLOBAL",2)
Global("M_TPPNPB","GLOBAL",0)
~ THEN REPLY @1001 
DO ~
SETGlobal("M_TPDIB1","GLOBAL",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",2)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",1)
SETGlobal("M_TPPA","GLOBAL",2)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS3","GLOBAL",1)
ActionOverride(LastTalkedToBy(Myself),ForceSpellRES("M_TPPS3",Myself))
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V2","GLOBAL",1)
SetGlobalTimer("M_TPTDW","GLOBAL",6)
~ EXIT
IF ~Global("M_TPDIB2","GLOBAL",1)
Global("M_TPPNPB","GLOBAL",0)
~ THEN REPLY @1001 
DO ~
SETGlobal("M_TPDIB1","GLOBAL",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",2)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",1)
SETGlobal("M_TPPA","GLOBAL",2)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS3","GLOBAL",1)
ActionOverride(LastTalkedToBy(Myself),ForceSpellRES("M_TPPS3",Myself))
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V2","GLOBAL",1)
SetGlobalTimer("M_TPTDW","GLOBAL",6)
~ EXIT
IF ~Global("M_TPDIB2","GLOBAL",0)
Global("M_TPPNPB","GLOBAL",0)
~ THEN REPLY @1001 
DO ~
SETGlobal("M_TPDIB1","GLOBAL",3)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",2)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",1)
SETGlobal("M_TPPA","GLOBAL",2)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS3","GLOBAL",1)
ActionOverride(LastTalkedToBy(Myself),ForceSpellRES("M_TPPS3",Myself))
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V2","GLOBAL",1)
SetGlobalTimer("M_TPTDW","GLOBAL",6)
~ EXIT
IF ~~ THEN REPLY @1003
DO ~SETGlobal("M_TPDIB1","GLOBAL",0)
SETGlobal("M_TPIB2","GLOBAL",4)
~ EXIT
END
