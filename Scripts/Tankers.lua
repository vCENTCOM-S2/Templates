--In school I was always taught to comment your work so someone else can understand
--When I wrote this code only the computer and I understood it. Now only the computer understood it.
--Please increment the counter below for the next guy
--HoursWasted = 5

Tankers_Version = "vCENTCOM V3.0.2.1"
env.info("Tankers "..Tankers_Version.." updated 04/17/2023")

local Texaco1Zone = ZONE:FindByName("Texaco 1")
local Texaco2Zone = ZONE:FindByName("Texaco 2")
local Shell1Zone = ZONE:FindByName("Shell 1")
local Shell2Zone = ZONE:FindByName("Shell 2")
local AWACSZone = ZONE:FindByName("AWACS")

--Tanker Initial Vals
local tankersActive = {}
local clientTankerMenus = {}
local clientMasterMenus = {}

-- KC-135 squadrons
local ARS909 = SQUADRON:New("KC-135 Template", 99, "Texaco1") --Ops.Squadron#SQUADRON
ARS909:SetModex(100)
ARS909:SetCallsign(CALLSIGN.Tanker.Texaco,1)
ARS909:SetRadio(253.100)
ARS909:SetSkill(AI.Skill.EXCELLENT)
ARS909:AddMissionCapability({AUFTRAG.Type.TANKER}, 100)
ARS909:AddTacanChannel(51)
ARS909:SetTakeoffHot()
ARS909:SetDespawnAfterHolding()
ARS909:SetMissionRange(300)

local ARS909A = SQUADRON:New("KC-135 Template", 99, "Texaco2") --Ops.Squadron#SQUADRON
ARS909A:SetModex(200)
ARS909A:SetCallsign(CALLSIGN.Tanker.Texaco,2)
ARS909A:SetRadio(253.200)
ARS909A:SetSkill(AI.Skill.EXCELLENT)
ARS909A:AddMissionCapability({AUFTRAG.Type.TANKER}, 100)
ARS909A:AddTacanChannel(52)
ARS909A:SetTakeoffHot()
ARS909A:SetDespawnAfterHolding()
ARS909A:SetMissionRange(300)

-- KC-135MPRS squadrons
local ARS909M = SQUADRON:New("KC-135MPRS Template", 99, "Shell1") --Ops.Squadron#SQUADRON
ARS909M:SetModex(300)
ARS909M:SetCallsign(CALLSIGN.Tanker.Shell,1)
ARS909M:SetRadio(254.100)
ARS909M:SetSkill(AI.Skill.EXCELLENT)
ARS909M:AddMissionCapability({AUFTRAG.Type.TANKER}, 100)
ARS909M:AddTacanChannel(61)
ARS909M:SetTakeoffHot()
ARS909M:SetDespawnAfterHolding()
ARS909M:SetMissionRange(300)

local ARS909MA = SQUADRON:New("KC-130MPRS Template", 99, "Shell2") --Ops.Squadron#SQUADRON
ARS909MA:SetModex(400)
ARS909MA:SetCallsign(CALLSIGN.Tanker.Shell,2)
ARS909MA:SetRadio(254.200)
ARS909MA:SetSkill(AI.Skill.EXCELLENT)
ARS909MA:AddMissionCapability({AUFTRAG.Type.TANKER}, 100)
ARS909MA:AddTacanChannel(62)
ARS909MA:SetTakeoffHot()
ARS909MA:SetDespawnAfterHolding()
ARS909MA:SetMissionRange(300)


-- E-3 squadron
local AWS909 = SQUADRON:New("E3", 99, "Overlord") --Ops.Squadron#SQUADRON
AWS909:SetModex(100)
AWS909:SetCallsign(CALLSIGN.AWACS.Overlord,1)
AWS909:SetRadio(256.00)
AWS909:SetSkill(AI.Skill.EXCELLENT)
AWS909:AddMissionCapability({AUFTRAG.Type.AWACS}, 100)
AWS909:SetTakeoffHot()
AWS909:SetDespawnAfterHolding()
AWS909:SetMissionRange(300)

-- Airwings
local ARW181=AIRWING:New("AD Warehouse", "18th Operations Group") --Ops.AirWing#AIRWING
ARW181:SetAirbase(AIRBASE:FindByName("Al-Maktoum"))

local ARW182=AIRWING:New("AD Warehouse-1", "18th Operations Group") --Ops.AirWing#AIRWING
ARW182:SetAirbase(AIRBASE:FindByName("Abu-Dhabi"))

-- Add a patrol point for tankers with boom.
ARW181:AddPatrolPointTANKER(Texaco1Zone, 18000, 350, 090, 30, Unit.RefuelingSystem.BOOM_AND_RECEPTACLE)
-- Add a patrol point for tankers with boom.
ARW182:AddPatrolPointTANKER(Texaco2Zone, 20000, 200, 180, 30, Unit.RefuelingSystem.BOOM_AND_RECEPTACLE)
-- Add a patrol point for tanker with probe.
ARW181:AddPatrolPointTANKER(Shell1Zone, 15000, 300, 090, 30, Unit.RefuelingSystem.PROBE_AND_DROGUE)
-- Add a patrol point for tanker with probe.
ARW182:AddPatrolPointTANKER(Shell2Zone, 18000, 300, 330, 30, Unit.RefuelingSystem.PROBE_AND_DROGUE)
-- Add a patrol point for awacs
ARW181:AddPatrolPointAWACS(AWACSZone, 35000, 350, 080, 40)

-- Set number of tankers constantly in the air.
ARW181:SetNumberTankerBoom(1)
ARW181:SetNumberTankerProbe(1)
ARW181:SetNumberAWACS(1)

ARW182:SetNumberTankerBoom(1)
ARW182:SetNumberTankerProbe(1)

-- Add squadrons to airwing.
ARW181:AddSquadron(ARS909)
ARW182:AddSquadron(ARS909A)
ARW182:AddSquadron(ARS909MA)
ARW181:AddSquadron(ARS909M)
ARW181:AddSquadron(AWS909)

-- Start airwing.
ARW181:Start()
ARW182:Start()

----Define the client to have the menu
local SetClientInit = SET_CLIENT:New():FilterCoalitions("blue"):FilterActive():FilterStart()
local SetClientMaster = SET_CLIENT:New():FilterCoalitions("blue"):FilterActive():FilterStart()

----Menus for the client
function CreateTankers(BlueMenuGroup, client1)
	local TXO1 = MENU_GROUP:New(BlueMenuGroup, tankersActive["TXO1"]:GetGroup():GetCallsign(), clientMasterMenus[client1:GetName()]["TXO"])
	clientTankerMenus[client1:GetName()]["TXO1"] = TXO1

	local TXO1SPD = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Speed", TXO1)
	local TXO1SPD1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "200 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 200, BlueMenuGroup)
	local TXO1SPD2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "220 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 220, BlueMenuGroup)
	local TXO1SPD3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "240 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 240, BlueMenuGroup)
	local TXO1SPD4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "260 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 260, BlueMenuGroup)
	local TXO1SPD5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "280 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 280, BlueMenuGroup)
	local TXO1SPD6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "300 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 300, BlueMenuGroup)
	local TXO1SPD7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "320 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 320, BlueMenuGroup)
	local TXO1SPD8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "340 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 340, BlueMenuGroup)

	local TXO1ALT = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Altitude", TXO1)
	local TXO1ALT1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "10,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 10000, BlueMenuGroup)
	local TXO1ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 12000, BlueMenuGroup)
	local TXO1ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 12000, BlueMenuGroup)
	local TXO1ALT3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "14,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 14000, BlueMenuGroup)
	local TXO1ALT4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "16,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 16000, BlueMenuGroup)
	local TXO1ALT5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "20,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 20000, BlueMenuGroup)
	local TXO1ALT6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "22,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 22000, BlueMenuGroup)
	local TXO1ALT7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "24,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 24000, BlueMenuGroup)
	local TXO1ALT8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "26,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 26000, BlueMenuGroup)

	local TXO1CUR = MENU_GROUP_COMMAND:New(BlueMenuGroup, "Get Tanker Info", TXO1, tankergrp, tankersActive["TXO1"], BlueMenuGroup)


	local SHL1 = MENU_GROUP:New(BlueMenuGroup, tankersActive["SHL1"]:GetGroup():GetCallsign(), clientMasterMenus[client1:GetName()]["SHL"])
	clientTankerMenus[client1:GetName()]["SHL1"] = SHL1

	local SHL1SPD = MENU_GROUP:New(BlueMenuGroup,"Change Tanker Speed", SHL1)
	local SHL1SPD1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "200 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 200, BlueMenuGroup)
	local SHL1SPD2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "220 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 220, BlueMenuGroup)
	local SHL1SPD3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "240 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 240, BlueMenuGroup)
	local SHL1SPD4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "260 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 260, BlueMenuGroup)
	local SHL1SPD5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "280 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 280, BlueMenuGroup)
	local SHL1SPD6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "300 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 300, BlueMenuGroup)
	local SHL1SPD7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "320 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 320, BlueMenuGroup)
	local SHL1SPD8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "340 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 340, BlueMenuGroup)

	local SHL1ALT = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Altitude", SHL1)
	local SHL1ALT1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "10,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 10000, BlueMenuGroup)
	local SHL1ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 12000, BlueMenuGroup)
	local SHL1ALT3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "14,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 14000, BlueMenuGroup)
	local SHL1ALT4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "16,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 16000, BlueMenuGroup)
	local SHL1ALT5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "20,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 20000, BlueMenuGroup)
	local SHL1ALT6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "22,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 22000, BlueMenuGroup)
	local SHL1ALT7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "24,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 24000, BlueMenuGroup)
	local SHL1ALT8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "26,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 26000, BlueMenuGroup)

	local SHL1CUR = MENU_GROUP_COMMAND:New(BlueMenuGroup, "Get Tanker Info", SHL1, tankergrp, tankersActive["SHL1"], BlueMenuGroup)


	local TXO2 = MENU_GROUP:New(BlueMenuGroup, tankersActive["TXO2"]:GetGroup():GetCallsign(), clientMasterMenus[client1:GetName()]["TXO"])
	clientTankerMenus[client1:GetName()]["TXO2"] = TXO2

	local TXO2SPD = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Speed", TXO2)
	local TXO2SPD1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "200 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 200, BlueMenuGroup)
	local TXO2SPD2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "220 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 220, BlueMenuGroup)
	local TXO2SPD3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "240 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 240, BlueMenuGroup)
	local TXO2SPD4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "260 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 260, BlueMenuGroup)
	local TXO2SPD5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "280 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 280, BlueMenuGroup)
	local TXO2SPD6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "300 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 300, BlueMenuGroup)
	local TXO2SPD7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "320 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 320, BlueMenuGroup)
	local TXO2SPD8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "340 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 340, BlueMenuGroup)

	local TXO2ALT = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Altitude", TXO2)
	local TXO2ALT1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "10,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 10000, BlueMenuGroup)
	local TXO2ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 12000, BlueMenuGroup)
	local TXO2ALT3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "14,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 14000, BlueMenuGroup)
	local TXO2ALT4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "16,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 16000, BlueMenuGroup)
	local TXO2ALT5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "20,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 20000, BlueMenuGroup)
	local TXO2ALT6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "22,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 22000, BlueMenuGroup)
	local TXO2ALT7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "24,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 24000, BlueMenuGroup)
	local TXO2ALT8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "26,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 26000, BlueMenuGroup)

	local TXO2CUR = MENU_GROUP_COMMAND:New(BlueMenuGroup, "Get Tanker Info", TXO2, tankergrp, tankersActive["TXO2"], BlueMenuGroup)


	local SHL2 = MENU_GROUP:New(BlueMenuGroup, tankersActive["SHL2"]:GetGroup():GetCallsign(), clientMasterMenus[client1:GetName()]["SHL"])
	clientTankerMenus[client1:GetName()]["SHL2"] = SHL2

	local SHL2SPD = MENU_GROUP:New(BlueMenuGroup,"Change Tanker Speed", SHL2)
	local SHL2SPD1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "200 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 200, BlueMenuGroup)
	local SHL2SPD2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "220 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 220, BlueMenuGroup)
	local SHL2SPD3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "240 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 240, BlueMenuGroup)
	local SHL2SPD4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "260 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 260, BlueMenuGroup)
	local SHL2SPD5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "280 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 280, BlueMenuGroup)
	local SHL2SPD6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "300 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 300, BlueMenuGroup)
	local SHL2SPD7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "320 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 320, BlueMenuGroup)
	local SHL2SPD8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "340 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 340, BlueMenuGroup)

	local SHL2ALT = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Altitude", SHL2)
	local SHL2ALT1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "10,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 10000, BlueMenuGroup)
	local SHL2ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 12000, BlueMenuGroup)
	local SHL2ALT3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "14,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 14000, BlueMenuGroup)
	local SHL2ALT4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "16,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 16000, BlueMenuGroup)
	local SHL2ALT5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "20,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 20000, BlueMenuGroup)
	local SHL2ALT6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "22,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 22000, BlueMenuGroup)
	local SHL2ALT7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "24,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 24000, BlueMenuGroup)
	local SHL2ALT8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "26,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 26000, BlueMenuGroup)

	local SHL2CUR = MENU_GROUP_COMMAND:New(BlueMenuGroup, "Get Tanker Info", SHL2, tankergrp, tankersActive["SHL2"], BlueMenuGroup)
end

----Menus for the client
function InitTankerMenu()
	SetClientInit:ForEachClient(
	function(client1)
		if (client1 ~= nil) and (client1:IsAlive()) then
			local group1 = client1:GetGroup()
			local BlueMenuGroup = group1

			clientTankerMenus[client1:GetName()] = {}
			clientMasterMenus[client1:GetName()] = {}

			local TC = MENU_GROUP:New(BlueMenuGroup, "Tanker Controls")
			local TXOM = MENU_GROUP:New(BlueMenuGroup,"Texaco Tankers", TC)
			local SHLM = MENU_GROUP:New(BlueMenuGroup,"Shell Tankers", TC)

			clientMasterMenus[client1:GetName()]["TXO"] = TXOM
			clientMasterMenus[client1:GetName()]["SHL"] = SHLM

			pcall(CreateTankers, BlueMenuGroup, client1)

			SetClientInit:Remove(client1:GetName(), true)
		end
	end)
	timer.scheduleFunction(InitTankerMenu, nil,timer.getTime() + 1)
end

function UpdateTankerMenu(Tanker)
	SetClientMaster:ForEachClient(
	function(client1)
		if (client1 ~= nil) and (client1:IsAlive()) then
			local group1 = client1:GetGroup()
			local BlueMenuGroup = group1

			pcall(function()
				clientTankerMenus[client1:GetName()][Tanker]:Remove()
			end)

			pcall(CreateTankers, BlueMenuGroup, client1)
		end
	end)
end

InitTankerMenu()

--Change Tanker Altitude Based on User Input
function chgalt(tgroup, altitude, BlueMenuGroup)
	local cmission = tgroup:GetMissionCurrent()
	tgroup:SetAltitude(altitude, true)
	local altmsg = "Tanker changing altitude to ".. altitude.. "FT" 
	MessagePlayer = MESSAGE:New(altmsg, 12, nil)
	MessagePlayer:ToGroup(BlueMenuGroup)
end

--Change Tanker Speed Based on User Input
function chgspd(tgroup, speed, BlueMenuGroup)
	local cmission = tgroup:GetMissionCurrent()
	tgroup:SetSpeed(speed, true, true)
	local spdmsg = "Tanker changing speed to ".. speed.. " Knots" 
	MessagePlayer = MESSAGE:New( spdmsg, 12, nil )
	MessagePlayer:ToGroup(BlueMenuGroup)
end

--Tanker status message function
function tankergrp(tgroup, BlueMenuGroup)
	local tanker = tgroup:GetGroup()
	local callsign = tanker:GetCallsign()
	local unitname = tanker:GetFirstUnitAlive()
	local misalt = tgroup:GetCruiseAltitude()
	local rfuel = math.floor(tgroup:GetFuelMin()+0.5)
	local TankrPos = tanker:GetCoordinate()
	local TankrAlt = tanker:GetAltitude()  -- Return altitude (m) of COORDINATE
	local TankrSpd = math.floor(unitname:GetVelocityKNOTS())	-- Return velocity (m/s) of COORDINATE
	local AltFt = math.floor(TankrAlt * 3.281)
	local TankerMsg = "\n".. "Tanker: ".. callsign.. "\n".. "Ground Speed: ".. TankrSpd.. " Knots".. "\n".. "Current Altitude: ".. AltFt.. " FT".. "\n".. "Fuel Remaining: ".. rfuel.. "%".. "\n"
	MessagePlayer = MESSAGE:New(TankerMsg, 12, nil)
	MessagePlayer:ToGroup(BlueMenuGroup)
end

--- Function called each time a flight group goes on a mission. Can be used to fine tune.
function ARW181:OnAfterFlightOnMission(From, Event, To, Flightgroup, Mission)
	local flightgroup=Flightgroup --Ops.FlightGroup#FLIGHTGROUP
	local tanker = flightgroup:GetGroup() -- Wrapper.Group#GROUP
	local tankername = tanker:GetName()

	if string.find(tankername, "Texaco", 1, true) then
	  tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Texaco,1)
	  tanker:GetUnit(1):CommandSetFrequency(253.100,radio.modulation.AM)
	  flightgroup:SwitchTACAN(51,"TX1",nil,"Y")
	  flightgroup:SetDefaultImmortal(true)
	  flightgroup:SetDefaultInvisible(true)
	  flightgroup:SwitchImmortal(true)
	  flightgroup:SwitchInvisible(true)
	  flightgroup:SetFuelLowThreshold(10)
	  tankersActive["TXO1"] = flightgroup
	  UpdateTankerMenu("TXO1")
	elseif string.find(tankername, "Shell", 1, true) then
	  tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Shell,1)
	  tanker:GetUnit(1):CommandSetFrequency(254.100,radio.modulation.AM)
	  flightgroup:SwitchTACAN(61,"SH1",nil,"Y")
	  flightgroup:SetDefaultImmortal(true)
	  flightgroup:SetDefaultInvisible(true)
	  flightgroup:SwitchImmortal(true)
	  flightgroup:SwitchInvisible(true)
	  flightgroup:SetFuelLowThreshold(10)
	  tankersActive["SHL1"] = flightgroup
	  UpdateTankerMenu("SHL1")
	else
	  tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.AWACS.Overlord,1)
	  tanker:GetUnit(1):CommandSetFrequency(256.00,radio.modulation.AM)
	  flightgroup:SetDefaultEPLRS(true)
	  flightgroup:SetDefaultEmission(true)
	  flightgroup:SetDefaultImmortal(true)
	  flightgroup:SetDefaultInvisible(true)
	  flightgroup:SwitchImmortal(true)
	  flightgroup:SwitchInvisible(true)
	  flightgroup:SetFuelLowThreshold(10)
	end
  end

  function ARW182:OnAfterFlightOnMission(From, Event, To, Flightgroup, Mission)
	local flightgroup=Flightgroup --Ops.FlightGroup#FLIGHTGROUP
	local tanker = flightgroup:GetGroup() -- Wrapper.Group#GROUP
	local tankername = tanker:GetName()

	if string.find(tankername, "Texaco", 1, true) then
	  tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Texaco,2)
	  tanker:GetUnit(1):CommandSetFrequency(253.200,radio.modulation.AM)
	  flightgroup:SwitchTACAN(52,"TX2",nil,"Y")
	  flightgroup:SetDefaultImmortal(true)
	  flightgroup:SetDefaultInvisible(true)
	  flightgroup:SwitchImmortal(true)
	  flightgroup:SwitchInvisible(true)
	  flightgroup:SetFuelLowThreshold(10)
	  tankersActive["TXO2"] = flightgroup
	  UpdateTankerMenu("TXO2")
	else
	  tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Shell,2)
	  tanker:GetUnit(1):CommandSetFrequency(254.200,radio.modulation.AM)
	  flightgroup:SwitchTACAN(62,"SH2",nil,"Y")
	  flightgroup:SetDefaultImmortal(true)
	  flightgroup:SetDefaultInvisible(true)
	  flightgroup:SwitchImmortal(true)
	  flightgroup:SwitchInvisible(true)
	  flightgroup:SetFuelLowThreshold(10)
	  tankersActive["SHL2"] = flightgroup
	  UpdateTankerMenu("SHL2")
	end
	UpdateTankerMenu()
  end