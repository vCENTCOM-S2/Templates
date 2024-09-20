Tankers_Version = "vCENTCOM V3.1.0.0"
env.info("Tankers "..Tankers_Version.." updated 04/30/2024")

--Variables
numTexaco = 5
numShell = 5
redhawkTanker = true

--Create tanker data structures
TXOGroup = {}
SHLGroup = {}

TXOSpeeds = {200, 220, 240, 260, 280, 300, 320, 340}
SHLSpeeds = {200, 220, 240, 260, 280, 300, 320, 340}

TXOAlt = {12000, 14000, 16000, 18000, 20000, 22000, 24000, 26000}
SHLAlt = {12000, 14000, 16000, 18000, 20000, 22000, 24000, 26000}

--Find Tankers
for i = 1, numTexaco do
	TXOGroup[i] = GROUP:FindByName("Texaco "..i)
end

for i = 1, numShell do
	SHLGroup[i] = GROUP:FindByName("Shell "..i)
end

--Setup freqs/tacan
for index, group in pairs(TXOGroup) do --shell 3
	group:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Texaco, index)
	group:GetUnit(1):CommandSetFrequency(253 + index * 0.1, radio.modulation.AM)
	group:GetUnit(1):GetBeacon():ActivateTACAN(50 + index, "Y", "TX"..index, true)
	group:GetUnit(1):CommandSetUnlimitedFuel(true)
	group:CommandSetImmortal(true)
	group:CommandSetInvisible(true)
end

for index, group in pairs(SHLGroup) do
	group:GetUnit(1):CommandSetCallsign(CALLSIGN.Tanker.Shell, index)
	group:GetUnit(1):CommandSetFrequency(254 + index * 0.1, radio.modulation.AM)
	group:GetUnit(1):GetBeacon():ActivateTACAN(60 + index, "Y", "SH"..index, true)
	group:GetUnit(1):CommandSetUnlimitedFuel(true)
	group:CommandSetImmortal(true)
	group:CommandSetInvisible(true)
end

----Create menu on birth event
TankerBirth = EVENTHANDLER:New()
TankerBirth:HandleEvent(EVENTS.Birth)

----Menus for the client
function TankerBirth:OnEventBirth(TankerEventData)
	if (not GROUP:FindByName(TankerEventData.IniDCSGroupName):IsPlayer()) then
        return
    end

	env.info("The player id for this Tanker Birth event is: "..TankerEventData.IniDCSGroupName)
	TankerBlueMenuGroup = GROUP:FindByName(TankerEventData.IniDCSGroupName)

	TC = MENU_GROUP:New(TankerBlueMenuGroup, "Tanker Controls")
	TXOM = MENU_GROUP:New(TankerBlueMenuGroup,"Texaco Tankers", TC)
	SHLM = MENU_GROUP:New(TankerBlueMenuGroup,"Shell Tankers", TC)

	for index, group in pairs(TXOGroup) do
		TXO = MENU_GROUP:New(TankerBlueMenuGroup, group:GetCallsign(), TXOM)

		TXOSPD = MENU_GROUP:New(TankerBlueMenuGroup, "Change Tanker Speed", TXO)
		for i, speed in pairs(TXOSpeeds) do
			TXOSPD1 = MENU_GROUP_COMMAND:New(TankerBlueMenuGroup, speed.." Knots", TXOSPD, chgspd, group, speed, TankerBlueMenuGroup)
		end

		TXOALT = MENU_GROUP:New(TankerBlueMenuGroup, "Change Tanker Altitude", TXO)
		for i, alt in pairs(TXOAlt) do
			TXOALT1 = MENU_GROUP_COMMAND:New(TankerBlueMenuGroup, alt.." ft", TXOALT, chgalt, group, alt, TankerBlueMenuGroup)
		end

		TXOCUR = MENU_GROUP_COMMAND:New(TankerBlueMenuGroup, "Get Tanker Info", TXO, tankergrp, group, TankerBlueMenuGroup)
	end

	for index, group in pairs(SHLGroup) do
		SHL = MENU_GROUP:New(TankerBlueMenuGroup, group:GetCallsign(), SHLM)

		SHLSPD = MENU_GROUP:New(TankerBlueMenuGroup, "Change Tanker Speed", SHL)
		for i, speed in pairs(SHLSpeeds) do
			SHLSPD1 = MENU_GROUP_COMMAND:New(TankerBlueMenuGroup, speed.." Knots", SHLSPD, chgspd, group, speed, TankerBlueMenuGroup)
		end

		SHLALT = MENU_GROUP:New(TankerBlueMenuGroup, "Change Tanker Altitude", SHL)
		for i, alt in pairs(SHLAlt) do
			SHLALT1 = MENU_GROUP_COMMAND:New(TankerBlueMenuGroup, alt.." ft", SHLALT, chgalt, group, alt, TankerBlueMenuGroup)
		end

		SHLCUR = MENU_GROUP_COMMAND:New(TankerBlueMenuGroup, "Get Tanker Info", SHL, tankergrp, group, TankerBlueMenuGroup)
	end

	if redhawkTanker then
		RedhawkTanker = MENU_GROUP_COMMAND:New(TankerBlueMenuGroup, "Spawn Redhawk Tanker 1HR", TC, spawnRhk)
	end
end

--Change Tanker Altitude Based on User Input
function chgalt(tgroup, altitude, TankerBlueMenuGroup)
	tgroup:SetAltitude(altitude / 3.281, true)
	altmsg = "Tanker changing altitude to ".. altitude.. "FT" 
	MessagePlayer = MESSAGE:New(altmsg, 12, nil)
	MessagePlayer:ToGroup(TankerBlueMenuGroup)
end

--Change Tanker Speed Based on User Input
function chgspd(tgroup, speed, TankerBlueMenuGroup)
	altitude = tgroup:GetAltitude() * 3.281
	tgroup:SetSpeed(UTILS.KnotsToMps(UTILS.KnotsToAltKIAS(speed, altitude)), true)
	spdmsg = "Tanker changing speed to ".. speed.. " Knots"
	MessagePlayer = MESSAGE:New(spdmsg, 12, nil)
	MessagePlayer:ToGroup(TankerBlueMenuGroup)
end

--Tanker status message function
function tankergrp(tgroup, TankerBlueMenuGroup)
	callsign = tgroup:GetCallsign()
	rfuel = math.floor(tgroup:GetFuelMin() * 100)
	TankrAlt = tgroup:GetAltitude()  -- Return altitude (m) of COORDINATE
	TankrSpd = math.floor(tgroup:GetVelocityKNOTS())	-- Return velocity (KNOTS) of COORDINATE
	AltFt = math.floor(TankrAlt * 3.281)
	TankerMsg = "\n".. "Tanker: ".. callsign.. "\n".. "Ground Speed: ".. TankrSpd.. " Knots".. "\n".. "Current Altitude: ".. AltFt.. " FT".. "\n".. "Fuel Remaining: ".. rfuel.. "%".. "\n"
	MessagePlayer = MESSAGE:New(TankerMsg, 12, nil)
	MessagePlayer:ToGroup(TankerBlueMenuGroup)
end

function spawnRhk()
	SPAWN:New("Helo Tanker"):InitCallSign(CALLSIGN.Tanker.Arco, "Arco", 2, 1):Spawn():Destroy(false, 3600)
end