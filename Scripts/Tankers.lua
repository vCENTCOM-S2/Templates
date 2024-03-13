Tankers_Version = "vCENTCOM V3.0.2.1"
env.info("Tankers "..Tankers_Version.." updated 03/13/2024")

--setup zones from miz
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
local ARS909 = SQUADRON:New("KC-135 Template", 99, "Texaco1") --create new squadron from given template with number of aircraft and name
ARS909:SetModex(100) --set modex
ARS909:SetCallsign(CALLSIGN.Tanker.Texaco, 1) --set tanker callsign
ARS909:SetRadio(253.100) --set freq
ARS909:SetSkill(AI.Skill.EXCELLENT) --set skill
ARS909:AddMissionCapability({AUFTRAG.Type.TANKER}, 100) --set mission and performance
ARS909:AddTacanChannel(51) --set tacan
ARS909:SetTakeoffHot() --set takeoff type
ARS909:SetDespawnAfterHolding() --set despawn to avoid performace issues
ARS909:SetMissionRange(300) --set range from airfield mission location can be within

local ARS909A = SQUADRON:New("KC-135 Template", 99, "Texaco2") --create new squadron from given template with number of aircraft and name
ARS909A:SetModex(200) --set modex
ARS909A:SetCallsign(CALLSIGN.Tanker.Texaco, 2) --set tanker callsign
ARS909A:SetRadio(253.200) --set freq
ARS909A:SetSkill(AI.Skill.EXCELLENT) --set skill
ARS909A:AddMissionCapability({AUFTRAG.Type.TANKER}, 100) --set mission and performance
ARS909A:AddTacanChannel(52) --set tacan
ARS909A:SetTakeoffHot() --set takeoff type
ARS909A:SetDespawnAfterHolding() --set despawn to avoid performace issues
ARS909A:SetMissionRange(300) --set range from airfield mission location can be within

-- KC-135MPRS squadrons
local ARS909M = SQUADRON:New("KC-135MPRS Template", 99, "Shell1") --create new squadron from given template with number of aircraft and name
ARS909M:SetModex(300) --set modex
ARS909M:SetCallsign(CALLSIGN.Tanker.Shell, 1) --set tanker callsign
ARS909M:SetRadio(254.100) --set freq
ARS909M:SetSkill(AI.Skill.EXCELLENT) --set skill
ARS909M:AddMissionCapability({AUFTRAG.Type.TANKER}, 100) --set mission and performance
ARS909M:AddTacanChannel(61) --set tacan
ARS909M:SetTakeoffHot() --set takeoff type
ARS909M:SetDespawnAfterHolding() --set despawn to avoid performace issues
ARS909M:SetMissionRange(300) --set range from airfield mission location can be within

local ARS909MA = SQUADRON:New("KC-130MPRS Template", 99, "Shell2") --create new squadron from given template with number of aircraft and name
ARS909MA:SetModex(400) --set modex
ARS909MA:SetCallsign(CALLSIGN.Tanker.Shell, 2) --set tanker callsign
ARS909MA:SetRadio(254.200) --set freq
ARS909MA:SetSkill(AI.Skill.EXCELLENT) --set skill
ARS909MA:AddMissionCapability({AUFTRAG.Type.TANKER}, 100) --set mission and performance
ARS909MA:AddTacanChannel(62) --set tacan
ARS909MA:SetTakeoffHot() --set takeoff type
ARS909MA:SetDespawnAfterHolding() --set despawn to avoid performace issues
ARS909MA:SetMissionRange(300) --set range from airfield mission location can be within

-- E-3 squadron
local AWS909 = SQUADRON:New("E3", 99, "Overlord") --create new squadron from given template with number of aircraft and name
AWS909:SetModex(100) --set modex
AWS909:SetCallsign(CALLSIGN.AWACS.Overlord, 1) --set awacs callsign
AWS909:SetRadio(256.00) --set freq
AWS909:SetSkill(AI.Skill.EXCELLENT) --set skill
AWS909:AddMissionCapability({AUFTRAG.Type.AWACS}, 100) --set mission and performance
AWS909:SetTakeoffHot() --set takeoff type
AWS909:SetDespawnAfterHolding() --set despawn to avoid performace issues
AWS909:SetMissionRange(300) --set range from airfield mission location can be within

-- Airwings
local ARW181=AIRWING:New("AD Warehouse", "18th Operations Group") --New(Object name they work with that must be static object on map, name of the airwing)
ARW181:SetAirbase(AIRBASE:FindByName("Al-Maktoum")) --set airbase

local ARW182=AIRWING:New("AD Warehouse-1", "18th Operations Group") --New(Object name they work with that must be static object on map, name of the airwing)
ARW182:SetAirbase(AIRBASE:FindByName("Abu-Dhabi")) --set airbase

-- Add a patrol point for tankers with boom.
ARW181:AddPatrolPointTANKER(Texaco1Zone, 18000, 350, 090, 30, Unit.RefuelingSystem.BOOM_AND_RECEPTACLE) --set zone, altitude, speed, heading from zone, leg length, tanker type
-- Add a patrol point for tankers with boom.
ARW182:AddPatrolPointTANKER(Texaco2Zone, 20000, 200, 180, 30, Unit.RefuelingSystem.BOOM_AND_RECEPTACLE) --set zone, altitude, speed, heading from zone, leg length, tanker type
-- Add a patrol point for tanker with probe.
ARW181:AddPatrolPointTANKER(Shell1Zone, 15000, 300, 090, 30, Unit.RefuelingSystem.PROBE_AND_DROGUE) --set zone, altitude, speed, heading from zone, leg length, tanker type
-- Add a patrol point for tanker with probe.
ARW182:AddPatrolPointTANKER(Shell2Zone, 18000, 300, 330, 30, Unit.RefuelingSystem.PROBE_AND_DROGUE) --set zone, altitude, speed, heading from zone, leg length, tanker type
-- Add a patrol point for awacs
ARW181:AddPatrolPointAWACS(AWACSZone, 35000, 350, 080, 40) --set zone, altitude, speed, heading from zone, leg length

-- Set number of tankers constantly in the air per airwing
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
local SetClientInit = SET_CLIENT:New():FilterCoalitions("blue"):FilterActive():FilterStart() --set of clients who havent had initialization yet
local SetClientMaster = SET_CLIENT:New():FilterCoalitions("blue"):FilterActive():FilterStart() --all clients

----Menus for the client
function CreateTankers(BlueMenuGroup, client1)
	local TXO1 = MENU_GROUP:New(BlueMenuGroup, tankersActive["TXO1"]:GetGroup():GetCallsign(), clientMasterMenus[client1:GetName()]["TXO"]) --create menu for group, tanker based on clients master menu
	clientTankerMenus[client1:GetName()]["TXO1"] = TXO1 --store tanker menu created for each client by name and tanker

	local TXO1SPD = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Speed", TXO1) --create menu for tanker speeds
	--create tanker speed commands
	local TXO1SPD1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "200 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 200, BlueMenuGroup)
	local TXO1SPD2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "220 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 220, BlueMenuGroup)
	local TXO1SPD3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "240 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 240, BlueMenuGroup)
	local TXO1SPD4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "260 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 260, BlueMenuGroup)
	local TXO1SPD5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "280 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 280, BlueMenuGroup)
	local TXO1SPD6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "300 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 300, BlueMenuGroup)
	local TXO1SPD7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "320 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 320, BlueMenuGroup)
	local TXO1SPD8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "340 Knots", TXO1SPD, chgspd, tankersActive["TXO1"], 340, BlueMenuGroup)

	local TXO1ALT = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Altitude", TXO1) --create menu for tanker altitude
	--create tanker altitude commands
	local TXO1ALT1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "10,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 10000, BlueMenuGroup)
	local TXO1ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 12000, BlueMenuGroup)
	local TXO1ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 12000, BlueMenuGroup)
	local TXO1ALT3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "14,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 14000, BlueMenuGroup)
	local TXO1ALT4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "16,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 16000, BlueMenuGroup)
	local TXO1ALT5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "20,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 20000, BlueMenuGroup)
	local TXO1ALT6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "22,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 22000, BlueMenuGroup)
	local TXO1ALT7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "24,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 24000, BlueMenuGroup)
	local TXO1ALT8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "26,000 ft", TXO1ALT, chgalt, tankersActive["TXO1"], 26000, BlueMenuGroup)

	local TXO1CUR = MENU_GROUP_COMMAND:New(BlueMenuGroup, "Get Tanker Info", TXO1, tankergrp, tankersActive["TXO1"], BlueMenuGroup) --create command to get tanker params


	local SHL1 = MENU_GROUP:New(BlueMenuGroup, tankersActive["SHL1"]:GetGroup():GetCallsign(), clientMasterMenus[client1:GetName()]["SHL"]) --create menu for group, tanker based on clients master menu
	clientTankerMenus[client1:GetName()]["SHL1"] = SHL1 --store tanker menu created for each client by name and tanker

	local SHL1SPD = MENU_GROUP:New(BlueMenuGroup,"Change Tanker Speed", SHL1) --create menu for tanker speeds
	--create tanker speed commands
	local SHL1SPD1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "200 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 200, BlueMenuGroup)
	local SHL1SPD2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "220 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 220, BlueMenuGroup)
	local SHL1SPD3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "240 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 240, BlueMenuGroup)
	local SHL1SPD4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "260 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 260, BlueMenuGroup)
	local SHL1SPD5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "280 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 280, BlueMenuGroup)
	local SHL1SPD6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "300 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 300, BlueMenuGroup)
	local SHL1SPD7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "320 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 320, BlueMenuGroup)
	local SHL1SPD8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "340 Knots", SHL1SPD, chgspd, tankersActive["SHL1"], 340, BlueMenuGroup)

	local SHL1ALT = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Altitude", SHL1) --create menu for tanker altitude
	--create tanker altitude commands
	local SHL1ALT1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "10,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 10000, BlueMenuGroup)
	local SHL1ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 12000, BlueMenuGroup)
	local SHL1ALT3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "14,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 14000, BlueMenuGroup)
	local SHL1ALT4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "16,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 16000, BlueMenuGroup)
	local SHL1ALT5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "20,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 20000, BlueMenuGroup)
	local SHL1ALT6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "22,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 22000, BlueMenuGroup)
	local SHL1ALT7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "24,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 24000, BlueMenuGroup)
	local SHL1ALT8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "26,000 ft", SHL1ALT, chgalt, tankersActive["SHL1"], 26000, BlueMenuGroup)

	local SHL1CUR = MENU_GROUP_COMMAND:New(BlueMenuGroup, "Get Tanker Info", SHL1, tankergrp, tankersActive["SHL1"], BlueMenuGroup) --create command to get tanker params


	local TXO2 = MENU_GROUP:New(BlueMenuGroup, tankersActive["TXO2"]:GetGroup():GetCallsign(), clientMasterMenus[client1:GetName()]["TXO"]) --create menu for group, tanker based on clients master menu
	clientTankerMenus[client1:GetName()]["TXO2"] = TXO2 --store tanker menu created for each client by name and tanker

	local TXO2SPD = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Speed", TXO2) --create menu for tanker speed
	--create tanker speed commands
	local TXO2SPD1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "200 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 200, BlueMenuGroup)
	local TXO2SPD2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "220 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 220, BlueMenuGroup)
	local TXO2SPD3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "240 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 240, BlueMenuGroup)
	local TXO2SPD4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "260 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 260, BlueMenuGroup)
	local TXO2SPD5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "280 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 280, BlueMenuGroup)
	local TXO2SPD6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "300 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 300, BlueMenuGroup)
	local TXO2SPD7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "320 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 320, BlueMenuGroup)
	local TXO2SPD8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "340 Knots", TXO2SPD, chgspd, tankersActive["TXO2"], 340, BlueMenuGroup)

	local TXO2ALT = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Altitude", TXO2) --create menu for tanker altitude
	--create tanker altitude commands
	local TXO2ALT1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "10,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 10000, BlueMenuGroup)
	local TXO2ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 12000, BlueMenuGroup)
	local TXO2ALT3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "14,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 14000, BlueMenuGroup)
	local TXO2ALT4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "16,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 16000, BlueMenuGroup)
	local TXO2ALT5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "20,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 20000, BlueMenuGroup)
	local TXO2ALT6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "22,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 22000, BlueMenuGroup)
	local TXO2ALT7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "24,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 24000, BlueMenuGroup)
	local TXO2ALT8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "26,000 ft", TXO2ALT, chgalt, tankersActive["TXO2"], 26000, BlueMenuGroup)

	local TXO2CUR = MENU_GROUP_COMMAND:New(BlueMenuGroup, "Get Tanker Info", TXO2, tankergrp, tankersActive["TXO2"], BlueMenuGroup) --create command to get tanker params


	local SHL2 = MENU_GROUP:New(BlueMenuGroup, tankersActive["SHL2"]:GetGroup():GetCallsign(), clientMasterMenus[client1:GetName()]["SHL"]) --create menu for group, tanker based on clients master menu
	clientTankerMenus[client1:GetName()]["SHL2"] = SHL2 --store tanker menu created for each client by name and tanker

	local SHL2SPD = MENU_GROUP:New(BlueMenuGroup,"Change Tanker Speed", SHL2) --create menu for tanker speed
	--create tanker speed commands
	local SHL2SPD1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "200 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 200, BlueMenuGroup)
	local SHL2SPD2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "220 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 220, BlueMenuGroup)
	local SHL2SPD3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "240 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 240, BlueMenuGroup)
	local SHL2SPD4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "260 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 260, BlueMenuGroup)
	local SHL2SPD5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "280 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 280, BlueMenuGroup)
	local SHL2SPD6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "300 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 300, BlueMenuGroup)
	local SHL2SPD7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "320 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 320, BlueMenuGroup)
	local SHL2SPD8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "340 Knots", SHL2SPD, chgspd, tankersActive["SHL2"], 340, BlueMenuGroup)

	local SHL2ALT = MENU_GROUP:New(BlueMenuGroup, "Change Tanker Altitude", SHL2) --create menu for tanker altitude
	--create tanker altitude commands
	local SHL2ALT1 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "10,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 10000, BlueMenuGroup)
	local SHL2ALT2 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "12,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 12000, BlueMenuGroup)
	local SHL2ALT3 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "14,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 14000, BlueMenuGroup)
	local SHL2ALT4 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "16,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 16000, BlueMenuGroup)
	local SHL2ALT5 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "20,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 20000, BlueMenuGroup)
	local SHL2ALT6 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "22,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 22000, BlueMenuGroup)
	local SHL2ALT7 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "24,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 24000, BlueMenuGroup)
	local SHL2ALT8 = MENU_GROUP_COMMAND:New(BlueMenuGroup, "26,000 ft", SHL2ALT, chgalt, tankersActive["SHL2"], 26000, BlueMenuGroup)

	local SHL2CUR = MENU_GROUP_COMMAND:New(BlueMenuGroup, "Get Tanker Info", SHL2, tankergrp, tankersActive["SHL2"], BlueMenuGroup) --create command to get tanker params
end

----Menus for the client
function InitTankerMenu()
	SetClientInit:ForEachClient( --iterate through all new clients
	function(client1)
		if (client1 ~= nil) and (client1:IsAlive()) then --if client is alive
			local group1 = client1:GetGroup() --create local varables for global data
			local BlueMenuGroup = group1

			clientTankerMenus[client1:GetName()] = {} --add list for player tanker menus
			clientMasterMenus[client1:GetName()] = {} --add list for palyer master menus

			local TC = MENU_GROUP:New(BlueMenuGroup, "Tanker Controls") --create main tanker controls menu
			local TXOM = MENU_GROUP:New(BlueMenuGroup,"Texaco Tankers", TC) --create texaco menu
			local SHLM = MENU_GROUP:New(BlueMenuGroup,"Shell Tankers", TC) --create shell menu

			clientMasterMenus[client1:GetName()]["TXO"] = TXOM --add texaco menu to player menus
			clientMasterMenus[client1:GetName()]["SHL"] = SHLM --add shell menu to player menus

			pcall(CreateTankers, BlueMenuGroup, client1) --run tankers with error handling

			SetClientInit:Remove(client1:GetName(), true) --remove client from unitinialized list
		end
	end)
	timer.scheduleFunction(InitTankerMenu, nil,timer.getTime() + 1) --sechedule to run after 1 second
end

function UpdateTankerMenu(Tanker)
	SetClientMaster:ForEachClient( --iterate through all clients
	function(client1)
		if (client1 ~= nil) and (client1:IsAlive()) then
			local group1 = client1:GetGroup() --create local varables for global data
			local BlueMenuGroup = group1

			pcall(function()
				clientTankerMenus[client1:GetName()][Tanker]:Remove() --remove tankers menu from player with error handling
			end)

			pcall(CreateTankers, BlueMenuGroup, client1) --add tankers to client
		end
	end)
end

InitTankerMenu() --run init on startup to begin loop

--Change Tanker Altitude Based on User Input
function chgalt(tgroup, altitude, BlueMenuGroup)
	local cmission = tgroup:GetMissionCurrent() --get current mission from tanker group
	tgroup:SetAltitude(altitude, true) --set altitude of tanker
	local altmsg = "Tanker changing altitude to ".. altitude.. "FT" --generate message text for palyer
	MessagePlayer = MESSAGE:New(altmsg, 12, nil) --generate message for player
	MessagePlayer:ToGroup(BlueMenuGroup) --send message to player that requested change
end

--Change Tanker Speed Based on User Input
function chgspd(tgroup, speed, BlueMenuGroup)
	local cmission = tgroup:GetMissionCurrent() --get current mission from tanker group
	tgroup:SetSpeed(speed, true, true) --set speed of tanker
	local spdmsg = "Tanker changing speed to ".. speed.. " Knots" --generate message text for player
	MessagePlayer = MESSAGE:New( spdmsg, 12, nil ) --generate message for player
	MessagePlayer:ToGroup(BlueMenuGroup) --send message to player that requested change
end

--Tanker status message function
function tankergrp(tgroup, BlueMenuGroup)
	local tanker = tgroup:GetGroup() --get tanker group
	local callsign = tanker:GetCallsign() --get tanker callsign
	local unitname = tanker:GetFirstUnitAlive() --get first unit in group
	local misalt = tgroup:GetCruiseAltitude() --get altitude
	local rfuel = math.floor(tgroup:GetFuelMin()+0.5) --get fuel state
	local TankrPos = tanker:GetCoordinate() --get corrdinate of tanker
	local TankrAlt = tanker:GetAltitude()  -- Return altitude (m) of COORDINATE
	local TankrSpd = math.floor(unitname:GetVelocityKNOTS()) -- Return velocity (m/s) of COORDINATE
	local AltFt = math.floor(TankrAlt * 3.281) --convert m to ft
	local TankerMsg = "\n".. "Tanker: ".. callsign.. "\n".. "Ground Speed: ".. TankrSpd.. " Knots".. "\n".. "Current Altitude: ".. AltFt.. " FT".. "\n".. "Fuel Remaining: ".. rfuel.. "%".. "\n"
	MessagePlayer = MESSAGE:New(TankerMsg, 12, nil) --generate message for player
	MessagePlayer:ToGroup(BlueMenuGroup) --send message to player that requested change
end

--- Function called each time a flight group goes on a mission. Can be used to fine tune.
function ARW181:OnAfterFlightOnMission(From, Event, To, Flightgroup, Mission)
	local flightgroup=Flightgroup --Ops.FlightGroup#FLIGHTGROUP
	local tanker = flightgroup:GetGroup() -- Wrapper.Group#GROUP
	local tankername = tanker:GetName() --get name of tanker

	if string.find(tankername, "Texaco", 1, true) then --determine if tanker is texaco
	  tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Texaco,1) --set callsign
	  tanker:GetUnit(1):CommandSetFrequency(253.100,radio.modulation.AM) --set frequency
	  flightgroup:SwitchTACAN(51,"TX1",nil,"Y") --set tacan and identifier
	  flightgroup:SetDefaultImmortal(true) --set immortal
	  flightgroup:SetDefaultInvisible(true) --set invisible from enemy
	  flightgroup:SwitchImmortal(true) --force immortal
	  flightgroup:SwitchInvisible(true) --force invisible from enemy
	  flightgroup:SetFuelLowThreshold(10) --set low fuel RTB
	  tankersActive["TXO1"] = flightgroup --set tanker as active
	  UpdateTankerMenu("TXO1") --update player menus for tanker
	elseif string.find(tankername, "Shell", 1, true) then --determine if tanker is shell
	  tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Shell,1)--set callsign
	  tanker:GetUnit(1):CommandSetFrequency(254.100,radio.modulation.AM) --set frequency
	  flightgroup:SwitchTACAN(61,"SH1",nil,"Y") --set tacan and identifier
	  flightgroup:SetDefaultImmortal(true) --set immortal
	  flightgroup:SetDefaultInvisible(true) --set invisible from enemy
	  flightgroup:SwitchImmortal(true) --force immortal
	  flightgroup:SwitchInvisible(true) --force invisible from enemy
	  flightgroup:SetFuelLowThreshold(10) --set low fuel RTB
	  tankersActive["SHL1"] = flightgroup --set tanker as active
	  UpdateTankerMenu("SHL1") --update player menus for tanker
	else --by default it is awacs
	  tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.AWACS.Overlord,1) --set callsign
	  tanker:GetUnit(1):CommandSetFrequency(256.00,radio.modulation.AM) --set frequency
	  flightgroup:SetDefaultEPLRS(true) --set EPLRS on
	  flightgroup:SetDefaultEmission(true) --set emitting
	  flightgroup:SetDefaultImmortal(true) --set immortal
	  flightgroup:SetDefaultInvisible(true) --set invisible from enemy
	  flightgroup:SwitchImmortal(true) --force immortal
	  flightgroup:SwitchInvisible(true) --force invisible from enemy
	  flightgroup:SetFuelLowThreshold(10) --set low fuel rtb
	end
end

function ARW182:OnAfterFlightOnMission(From, Event, To, Flightgroup, Mission)
	local flightgroup=Flightgroup --Ops.FlightGroup#FLIGHTGROUP
	local tanker = flightgroup:GetGroup() -- Wrapper.Group#GROUP
	local tankername = tanker:GetName()

	if string.find(tankername, "Texaco", 1, true) then --determine if tanker is texaco
		tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Texaco,2) --set callsign
		tanker:GetUnit(1):CommandSetFrequency(253.200,radio.modulation.AM) --set frequency
		flightgroup:SwitchTACAN(52,"TX2",nil,"Y") --set tacan and identifier
		flightgroup:SetDefaultImmortal(true) --set immortal
		flightgroup:SetDefaultInvisible(true) --set invisible from enemy
		flightgroup:SwitchImmortal(true) --force immortal
		flightgroup:SwitchInvisible(true) --force invisible from enemy
		flightgroup:SetFuelLowThreshold(10) --set low fuel rtb
		tankersActive["TXO2"] = flightgroup --update player menus for tanker
		UpdateTankerMenu("TXO2") --update player menus for tanker
	else --by default is shell
		tanker:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Shell,2) --set callsign
		tanker:GetUnit(1):CommandSetFrequency(254.200,radio.modulation.AM) --set frequency
		flightgroup:SwitchTACAN(62,"SH2",nil,"Y") --set tacan and identifiern
		flightgroup:SetDefaultImmortal(true) --set immortal
		flightgroup:SetDefaultInvisible(true) --set invisible from enemy
		flightgroup:SwitchImmortal(true) --force immortal
		flightgroup:SwitchInvisible(true) --force invisible from enemy
		flightgroup:SetFuelLowThreshold(10) --set low fuel rtb
		tankersActive["SHL2"] = flightgroup --update player menus for tanker
		UpdateTankerMenu("SHL2") --update player menus for tanker
	end
end