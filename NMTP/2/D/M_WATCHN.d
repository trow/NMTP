APPEND MONKEN
IF WEIGHT #-1 ~OR(21)
AreaCheck("AR3700")
AreaCheck("AR3701")
AreaCheck("AR3702")
AreaCheck("AR3703")
AreaCheck("AR3704")
AreaCheck("AR3705")
AreaCheck("AR3706")
AreaCheck("AR3707")
AreaCheck("AR3708")
AreaCheck("AR3709")
AreaCheck("AR3710")
AreaCheck("AR3800")
AreaCheck("AR3801")
AreaCheck("AR3802")
AreaCheck("AR3803")
AreaCheck("AR3804")
AreaCheck("AR3805")
AreaCheck("AR3806")
AreaCheck("AR3807")
AreaCheck("AR3808")
AreaCheck("AR3809")
Global("M_TPLSB","GLOBAL",-1)~ THEN BEGIN DLSB
SAY @1
IF ~~ THEN DO ~SETGlobal("M_TPLSB","GLOBAL",0)
EscapeArea()
~ EXIT
END
END