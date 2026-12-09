BEGIN M_TPCVB
////Åëâ¿¿ªÊ¼
////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPS17","LOCALS",1)
Global("M_TPPS17","GLOBAL",2)~ THEN BEGIN 1 
SAY @1001
IF ~Global("M_TPPNPB","GLOBAL",0)

PartyHasItem("BOOK88")
PartyHasItem("MISC1I")
PartyGoldGT(19)~ THEN REPLY @1002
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
SETGlobal("M_TPDL10","LOCALS",1)
TakePartyGold(20)
TakePartyItemNum("MISC1I",1)
~ EXIT
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPNPB","GLOBAL",0)

PartyHasItem("BOOK88")
PartyGoldGT(19)~ THEN REPLY @1003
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
SETGlobal("M_TPDL10","LOCALS",2)
TakePartyGold(20)
~ EXIT
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPNPB","GLOBAL",0)

PartyHasItem("BOOK88")
PartyGoldGT(4)~ THEN REPLY @1004
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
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
SETGlobal("M_TPDL10","LOCALS",3)
TakePartyGold(5)
~ EXIT
///////////////////////////////////////////////////////////////////////////
IF ~Global("M_TPPNPB","GLOBAL",0)

PartyHasItem("BOOK93")
PartyGoldGT(29)~ THEN REPLY @1005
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
SETGlobal("M_TPDL10","LOCALS",4)
TakePartyGold(30)
~ EXIT
///////////////////////////////////////////////////////////////////////////
IF ~InMyArea("M_TPCN06")~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
ApplySpellRES("m_tpDL20","M_TPCN06")
DestroySelf()~ EXIT
IF ~InMyArea("M_TPCN07")~ THEN REPLY @1000
DO ~SETGlobal("M_TPPS17","GLOBAL",0)
ApplySpellRES("m_tpDL20","M_TPCN07")
DestroySelf()~ EXIT
END