RedAir_Version = "vCENTCOM V3.0.2.1"
env.info("RedAir "..RedAir_Version.." updated 03/13/2024")

local REDBorderZone = ZONE_POLYGON:New("Egyptian Border East", GROUP:FindByName("Egypt Border")) --create border for invasion missions


local aircraft = { --setup data structure to contain all information needed in one place
    F16 = {
        template = "F16s", --miz template group name
        performance = 100, --performance as percentage
        grouping = 4, --x-ship of fighters
        quantity = { --number of aircraft per airfield
            CairoWest = 0,
            CairoIntl = 0,
            WadiAlJandali = 12,
            AzZaqaziq = 12,
            AlMansurah = 12,
            Kibrit = 12,
            AbuSuwayr = 12
        },
        skill = AI.Skill.EXCELLENT, --ai skill
        missionCapability = {AUFTRAG.Type.INTERCEPT}, --mission set
        range = 300, --respond to mission request withing x miles of airbase
        payloads = { --template unit name, mission set, quantity and skill per airbase
            {template = "F16 Payload 1", roles = {AUFTRAG.Type.INTERCEPT}, CairoWest = {quantity = 12, skill = 100}, CairoIntl = {quantity = 12, skill = 100}, WadiAlJandali = {quantity = 12, skill = 100}, AzZaqaziq = {quantity = 12, skill = 100}, AlMansurah = {quantity = 12, skill = 100}, Kibrit = {quantity = 12, skill = 100}, AbuSuwayr = {quantity = 12, skill = 100}},
        }
    },
}

--Setup A2A parameters
--Define a SET_GROUP object that builds a collection of groups that define the EWR network.
--Here we build the network with all the groups that have a name starting with DF Red_EWR and Red_SAM.
local DetectionSetGroup = SET_GROUP:New()
DetectionSetGroup:FilterPrefixes( { "Red_EWR", "Red_SAM" } )
DetectionSetGroup:FilterStart()

---Egyptian Fighter Squadrons
--New(Group name, number of groups, in-game name)

--F16s
local F16sCairoWest=SQUADRON:New(aircraft.F16.template, aircraft.F16.quantity.CairoWest / aircraft.F16.grouping, "Cairo West F16s") --Ops.Squadron#SQUADRON
F16sCairoWest:SetGrouping(aircraft.F16.grouping) --aircraft per group.
F16sCairoWest:SetSkill(aircraft.F16.skill) --AI skill level
F16sCairoWest:AddMissionCapability(aircraft.F16.missionCapability, aircraft.F16.performance) --Squad can do these missions
F16sCairoWest:SetMissionRange(aircraft.F16.range) --Squad will be considered for targets within distance of its airwing location.
F16sCairoWest:SetTakeoffCold() --Cold start
F16sCairoWest:SetDespawnAfterLanding(true) --Dont take up too many resources

--MiG29s
local MiG29sCairoWest=SQUADRON:New(aircraft.MiG29S.template, aircraft.MiG29S.quantity.CairoWest / aircraft.MiG29S.grouping, "Cairo West MiG29s") --Ops.Squadron#SQUADRON
MiG29sCairoWest:SetGrouping(aircraft.MiG29S.grouping) --aircraft per group.
MiG29sCairoWest:SetSkill(aircraft.MiG29S.skill) --AI skill level
MiG29sCairoWest:AddMissionCapability(aircraft.MiG29S.missionCapability, aircraft.MiG29S.performance) --Squad can do these missions
MiG29sCairoWest:SetMissionRange(aircraft.MiG29S.range) --Squad will be considered for targets within distance of its airwing location.
MiG29sCairoWest:SetTakeoffCold() --Cold start
MiG29sCairoWest:SetDespawnAfterLanding(true) --Dont take up too many resources

--M2000Cs
local M2000CsCairoWest=SQUADRON:New(aircraft.M2000C.template, aircraft.M2000C.quantity.CairoWest / aircraft.M2000C.grouping, "Cairo West M2000Cs") --Ops.Squadron#SQUADRON
M2000CsCairoWest:SetGrouping(aircraft.M2000C.grouping) --aircraft per group.
M2000CsCairoWest:SetSkill(aircraft.M2000C.skill) --AI skill level
M2000CsCairoWest:AddMissionCapability(aircraft.M2000C.missionCapability, aircraft.M2000C.performance) --Squad can do these missions
M2000CsCairoWest:SetMissionRange(aircraft.M2000C.range) --Squad will be considered for targets within distance of its airwing location.
M2000CsCairoWest:SetTakeoffCold() --Cold start
M2000CsCairoWest:SetDespawnAfterLanding(true) --Dont take up too many resources

--MF1CJs
local MF1CJsCairoWest=SQUADRON:New(aircraft.MF1CJ.template, aircraft.MF1CJ.quantity.CairoWest / aircraft.MF1CJ.grouping, "Cairo West MF1CJs") --Ops.Squadron#SQUADRON
MF1CJsCairoWest:SetGrouping(aircraft.MF1CJ.grouping) --aircraft per group.
MF1CJsCairoWest:SetSkill(aircraft.MF1CJ.skill) --AI skill level
MF1CJsCairoWest:AddMissionCapability(aircraft.MF1CJ.missionCapability, aircraft.MF1CJ.performance) --Squad can do these missions
MF1CJsCairoWest:SetMissionRange(aircraft.MF1CJ.range) --Squad will be considered for targets within distance of its airwing location.
MF1CJsCairoWest:SetTakeoffCold() --Cold start
MF1CJsCairoWest:SetDespawnAfterLanding(true) --Dont take up too many resources

--New(Object name they work with that must be static object on map, name of the airwing)
CairoWestAirwing=AIRWING:New("Cairo West Warehouse", "Cairo West Airwing") --Ops.AirWing#AIRWING

--Cairo West Load
CairoWestAirwing:AddSquadron(F16sCairoWest)
CairoWestAirwing:AddSquadron(MiG29sCairoWest)
CairoWestAirwing:AddSquadron(M2000CsCairoWest)
CairoWestAirwing:AddSquadron(MF1CJsCairoWest)

--miz template unit name, number of payloads, mission set for payload, performance
CairoWestAirwing:NewPayload(aircraft.F16.payloads[1].template, aircraft.F16.payloads[1].CairoWest.quantity, aircraft.F16.payloads[1].roles, aircraft.F16.payloads[1].CairoWest.skill)
CairoWestAirwing:NewPayload(aircraft.MiG29S.payloads[1].template, aircraft.MiG29S.payloads[1].CairoWest.quantity, aircraft.MiG29S.payloads[1].roles, aircraft.MiG29S.payloads[1].CairoWest.skill)
CairoWestAirwing:NewPayload(aircraft.MiG29S.payloads[2].template, aircraft.MiG29S.payloads[2].CairoWest.quantity, aircraft.MiG29S.payloads[2].roles, aircraft.MiG29S.payloads[2].CairoWest.skill)
CairoWestAirwing:NewPayload(aircraft.M2000C.payloads[1].template, aircraft.M2000C.payloads[1].CairoWest.quantity, aircraft.M2000C.payloads[1].roles, aircraft.M2000C.payloads[1].CairoWest.skill)
CairoWestAirwing:NewPayload(aircraft.MF1CJ.payloads[1].template, aircraft.MF1CJ.payloads[1].CairoWest.quantity, aircraft.MF1CJ.payloads[1].roles, aircraft.MF1CJ.payloads[1].CairoWest.skill)


--Set home airbase
CairoWestAirwing:SetAirbase(AIRBASE:FindByName("Cairo West")) --airbase

--Start
CairoWestAirwing:Start()

--Define CHIEF A2A dispatcher
Chief=CHIEF:New(coalition.side.RED, DetectionSetGroup)

--Add border zone.
Chief:AddBorderZone(REDBorderZone)

--Add airwing(s) to the chief.
Chief:AddAirwing(CairoWestAirwing)

--Set strategy to DEFENSIVE: Only targets within the border of the chief's territory are attacked.
Chief:SetStrategy(CHIEF.Strategy.DEFENSIVE)

--Chief:AddCapZone(REDCapZone1, 24000, 250, 360, 15) --original cap zone

--Start Chief after one second.
Chief:Start()