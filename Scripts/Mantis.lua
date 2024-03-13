Mantis_Version = "vCENTCOM V3.0.6"
env.info("MantisRed "..Mantis_Version.." updated 03/13/2024")


--MANTIS:New(name, samprefix, ewrprefix, hq, coaltion, dynamic, awacs, EmOnOff, Padding)
RedMantis = MANTIS:New("RedMantis", "Red_SAM", "Red_EWR", "Red_HQ", "red", true, nil, true, 10)

--RedMantis:AddZones(AcceptZones, RejectZones, ConflictZones})
RedMantis:SetDetectInterval(15) --refresh interval in seconds
RedMantis:SetAdvancedMode(true, 90) --degrade when EWs and HQs are destroyed, percentage of performance at degraded
RedMantis:SetSAMRange(95) --percentage of max range to engage at
RedMantis:Debug(false) --enable debug messages
RedMantis:SetMaxActiveSAMs(6, 4, 2 ,5) --short range sams, mid range sams, long range sams, non-automode sams
RedMantis.automode = true --enable automatic type detection (used via naming, see MOOSE MANTIS docs)
RedMantis.autoshorad = true --enable automatic shorad for short range sites
RedMantis:Start() --start