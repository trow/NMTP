BEGIN M_TPCV9
////Åëâ¿¿ªÊ¼
////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",1)~ THEN BEGIN 1 
SAY @1001
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII01",0)~ THEN REPLY @1002
DO ~
SETGlobal("M_TPPA","GLOBAL",8)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII01",0)~ THEN REPLY @1003
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000 
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",2)~ THEN BEGIN 2 
SAY @1004
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII02",0)~ THEN REPLY @1005 
DO ~
SETGlobal("M_TPPA","GLOBAL",8)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII02",19)~ THEN REPLY @1006 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",5)
NumItemsPartyGT("M_TPII02",0)~ THEN REPLY @1007 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS17","GLOBAL",5)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",3)~ THEN BEGIN 3 
SAY @1008
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",5)
NumItemsPartyGT("M_TPII03",0)~ THEN REPLY @1009 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",4)~ THEN BEGIN 4
SAY @1010
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("MISC7V",0)~ THEN REPLY @1011 
DO ~
SETGlobal("M_TPPA","GLOBAL",8)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("MISC7V",14)~ THEN REPLY @1012 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("MISC7V",2)~ THEN REPLY @1013 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",5)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",5)~ THEN BEGIN 5
SAY @1014
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII05",0)~ THEN REPLY @1015 
DO ~
SETGlobal("M_TPPA","GLOBAL",6)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",1)
NumItemsPartyGT("M_TPII05",9)~ THEN REPLY @1016 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII05",0)~ THEN REPLY @1017
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",5)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",6)~ THEN BEGIN 6
SAY @1018
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",5)
NumItemsPartyGT("M_TPII06",0)~ THEN REPLY @1019 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",7)~ THEN BEGIN 7
SAY @1020
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",5)
NumItemsPartyGT("M_TPII07",0)~ THEN REPLY @1021 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",8)~ THEN BEGIN 8
SAY @1022
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII08",0)~ THEN REPLY @1023 
DO ~
SETGlobal("M_TPPA","GLOBAL",6)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",1)
NumItemsPartyGT("M_TPII08",19)~ THEN REPLY @1024
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII08",0)~ THEN REPLY @1025
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",5)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",9)~ THEN BEGIN 9
SAY @1026
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",5)
NumItemsPartyGT("M_TPII09",0)~ THEN REPLY @1027 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",10)~ THEN BEGIN 10
SAY @1028
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII0A",0)~ THEN REPLY @1029 
DO ~
SETGlobal("M_TPPA","GLOBAL",8)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII0A",4)~ THEN REPLY @1030
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII0A",0)~ THEN REPLY @1031
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",5)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",11)~ THEN BEGIN 11
SAY @1032
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII0B",0)~ THEN REPLY @1033 
DO ~
SETGlobal("M_TPPA","GLOBAL",8)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",1)
NumItemsPartyGT("M_TPII0B",99)~ THEN REPLY @1034
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII0B",0)~ THEN REPLY @1035
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",5)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",12)~ THEN BEGIN 12
SAY @1036
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII0C",0)~ THEN REPLY @1037 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",13)~ THEN BEGIN 13
SAY @1038
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",1)
NumItemsPartyGT("MISC60",0)~ THEN REPLY @1039
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",14)~ THEN BEGIN 14
SAY @1040
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII0E",0)~ THEN REPLY @1041 
DO ~
SETGlobal("M_TPPA","GLOBAL",6)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII0E",199)~ THEN REPLY @1042
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",7)
NumItemsPartyGT("M_TPII0E",0)~ THEN REPLY @1043
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",8)
SETGlobal("M_TPPS17","GLOBAL",5)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",15)~ THEN BEGIN 15
SAY @1044
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII0F",0)~ THEN REPLY @1045
DO ~
SETGlobal("M_TPPA","GLOBAL",8)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII0F",0)~ THEN REPLY @1046
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",16)~ THEN BEGIN 16
SAY @1047
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII10",0)~ THEN REPLY @1048
DO ~
SETGlobal("M_TPPA","GLOBAL",8)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII10",0)~ THEN REPLY @1049
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",17)~ THEN BEGIN 17
SAY @1050
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII11",0)~ THEN REPLY @1051
DO ~
SETGlobal("M_TPPA","GLOBAL",6)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII11",0)~ THEN REPLY @1052
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)
Global("M_TPII","GLOBAL",18)~ THEN BEGIN 18
SAY @1053
IF ~Global("M_TPPNPB","GLOBAL",0)
NumItemsPartyGT("M_TPII12",0)~ THEN REPLY @1054
DO ~
SETGlobal("M_TPPA","GLOBAL",8)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS17","GLOBAL",3)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~Global("M_TPPNPB","GLOBAL",0)
GlobalGT("M_TPSS0","GLOBAL",3)
NumItemsPartyGT("M_TPII12",0)~ THEN REPLY @1055
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS17","GLOBAL",4)
SETGlobal("M_TPP2B","GLOBAL",1)
SETGlobal("M_TPNP2B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP2V2","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))
SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)

~ EXIT
IF ~~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
SETGlobal("M_TPII","GLOBAL",0)
SETGlobal("M_TPSS0","GLOBAL",0)
DestroySelf()
~ EXIT
END