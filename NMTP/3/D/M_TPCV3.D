BEGIN M_TPCV3
////表演开始
//诗人部分
IF ~Global("M_TPIS3","GLOBAL",1)
Global("M_TPPS13","LOCALS",1)
Global("M_TPPS13","GLOBAL",2)~ THEN BEGIN 1 
SAY @1000
IF ~Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @1010 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS13","GLOBAL",3)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),4)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @1020 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS13","GLOBAL",4)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),9)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @1030 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS13","GLOBAL",5)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),14)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @1040 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS13","GLOBAL",6)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),19)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @1050 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",8)
SETGlobal("M_TPPS13","GLOBAL",7)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~~ THEN REPLY @1060 
DO ~SETGlobal("M_TPPS13","GLOBAL",0)
DestroySelf()
~ EXIT
END
//盗贼部分
IF ~Global("M_TPIS3","GLOBAL",2)
Global("M_TPPS13","LOCALS",1)
Global("M_TPPS13","GLOBAL",2)~ THEN BEGIN 2 
SAY @2000
IF ~Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @2010 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS13","GLOBAL",3)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),4)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @2020 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS13","GLOBAL",4)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),9)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @2030 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS13","GLOBAL",5)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),14)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @2040 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS13","GLOBAL",6)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),19)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @2050 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",8)
SETGlobal("M_TPPS13","GLOBAL",7)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~~ THEN REPLY @2060 
DO ~SETGlobal("M_TPPS13","GLOBAL",0)
DestroySelf()
~ EXIT
END
//武僧部分
IF ~Global("M_TPIS3","GLOBAL",3)
Global("M_TPPS13","LOCALS",1)
Global("M_TPPS13","GLOBAL",2)~ THEN BEGIN 3 
SAY @3000
IF ~Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @3010 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",0)
SETGlobal("M_TPPS13","GLOBAL",3)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),4)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @3020 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",2)
SETGlobal("M_TPPS13","GLOBAL",4)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),9)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @3030 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",4)
SETGlobal("M_TPPS13","GLOBAL",5)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),14)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @3040 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",6)
SETGlobal("M_TPPS13","GLOBAL",6)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~LevelGT(LastSeenBy(MYSELF),19)
Global("M_TPPNPB","GLOBAL",0)~ THEN REPLY @3050 
DO ~
SETGlobal("M_TPPA","GLOBAL",0)
SETGlobal("M_TPNPA","GLOBAL",8)
SETGlobal("M_TPPS13","GLOBAL",7)
SETGlobal("M_TPP3B","GLOBAL",1)
SETGlobal("M_TPNP3B","GLOBAL",1)
SETGlobal("M_TPD20B","GLOBAL",1)
SETGlobal("M_TPP3V3","GLOBAL",1)
SETGlobal("M_TPPVNP","LOCALS",1)
ActionOverride(LastTalkedToBy(Myself),ChangeAIScript("M_TPPC",SPECIFICS))

SETGlobal("M_TPPNPL","GLOBAL",1)
DisplayStringHead(LastTalkedToBy(Myself),@65)
SETGlobal("M_TPD14B","GLOBAL",2)
DisplayStringHead(LastSeenBy(MYSELF),@100)
~ EXIT
IF ~~ THEN REPLY @3060 
DO ~SETGlobal("M_TPPS13","GLOBAL",0)
DestroySelf()
~ EXIT
END