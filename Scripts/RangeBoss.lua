RangeBoss_Version = "vCENTCOM V3.0.0"
env.info("Range "..RangeBoss_Version.." updated 06/5/2023")


StaticRange1=RANGE:New("Static Range 1")
StaticRange1:SetRangeZone(ZONE:New("Static Range 1"))
StaticRange1:AddBombingTargets({"Range5ACircle1", "Range5ACircle2", "Range5ACircle3", "Range5ACircle4"}, 50)
StaticRange1:AddStrafePit({"Range5AStrafe1"}, nil, nil, nil, true, 20, StaticRange1:GetFoullineDistance("Range5AStrafe1", "Range5AFoulLine1"))
StaticRange1:AddStrafePit({"Range5AStrafe2"}, nil, nil, nil, true, 20, StaticRange1:GetFoullineDistance("Range5AStrafe2", "Range5AFoulLine2"))
StaticRange1:SetDefaultPlayerSmokeBomb(false)
StaticRange1:TrackBombsON(true)
StaticRange1:TrackMissilesON(true)
StaticRange1:TrackRocketsON(true)
StaticRange1:SetFunkManOn()
mySocket=SOCKET:New()
mySocket:SendText("PG Rangeboss to Paddles")
--On the Caucuses map, but not deployment map
--StaticRange1:SetRangeControl(250.000)
--StaticRange1:SetInstructorRadio(250.000)
--StaticRange1:SetSoundfilesPath("C/Scripts/Range Soundfiles/")
--StaticRange1:SetAutosaveOn()
StaticRange1:Start()