Mantis_Version = "vCENTCOM V3.0.6"
env.info("MantisRed "..Mantis_Version.." updated 06/15/2023")


--MANTIS:New(name, samprefix, ewrprefix, hq, coaltion, dynamic, awacs, EmOnOff, Padding)
RedMantis = MANTIS:New("RedMantis", "Red_SAM", "Red_EWR", "Red_HQ", "red", true, nil, true, 10)

--RedMantis:AddZones(AcceptZones, RejectZones, ConflictZones})
RedMantis:SetDetectInterval(15)
RedMantis:SetAdvancedMode(true, 90)
RedMantis:SetSAMRange(95)
RedMantis:Debug(false)
RedMantis:SetMaxActiveSAMs(6, 4, 2 ,5)
RedMantis.automode = true
RedMantis.autoshorad = true
RedMantis:Start()

function RedMantis:OnAfterSeadSuppressionPlanned(From, Event, To, Group, Name, SuppressionStartTime, SuppressionEndTime)
  -- your code here - SAM site shutdown and evasion planned, but not yet executed
  -- Time entries relate to timer.getTime() - see https://wiki.hoggitworld.com/view/DCS_func_getTime
  --MESSAGE:New("Sead Suppression Planned"..Group:GetName(), 10):ToAll()
end

function RedMantis:OnAfterSeadSuppressionPlanned(From, Event, To, Group, Name, SuppressionStartTime, SuppressionEndTime)
  -- your code here - SAM site is emissions off and possibly moving
  --MESSAGE:New("Sead Suppression Activated"..Group:GetName(), 10):ToAll()
end