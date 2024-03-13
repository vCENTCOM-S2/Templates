RedAir_Version = "vCENTCOM V3.0.2.1"
env.info("RedAir "..RedAir_Version.." updated 12/16/2023")

local REDBorderZoneEast = ZONE_POLYGON:New("Egyptian Border East", GROUP:FindByName("Egypt Border"))
--local REDBorderZoneCentral = ZONE_POLYGON:New("Egyptian Border Central", GROUP:FindByName("Egypt Border 2"))
--local REDBorderZoneWest = ZONE_POLYGON:New("Egyptian Border West", GROUP:FindByName("Egypt Border 3"))

local REDBorderZone = REDBorderZoneEast

local aircraft = {
    F16 = {
        template = "F16s",
        performance = 100,
        grouping = 4,
        quantity = {
            CairoWest = 0,
            CairoIntl = 0,
            WadiAlJandali = 12,
            AzZaqaziq = 12,
            AlMansurah = 12,
            Kibrit = 12,
            AbuSuwayr = 12
        },
        skill = AI.Skill.EXCELLENT,
        missionCapability = {AUFTRAG.Type.INTERCEPT},
        range = 300,
        payloads = {
            {template = "F16 Payload 1", roles = {AUFTRAG.Type.INTERCEPT}, CairoWest = {quantity = 12, skill = 100}, CairoIntl = {quantity = 12, skill = 100}, WadiAlJandali = {quantity = 12, skill = 100}, AzZaqaziq = {quantity = 12, skill = 100}, AlMansurah = {quantity = 12, skill = 100}, Kibrit = {quantity = 12, skill = 100}, AbuSuwayr = {quantity = 12, skill = 100}},
        }
    },

    MiG29S = {
        template = "MiG29Ss",
        performance = 100,
        grouping = 2,
        quantity = {
            CairoWest = 15,
            CairoIntl = 15,
            WadiAlJandali = 0,
            AzZaqaziq = 0,
            AlMansurah = 0,
            Kibrit = 0,
            AbuSuwayr = 0
        },
        skill = AI.Skill.EXCELLENT,
        missionCapability = {AUFTRAG.Type.INTERCEPT},
        range = 300,
        payloads = {
            {template = "MiG29S Payload 1", roles = {AUFTRAG.Type.INTERCEPT}, CairoWest = {quantity = 5, skill = 100}, CairoIntl = {quantity = 5, skill = 100}, WadiAlJandali = {quantity = 5, skill = 100}, AzZaqaziq = {quantity = 5, skill = 100}, AlMansurah = {quantity = 5, skill = 100}, Kibrit = {quantity = 5, skill = 100}, AbuSuwayr = {quantity = 5, skill = 100}},
            {template = "MiG29S Payload 2", roles = {AUFTRAG.Type.INTERCEPT}, CairoWest = {quantity = 5, skill = 100}, CairoIntl = {quantity = 5, skill = 100}, WadiAlJandali = {quantity = 5, skill = 100}, AzZaqaziq = {quantity = 5, skill = 100}, AlMansurah = {quantity = 5, skill = 100}, Kibrit = {quantity = 5, skill = 100}, AbuSuwayr = {quantity = 5, skill = 100}}
        }
    },

    M2000C = {
        template = "M2000Cs",
        performance = 100,
        grouping = 2,
        quantity = {
            CairoWest = 0,
            CairoIntl = 0,
            WadiAlJandali = 0,
            AzZaqaziq = 0,
            AlMansurah = 0,
            Kibrit = 42,
            AbuSuwayr = 42
        },
        skill = AI.Skill.EXCELLENT,
        missionCapability = {AUFTRAG.Type.INTERCEPT},
        range = 300,
        payloads = {
            {template = "M2000C Payload 1", roles = {AUFTRAG.Type.INTERCEPT}, CairoWest = {quantity = 25, skill = 100}, CairoIntl = {quantity = 25, skill = 100}, WadiAlJandali = {quantity = 25, skill = 100}, AzZaqaziq = {quantity = 25, skill = 100}, AlMansurah = {quantity = 25, skill = 100}, Kibrit = {quantity = 25, skill = 100}, AbuSuwayr = {quantity = 25, skill = 100}},
        }
    },

    MF1CJ = {
        template = "MF1CJs",
        performance = 100,
        grouping = 2,
        quantity = {
            CairoWest = 18,
            CairoIntl = 18,
            WadiAlJandali = 18,
            AzZaqaziq = 18,
            AlMansurah = 18,
            Kibrit = 18,
            AbuSuwayr = 18
        },
        skill = AI.Skill.EXCELLENT,
        missionCapability = {AUFTRAG.Type.INTERCEPT},
        range = 300,
        payloads = {
            {template = "MF1CJ Payload 1", roles = {AUFTRAG.Type.INTERCEPT}, CairoWest = {quantity = 12, skill = 100}, CairoIntl = {quantity = 12, skill = 100}, WadiAlJandali = {quantity = 12, skill = 100}, AzZaqaziq = {quantity = 12, skill = 100}, AlMansurah = {quantity = 12, skill = 100}, Kibrit = {quantity = 12, skill = 100}, AbuSuwayr = {quantity = 12, skill = 100}},
        }
    }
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

local F16sCairoIntl=SQUADRON:New(aircraft.F16.template, aircraft.F16.quantity.CairoIntl / aircraft.F16.grouping, "Cairo Intl F16s") --Ops.Squadron#SQUADRON
F16sCairoIntl:SetGrouping(aircraft.F16.grouping) --aircraft per group.
F16sCairoIntl:SetSkill(aircraft.F16.skill) --AI skill level
F16sCairoIntl:AddMissionCapability(aircraft.F16.missionCapability, aircraft.F16.performance) --Squad can do these missions
F16sCairoIntl:SetMissionRange(aircraft.F16.range) --Squad will be considered for targets within distance of its airwing location.
F16sCairoIntl:SetTakeoffCold() --Cold start
F16sCairoIntl:SetDespawnAfterLanding(true) --Dont take up too many resources

local F16sWadiAlJandali=SQUADRON:New(aircraft.F16.template, aircraft.F16.quantity.WadiAlJandali / aircraft.F16.grouping, "Wadi Al Jandali F16s") --Ops.Squadron#SQUADRON
F16sWadiAlJandali:SetGrouping(aircraft.F16.grouping) --aircraft per group.
F16sWadiAlJandali:SetSkill(aircraft.F16.skill) --AI skill level
F16sWadiAlJandali:AddMissionCapability(aircraft.F16.missionCapability, aircraft.F16.performance) --Squad can do these missions
F16sWadiAlJandali:SetMissionRange(aircraft.F16.range) --Squad will be considered for targets within distance of its airwing location.
F16sWadiAlJandali:SetTakeoffCold() --Cold start
F16sWadiAlJandali:SetDespawnAfterLanding(true) --Dont take up too many resources

local F16sAzZaqaziq=SQUADRON:New(aircraft.F16.template, aircraft.F16.quantity.AzZaqaziq / aircraft.F16.grouping, "Az Zaqaziq F16s") --Ops.Squadron#SQUADRON
F16sAzZaqaziq:SetGrouping(aircraft.F16.grouping) --aircraft per group.
F16sAzZaqaziq:SetSkill(aircraft.F16.skill) --AI skill level
F16sAzZaqaziq:AddMissionCapability(aircraft.F16.missionCapability, aircraft.F16.performance) --Squad can do these missions
F16sAzZaqaziq:SetMissionRange(aircraft.F16.range) --Squad will be considered for targets within distance of its airwing location.
F16sAzZaqaziq:SetTakeoffCold() --Cold start
F16sAzZaqaziq:SetDespawnAfterLanding(true) --Dont take up too many resources

local F16sAlMansurah=SQUADRON:New(aircraft.F16.template, aircraft.F16.quantity.AlMansurah / aircraft.F16.grouping, "Al Mansurah F16s") --Ops.Squadron#SQUADRON
F16sAlMansurah:SetGrouping(aircraft.F16.grouping) --aircraft per group.
F16sAlMansurah:SetSkill(aircraft.F16.skill) --AI skill level
F16sAlMansurah:AddMissionCapability(aircraft.F16.missionCapability, aircraft.F16.performance) --Squad can do these missions
F16sAlMansurah:SetMissionRange(aircraft.F16.range) --Squad will be considered for targets within distance of its airwing location.
F16sAlMansurah:SetTakeoffCold() --Cold start
F16sAlMansurah:SetDespawnAfterLanding(true) --Dont take up too many resources

local F16sKibrit=SQUADRON:New(aircraft.F16.template, aircraft.F16.quantity.Kibrit / aircraft.F16.grouping, "Kibrit F16s") --Ops.Squadron#SQUADRON
F16sKibrit:SetGrouping(aircraft.F16.grouping) --aircraft per group.
F16sKibrit:SetSkill(aircraft.F16.skill) --AI skill level
F16sKibrit:AddMissionCapability(aircraft.F16.missionCapability, aircraft.F16.performance) --Squad can do these missions
F16sKibrit:SetMissionRange(aircraft.F16.range) --Squad will be considered for targets within distance of its airwing location.
F16sKibrit:SetTakeoffCold() --Cold start
F16sKibrit:SetDespawnAfterLanding(true) --Dont take up too many resources

local F16sAbuSuwayr=SQUADRON:New(aircraft.F16.template, aircraft.F16.quantity.AbuSuwayr / aircraft.F16.grouping, "Abu Suwayr F16s") --Ops.Squadron#SQUADRON
F16sAbuSuwayr:SetGrouping(aircraft.F16.grouping) --aircraft per group.
F16sAbuSuwayr:SetSkill(aircraft.F16.skill) --AI skill level
F16sAbuSuwayr:AddMissionCapability(aircraft.F16.missionCapability, aircraft.F16.performance) --Squad can do these missions
F16sAbuSuwayr:SetMissionRange(aircraft.F16.range) --Squad will be considered for targets within distance of its airwing location.
F16sAbuSuwayr:SetTakeoffCold() --Cold start
F16sAbuSuwayr:SetDespawnAfterLanding(true) --Dont take up too many resources


--MiG29s
local MiG29sCairoWest=SQUADRON:New(aircraft.MiG29S.template, aircraft.MiG29S.quantity.CairoWest / aircraft.MiG29S.grouping, "Cairo West MiG29s") --Ops.Squadron#SQUADRON
MiG29sCairoWest:SetGrouping(aircraft.MiG29S.grouping) --aircraft per group.
MiG29sCairoWest:SetSkill(aircraft.MiG29S.skill) --AI skill level
MiG29sCairoWest:AddMissionCapability(aircraft.MiG29S.missionCapability, aircraft.MiG29S.performance) --Squad can do these missions
MiG29sCairoWest:SetMissionRange(aircraft.MiG29S.range) --Squad will be considered for targets within distance of its airwing location.
MiG29sCairoWest:SetTakeoffCold() --Cold start
MiG29sCairoWest:SetDespawnAfterLanding(true) --Dont take up too many resources

local MiG29sCairoIntl=SQUADRON:New(aircraft.MiG29S.template, aircraft.MiG29S.quantity.CairoIntl / aircraft.MiG29S.grouping, "Cairo Intl MiG29s") --Ops.Squadron#SQUADRON
MiG29sCairoIntl:SetGrouping(aircraft.MiG29S.grouping) --aircraft per group.
MiG29sCairoIntl:SetSkill(aircraft.MiG29S.skill) --AI skill level
MiG29sCairoIntl:AddMissionCapability(aircraft.MiG29S.missionCapability, aircraft.MiG29S.performance) --Squad can do these missions
MiG29sCairoIntl:SetMissionRange(aircraft.MiG29S.range) --Squad will be considered for targets within distance of its airwing location.
MiG29sCairoIntl:SetTakeoffCold() --Cold start
MiG29sCairoIntl:SetDespawnAfterLanding(true) --Dont take up too many resources

local MiG29sWadiAlJandali=SQUADRON:New(aircraft.MiG29S.template, aircraft.MiG29S.quantity.WadiAlJandali / aircraft.MiG29S.grouping, "Wadi Al Jandali MiG29s") --Ops.Squadron#SQUADRON
MiG29sWadiAlJandali:SetGrouping(aircraft.MiG29S.grouping) --aircraft per group.
MiG29sWadiAlJandali:SetSkill(aircraft.MiG29S.skill) --AI skill level
MiG29sWadiAlJandali:AddMissionCapability(aircraft.MiG29S.missionCapability, aircraft.MiG29S.performance) --Squad can do these missions
MiG29sWadiAlJandali:SetMissionRange(aircraft.MiG29S.range) --Squad will be considered for targets within distance of its airwing location.
MiG29sWadiAlJandali:SetTakeoffCold() --Cold start
MiG29sWadiAlJandali:SetDespawnAfterLanding(true) --Dont take up too many resources

local MiG29sAzZaqaziq=SQUADRON:New(aircraft.MiG29S.template, aircraft.MiG29S.quantity.AzZaqaziq / aircraft.MiG29S.grouping, "Az Zaqaziq MiG29s") --Ops.Squadron#SQUADRON
MiG29sAzZaqaziq:SetGrouping(aircraft.MiG29S.grouping) --aircraft per group.
MiG29sAzZaqaziq:SetSkill(aircraft.MiG29S.skill) --AI skill level
MiG29sAzZaqaziq:AddMissionCapability(aircraft.MiG29S.missionCapability, aircraft.MiG29S.performance) --Squad can do these missions
MiG29sAzZaqaziq:SetMissionRange(aircraft.MiG29S.range) --Squad will be considered for targets within distance of its airwing location.
MiG29sAzZaqaziq:SetTakeoffCold() --Cold start
MiG29sAzZaqaziq:SetDespawnAfterLanding(true) --Dont take up too many resources

local MiG29sAlMansurah=SQUADRON:New(aircraft.MiG29S.template, aircraft.MiG29S.quantity.AlMansurah / aircraft.MiG29S.grouping, "Al Mansurah MiG29s") --Ops.Squadron#SQUADRON
MiG29sAlMansurah:SetGrouping(aircraft.MiG29S.grouping) --aircraft per group.
MiG29sAlMansurah:SetSkill(aircraft.MiG29S.skill) --AI skill level
MiG29sAlMansurah:AddMissionCapability(aircraft.MiG29S.missionCapability, aircraft.MiG29S.performance) --Squad can do these missions
MiG29sAlMansurah:SetMissionRange(aircraft.MiG29S.range) --Squad will be considered for targets within distance of its airwing location.
MiG29sAlMansurah:SetTakeoffCold() --Cold start
MiG29sAlMansurah:SetDespawnAfterLanding(true) --Dont take up too many resources

local MiG29sKibrit=SQUADRON:New(aircraft.MiG29S.template, aircraft.MiG29S.quantity.Kibrit / aircraft.MiG29S.grouping, "Kibrit MiG29s") --Ops.Squadron#SQUADRON
MiG29sKibrit:SetGrouping(aircraft.MiG29S.grouping) --aircraft per group.
MiG29sKibrit:SetSkill(aircraft.MiG29S.skill) --AI skill level
MiG29sKibrit:AddMissionCapability(aircraft.MiG29S.missionCapability, aircraft.MiG29S.performance) --Squad can do these missions
MiG29sKibrit:SetMissionRange(aircraft.MiG29S.range) --Squad will be considered for targets within distance of its airwing location.
MiG29sKibrit:SetTakeoffCold() --Cold start
MiG29sKibrit:SetDespawnAfterLanding(true) --Dont take up too many resources

local MiG29sAbuSuwayr=SQUADRON:New(aircraft.MiG29S.template, aircraft.MiG29S.quantity.AbuSuwayr / aircraft.MiG29S.grouping, "Abu Suwayr MiG29s") --Ops.Squadron#SQUADRON
MiG29sAbuSuwayr:SetGrouping(aircraft.MiG29S.grouping) --aircraft per group.
MiG29sAbuSuwayr:SetSkill(aircraft.MiG29S.skill) --AI skill level
MiG29sAbuSuwayr:AddMissionCapability(aircraft.MiG29S.missionCapability, aircraft.MiG29S.performance) --Squad can do these missions
MiG29sAbuSuwayr:SetMissionRange(aircraft.MiG29S.range) --Squad will be considered for targets within distance of its airwing location.
MiG29sAbuSuwayr:SetTakeoffCold() --Cold start
MiG29sAbuSuwayr:SetDespawnAfterLanding(true) --Dont take up too many resources

--M2000Cs
local M2000CsCairoWest=SQUADRON:New(aircraft.M2000C.template, aircraft.M2000C.quantity.CairoWest / aircraft.M2000C.grouping, "Cairo West M2000Cs") --Ops.Squadron#SQUADRON
M2000CsCairoWest:SetGrouping(aircraft.M2000C.grouping) --aircraft per group.
M2000CsCairoWest:SetSkill(aircraft.M2000C.skill) --AI skill level
M2000CsCairoWest:AddMissionCapability(aircraft.M2000C.missionCapability, aircraft.M2000C.performance) --Squad can do these missions
M2000CsCairoWest:SetMissionRange(aircraft.M2000C.range) --Squad will be considered for targets within distance of its airwing location.
M2000CsCairoWest:SetTakeoffCold() --Cold start
M2000CsCairoWest:SetDespawnAfterLanding(true) --Dont take up too many resources

local M2000CsCairoIntl=SQUADRON:New(aircraft.M2000C.template, aircraft.M2000C.quantity.CairoIntl / aircraft.M2000C.grouping, "Cairo Intl M2000Cs") --Ops.Squadron#SQUADRON
M2000CsCairoIntl:SetGrouping(aircraft.M2000C.grouping) --aircraft per group.
M2000CsCairoIntl:SetSkill(aircraft.M2000C.skill) --AI skill level
M2000CsCairoIntl:AddMissionCapability(aircraft.M2000C.missionCapability, aircraft.M2000C.performance) --Squad can do these missions
M2000CsCairoIntl:SetMissionRange(aircraft.M2000C.range) --Squad will be considered for targets within distance of its airwing location.
M2000CsCairoIntl:SetTakeoffCold() --Cold start
M2000CsCairoIntl:SetDespawnAfterLanding(true) --Dont take up too many resources

local M2000CsWadiAlJandali=SQUADRON:New(aircraft.M2000C.template, aircraft.M2000C.quantity.WadiAlJandali / aircraft.M2000C.grouping, "Wadi Al Jandali M2000Cs") --Ops.Squadron#SQUADRON
M2000CsWadiAlJandali:SetGrouping(aircraft.M2000C.grouping) --aircraft per group.
M2000CsWadiAlJandali:SetSkill(aircraft.M2000C.skill) --AI skill level
M2000CsWadiAlJandali:AddMissionCapability(aircraft.M2000C.missionCapability, aircraft.M2000C.performance) --Squad can do these missions
M2000CsWadiAlJandali:SetMissionRange(aircraft.M2000C.range) --Squad will be considered for targets within distance of its airwing location.
M2000CsWadiAlJandali:SetTakeoffCold() --Cold start
M2000CsWadiAlJandali:SetDespawnAfterLanding(true) --Dont take up too many resources

local M2000CsAzZaqaziq=SQUADRON:New(aircraft.M2000C.template, aircraft.M2000C.quantity.AzZaqaziq / aircraft.M2000C.grouping, "Az Zaqaziq M2000Cs") --Ops.Squadron#SQUADRON
M2000CsAzZaqaziq:SetGrouping(aircraft.M2000C.grouping) --aircraft per group.
M2000CsAzZaqaziq:SetSkill(aircraft.M2000C.skill) --AI skill level
M2000CsAzZaqaziq:AddMissionCapability(aircraft.M2000C.missionCapability, aircraft.M2000C.performance) --Squad can do these missions
M2000CsAzZaqaziq:SetMissionRange(aircraft.M2000C.range) --Squad will be considered for targets within distance of its airwing location.
M2000CsAzZaqaziq:SetTakeoffCold() --Cold start
M2000CsAzZaqaziq:SetDespawnAfterLanding(true) --Dont take up too many resources

local M2000CsAlMansurah=SQUADRON:New(aircraft.M2000C.template, aircraft.M2000C.quantity.AlMansurah / aircraft.M2000C.grouping, "Al Mansurah M2000Cs") --Ops.Squadron#SQUADRON
M2000CsAlMansurah:SetGrouping(aircraft.M2000C.grouping) --aircraft per group.
M2000CsAlMansurah:SetSkill(aircraft.M2000C.skill) --AI skill level
M2000CsAlMansurah:AddMissionCapability(aircraft.M2000C.missionCapability, aircraft.M2000C.performance) --Squad can do these missions
M2000CsAlMansurah:SetMissionRange(aircraft.M2000C.range) --Squad will be considered for targets within distance of its airwing location.
M2000CsAlMansurah:SetTakeoffCold() --Cold start
M2000CsAlMansurah:SetDespawnAfterLanding(true) --Dont take up too many resources

local M2000CsKibrit=SQUADRON:New(aircraft.M2000C.template, aircraft.M2000C.quantity.Kibrit / aircraft.M2000C.grouping, "Kibrit M2000Cs") --Ops.Squadron#SQUADRON
M2000CsKibrit:SetGrouping(aircraft.M2000C.grouping) --aircraft per group.
M2000CsKibrit:SetSkill(aircraft.M2000C.skill) --AI skill level
M2000CsKibrit:AddMissionCapability(aircraft.M2000C.missionCapability, aircraft.M2000C.performance) --Squad can do these missions
M2000CsKibrit:SetMissionRange(aircraft.M2000C.range) --Squad will be considered for targets within distance of its airwing location.
M2000CsKibrit:SetTakeoffCold() --Cold start
M2000CsKibrit:SetDespawnAfterLanding(true) --Dont take up too many resources

local M2000CsAbuSuwayr=SQUADRON:New(aircraft.M2000C.template, aircraft.M2000C.quantity.AbuSuwayr / aircraft.M2000C.grouping, "Abu Suwayr M2000Cs") --Ops.Squadron#SQUADRON
M2000CsAbuSuwayr:SetGrouping(aircraft.M2000C.grouping) --aircraft per group.
M2000CsAbuSuwayr:SetSkill(aircraft.M2000C.skill) --AI skill level
M2000CsAbuSuwayr:AddMissionCapability(aircraft.M2000C.missionCapability, aircraft.M2000C.performance) --Squad can do these missions
M2000CsAbuSuwayr:SetMissionRange(aircraft.M2000C.range) --Squad will be considered for targets within distance of its airwing location.
M2000CsAbuSuwayr:SetTakeoffCold() --Cold start
M2000CsAbuSuwayr:SetDespawnAfterLanding(true) --Dont take up too many resources

--MF1CJs
local MF1CJsCairoWest=SQUADRON:New(aircraft.MF1CJ.template, aircraft.MF1CJ.quantity.CairoWest / aircraft.MF1CJ.grouping, "Cairo West MF1CJs") --Ops.Squadron#SQUADRON
MF1CJsCairoWest:SetGrouping(aircraft.MF1CJ.grouping) --aircraft per group.
MF1CJsCairoWest:SetSkill(aircraft.MF1CJ.skill) --AI skill level
MF1CJsCairoWest:AddMissionCapability(aircraft.MF1CJ.missionCapability, aircraft.MF1CJ.performance) --Squad can do these missions
MF1CJsCairoWest:SetMissionRange(aircraft.MF1CJ.range) --Squad will be considered for targets within distance of its airwing location.
MF1CJsCairoWest:SetTakeoffCold() --Cold start
MF1CJsCairoWest:SetDespawnAfterLanding(true) --Dont take up too many resources

local MF1CJsCairoIntl=SQUADRON:New(aircraft.MF1CJ.template, aircraft.MF1CJ.quantity.CairoIntl / aircraft.MF1CJ.grouping, "Cairo Intl MF1CJs") --Ops.Squadron#SQUADRON
MF1CJsCairoIntl:SetGrouping(aircraft.MF1CJ.grouping) --aircraft per group.
MF1CJsCairoIntl:SetSkill(aircraft.MF1CJ.skill) --AI skill level
MF1CJsCairoIntl:AddMissionCapability(aircraft.MF1CJ.missionCapability, aircraft.MF1CJ.performance) --Squad can do these missions
MF1CJsCairoIntl:SetMissionRange(aircraft.MF1CJ.range) --Squad will be considered for targets within distance of its airwing location.
MF1CJsCairoIntl:SetTakeoffCold() --Cold start
MF1CJsCairoIntl:SetDespawnAfterLanding(true) --Dont take up too many resources

local MF1CJsWadiAlJandali=SQUADRON:New(aircraft.MF1CJ.template, aircraft.MF1CJ.quantity.WadiAlJandali / aircraft.MF1CJ.grouping, "Wadi Al Jandali MF1CJs") --Ops.Squadron#SQUADRON
MF1CJsWadiAlJandali:SetGrouping(aircraft.MF1CJ.grouping) --aircraft per group.
MF1CJsWadiAlJandali:SetSkill(aircraft.MF1CJ.skill) --AI skill level
MF1CJsWadiAlJandali:AddMissionCapability(aircraft.MF1CJ.missionCapability, aircraft.MF1CJ.performance) --Squad can do these missions
MF1CJsWadiAlJandali:SetMissionRange(aircraft.MF1CJ.range) --Squad will be considered for targets within distance of its airwing location.
MF1CJsWadiAlJandali:SetTakeoffCold() --Cold start
MF1CJsWadiAlJandali:SetDespawnAfterLanding(true) --Dont take up too many resources

local MF1CJsAzZaqaziq=SQUADRON:New(aircraft.MF1CJ.template, aircraft.MF1CJ.quantity.AzZaqaziq / aircraft.MF1CJ.grouping, "Az Zaqaziq MF1CJs") --Ops.Squadron#SQUADRON
MF1CJsAzZaqaziq:SetGrouping(aircraft.MF1CJ.grouping) --aircraft per group.
MF1CJsAzZaqaziq:SetSkill(aircraft.MF1CJ.skill) --AI skill level
MF1CJsAzZaqaziq:AddMissionCapability(aircraft.MF1CJ.missionCapability, aircraft.MF1CJ.performance) --Squad can do these missions
MF1CJsAzZaqaziq:SetMissionRange(aircraft.MF1CJ.range) --Squad will be considered for targets within distance of its airwing location.
MF1CJsAzZaqaziq:SetTakeoffCold() --Cold start
MF1CJsAzZaqaziq:SetDespawnAfterLanding(true) --Dont take up too many resources

local MF1CJsAlMansurah=SQUADRON:New(aircraft.MF1CJ.template, aircraft.MF1CJ.quantity.AlMansurah / aircraft.MF1CJ.grouping, "Al Mansurah MF1CJs") --Ops.Squadron#SQUADRON
MF1CJsAlMansurah:SetGrouping(aircraft.MF1CJ.grouping) --aircraft per group.
MF1CJsAlMansurah:SetSkill(aircraft.MF1CJ.skill) --AI skill level
MF1CJsAlMansurah:AddMissionCapability(aircraft.MF1CJ.missionCapability, aircraft.MF1CJ.performance) --Squad can do these missions
MF1CJsAlMansurah:SetMissionRange(aircraft.MF1CJ.range) --Squad will be considered for targets within distance of its airwing location.
MF1CJsAlMansurah:SetTakeoffCold() --Cold start
MF1CJsAlMansurah:SetDespawnAfterLanding(true) --Dont take up too many resources

local MF1CJsKibrit=SQUADRON:New(aircraft.MF1CJ.template, aircraft.MF1CJ.quantity.Kibrit / aircraft.MF1CJ.grouping, "Kibrit MF1CJs") --Ops.Squadron#SQUADRON
MF1CJsKibrit:SetGrouping(aircraft.MF1CJ.grouping) --aircraft per group.
MF1CJsKibrit:SetSkill(aircraft.MF1CJ.skill) --AI skill level
MF1CJsKibrit:AddMissionCapability(aircraft.MF1CJ.missionCapability, aircraft.MF1CJ.performance) --Squad can do these missions
MF1CJsKibrit:SetMissionRange(aircraft.MF1CJ.range) --Squad will be considered for targets within distance of its airwing location.
MF1CJsKibrit:SetTakeoffCold() --Cold start
MF1CJsKibrit:SetDespawnAfterLanding(true) --Dont take up too many resources

local MF1CJsAbuSuwayr=SQUADRON:New(aircraft.MF1CJ.template, aircraft.MF1CJ.quantity.AbuSuwayr / aircraft.MF1CJ.grouping, "Abu Suwayr MF1CJs") --Ops.Squadron#SQUADRON
MF1CJsAbuSuwayr:SetGrouping(aircraft.MF1CJ.grouping) --aircraft per group.
MF1CJsAbuSuwayr:SetSkill(aircraft.MF1CJ.skill) --AI skill level
MF1CJsAbuSuwayr:AddMissionCapability(aircraft.MF1CJ.missionCapability, aircraft.MF1CJ.performance) --Squad can do these missions
MF1CJsAbuSuwayr:SetMissionRange(aircraft.MF1CJ.range) --Squad will be considered for targets within distance of its airwing location.
MF1CJsAbuSuwayr:SetTakeoffCold() --Cold start
MF1CJsAbuSuwayr:SetDespawnAfterLanding(true) --Dont take up too many resources


--New(Object name they work with that must be static object on map, name of the airwing)
CairoWestAirwing=AIRWING:New("Cairo West Warehouse", "Cairo West Airwing") --Ops.AirWing#AIRWING
CairoIntlAirwing=AIRWING:New("Cairo Intl Warehouse", "Cairo Intl Airwing") --Ops.AirWing#AIRWING
WadiAlJandaliAirwing=AIRWING:New("Wadi Al Jandali Warehouse", "Wadi Al Jandali Airwing") --Ops.AirWing#AIRWING
AzZaqaziqAirwing=AIRWING:New("Az Zaqaziq Warehouse", "Az Zaqaziq Airwing") --Ops.AirWing#AIRWING
AlMansurahAirwing=AIRWING:New("Al Mansurah Warehouse", "Al Mansurah Airwing") --Ops.AirWing#AIRWING
KibritAirwing=AIRWING:New("Kibrit Warehouse", "Kibrit Airwing") --Ops.AirWing#AIRWING
AbuSuwayrAirwing=AIRWING:New("Abu Suwayr Warehouse", "Abu Suwayr Airwing") --Ops.AirWing#AIRWING


--Cairo West Load
CairoWestAirwing:AddSquadron(F16sCairoWest)
CairoWestAirwing:AddSquadron(MiG29sCairoWest)
CairoWestAirwing:AddSquadron(M2000CsCairoWest)
CairoWestAirwing:AddSquadron(MF1CJsCairoWest)

CairoWestAirwing:NewPayload(aircraft.F16.payloads[1].template, aircraft.F16.payloads[1].CairoWest.quantity, aircraft.F16.payloads[1].roles, aircraft.F16.payloads[1].CairoWest.skill)
CairoWestAirwing:NewPayload(aircraft.MiG29S.payloads[1].template, aircraft.MiG29S.payloads[1].CairoWest.quantity, aircraft.MiG29S.payloads[1].roles, aircraft.MiG29S.payloads[1].CairoWest.skill)
CairoWestAirwing:NewPayload(aircraft.MiG29S.payloads[2].template, aircraft.MiG29S.payloads[2].CairoWest.quantity, aircraft.MiG29S.payloads[2].roles, aircraft.MiG29S.payloads[2].CairoWest.skill)
CairoWestAirwing:NewPayload(aircraft.M2000C.payloads[1].template, aircraft.M2000C.payloads[1].CairoWest.quantity, aircraft.M2000C.payloads[1].roles, aircraft.M2000C.payloads[1].CairoWest.skill)
CairoWestAirwing:NewPayload(aircraft.MF1CJ.payloads[1].template, aircraft.MF1CJ.payloads[1].CairoWest.quantity, aircraft.MF1CJ.payloads[1].roles, aircraft.MF1CJ.payloads[1].CairoWest.skill)


--Cairo Intl Load
CairoIntlAirwing:AddSquadron(F16sCairoIntl)
CairoIntlAirwing:AddSquadron(MiG29sCairoIntl)
CairoIntlAirwing:AddSquadron(M2000CsCairoIntl)
CairoIntlAirwing:AddSquadron(MF1CJsCairoIntl)

CairoIntlAirwing:NewPayload(aircraft.F16.payloads[1].template, aircraft.F16.payloads[1].CairoIntl.quantity, aircraft.F16.payloads[1].roles, aircraft.F16.payloads[1].CairoIntl.skill)
CairoIntlAirwing:NewPayload(aircraft.MiG29S.payloads[1].template, aircraft.MiG29S.payloads[1].CairoIntl.quantity, aircraft.MiG29S.payloads[1].roles, aircraft.MiG29S.payloads[1].CairoIntl.skill)
CairoIntlAirwing:NewPayload(aircraft.MiG29S.payloads[2].template, aircraft.MiG29S.payloads[2].CairoIntl.quantity, aircraft.MiG29S.payloads[2].roles, aircraft.MiG29S.payloads[2].CairoIntl.skill)
CairoIntlAirwing:NewPayload(aircraft.M2000C.payloads[1].template, aircraft.M2000C.payloads[1].CairoIntl.quantity, aircraft.M2000C.payloads[1].roles, aircraft.M2000C.payloads[1].CairoIntl.skill)
CairoIntlAirwing:NewPayload(aircraft.MF1CJ.payloads[1].template, aircraft.MF1CJ.payloads[1].CairoIntl.quantity, aircraft.MF1CJ.payloads[1].roles, aircraft.MF1CJ.payloads[1].CairoIntl.skill)


--Wadi Al Jandali Load
WadiAlJandaliAirwing:AddSquadron(F16sWadiAlJandali)
WadiAlJandaliAirwing:AddSquadron(MiG29sWadiAlJandali)
WadiAlJandaliAirwing:AddSquadron(M2000CsWadiAlJandali)
WadiAlJandaliAirwing:AddSquadron(MF1CJsWadiAlJandali)

WadiAlJandaliAirwing:NewPayload(aircraft.F16.payloads[1].template, aircraft.F16.payloads[1].WadiAlJandali.quantity, aircraft.F16.payloads[1].roles, aircraft.F16.payloads[1].WadiAlJandali.skill)
WadiAlJandaliAirwing:NewPayload(aircraft.MiG29S.payloads[1].template, aircraft.MiG29S.payloads[1].WadiAlJandali.quantity, aircraft.MiG29S.payloads[1].roles, aircraft.MiG29S.payloads[1].WadiAlJandali.skill)
WadiAlJandaliAirwing:NewPayload(aircraft.MiG29S.payloads[2].template, aircraft.MiG29S.payloads[2].WadiAlJandali.quantity, aircraft.MiG29S.payloads[2].roles, aircraft.MiG29S.payloads[2].WadiAlJandali.skill)
WadiAlJandaliAirwing:NewPayload(aircraft.M2000C.payloads[1].template, aircraft.M2000C.payloads[1].WadiAlJandali.quantity, aircraft.M2000C.payloads[1].roles, aircraft.M2000C.payloads[1].WadiAlJandali.skill)
WadiAlJandaliAirwing:NewPayload(aircraft.MF1CJ.payloads[1].template, aircraft.MF1CJ.payloads[1].WadiAlJandali.quantity, aircraft.MF1CJ.payloads[1].roles, aircraft.MF1CJ.payloads[1].WadiAlJandali.skill)


--AzZaqaziq Load
AzZaqaziqAirwing:AddSquadron(F16sAzZaqaziq)
AzZaqaziqAirwing:AddSquadron(MiG29sAzZaqaziq)
AzZaqaziqAirwing:AddSquadron(M2000CsAzZaqaziq)
AzZaqaziqAirwing:AddSquadron(MF1CJsAzZaqaziq)

AzZaqaziqAirwing:NewPayload(aircraft.F16.payloads[1].template, aircraft.F16.payloads[1].AzZaqaziq.quantity, aircraft.F16.payloads[1].roles, aircraft.F16.payloads[1].AzZaqaziq.skill)
AzZaqaziqAirwing:NewPayload(aircraft.MiG29S.payloads[1].template, aircraft.MiG29S.payloads[1].AzZaqaziq.quantity, aircraft.MiG29S.payloads[1].roles, aircraft.MiG29S.payloads[1].AzZaqaziq.skill)
AzZaqaziqAirwing:NewPayload(aircraft.MiG29S.payloads[2].template, aircraft.MiG29S.payloads[2].AzZaqaziq.quantity, aircraft.MiG29S.payloads[2].roles, aircraft.MiG29S.payloads[2].AzZaqaziq.skill)
AzZaqaziqAirwing:NewPayload(aircraft.M2000C.payloads[1].template, aircraft.M2000C.payloads[1].AzZaqaziq.quantity, aircraft.M2000C.payloads[1].roles, aircraft.M2000C.payloads[1].AzZaqaziq.skill)
AzZaqaziqAirwing:NewPayload(aircraft.MF1CJ.payloads[1].template, aircraft.MF1CJ.payloads[1].AzZaqaziq.quantity, aircraft.MF1CJ.payloads[1].roles, aircraft.MF1CJ.payloads[1].AzZaqaziq.skill)


--Al Mansurah Load
AlMansurahAirwing:AddSquadron(F16sAlMansurah)
AlMansurahAirwing:AddSquadron(MiG29sAlMansurah)
AlMansurahAirwing:AddSquadron(M2000CsAlMansurah)
AlMansurahAirwing:AddSquadron(MF1CJsAlMansurah)

AlMansurahAirwing:NewPayload(aircraft.F16.payloads[1].template, aircraft.F16.payloads[1].AlMansurah.quantity, aircraft.F16.payloads[1].roles, aircraft.F16.payloads[1].AlMansurah.skill)
AlMansurahAirwing:NewPayload(aircraft.MiG29S.payloads[1].template, aircraft.MiG29S.payloads[1].AlMansurah.quantity, aircraft.MiG29S.payloads[1].roles, aircraft.MiG29S.payloads[1].AlMansurah.skill)
AlMansurahAirwing:NewPayload(aircraft.MiG29S.payloads[2].template, aircraft.MiG29S.payloads[2].AlMansurah.quantity, aircraft.MiG29S.payloads[2].roles, aircraft.MiG29S.payloads[2].AlMansurah.skill)
AlMansurahAirwing:NewPayload(aircraft.M2000C.payloads[1].template, aircraft.M2000C.payloads[1].AlMansurah.quantity, aircraft.M2000C.payloads[1].roles, aircraft.M2000C.payloads[1].AlMansurah.skill)
AlMansurahAirwing:NewPayload(aircraft.MF1CJ.payloads[1].template, aircraft.MF1CJ.payloads[1].AlMansurah.quantity, aircraft.MF1CJ.payloads[1].roles, aircraft.MF1CJ.payloads[1].AlMansurah.skill)


--Kibrit Load
KibritAirwing:AddSquadron(F16sKibrit)
KibritAirwing:AddSquadron(MiG29sKibrit)
KibritAirwing:AddSquadron(M2000CsKibrit)
KibritAirwing:AddSquadron(MF1CJsKibrit)

KibritAirwing:NewPayload(aircraft.F16.payloads[1].template, aircraft.F16.payloads[1].Kibrit.quantity, aircraft.F16.payloads[1].roles, aircraft.F16.payloads[1].Kibrit.skill)
KibritAirwing:NewPayload(aircraft.MiG29S.payloads[1].template, aircraft.MiG29S.payloads[1].Kibrit.quantity, aircraft.MiG29S.payloads[1].roles, aircraft.MiG29S.payloads[1].Kibrit.skill)
KibritAirwing:NewPayload(aircraft.MiG29S.payloads[2].template, aircraft.MiG29S.payloads[2].Kibrit.quantity, aircraft.MiG29S.payloads[2].roles, aircraft.MiG29S.payloads[2].Kibrit.skill)
KibritAirwing:NewPayload(aircraft.M2000C.payloads[1].template, aircraft.M2000C.payloads[1].Kibrit.quantity, aircraft.M2000C.payloads[1].roles, aircraft.M2000C.payloads[1].Kibrit.skill)
KibritAirwing:NewPayload(aircraft.MF1CJ.payloads[1].template, aircraft.MF1CJ.payloads[1].Kibrit.quantity, aircraft.MF1CJ.payloads[1].roles, aircraft.MF1CJ.payloads[1].Kibrit.skill)


--Abu Suwayr Load
AbuSuwayrAirwing:AddSquadron(F16sAbuSuwayr)
AbuSuwayrAirwing:AddSquadron(MiG29sAbuSuwayr)
AbuSuwayrAirwing:AddSquadron(M2000CsAbuSuwayr)
AbuSuwayrAirwing:AddSquadron(MF1CJsAbuSuwayr)

AbuSuwayrAirwing:NewPayload(aircraft.F16.payloads[1].template, aircraft.F16.payloads[1].AbuSuwayr.quantity, aircraft.F16.payloads[1].roles, aircraft.F16.payloads[1].AbuSuwayr.skill)
AbuSuwayrAirwing:NewPayload(aircraft.MiG29S.payloads[1].template, aircraft.MiG29S.payloads[1].AbuSuwayr.quantity, aircraft.MiG29S.payloads[1].roles, aircraft.MiG29S.payloads[1].AbuSuwayr.skill)
AbuSuwayrAirwing:NewPayload(aircraft.MiG29S.payloads[2].template, aircraft.MiG29S.payloads[2].AbuSuwayr.quantity, aircraft.MiG29S.payloads[2].roles, aircraft.MiG29S.payloads[2].AbuSuwayr.skill)
AbuSuwayrAirwing:NewPayload(aircraft.M2000C.payloads[1].template, aircraft.M2000C.payloads[1].AbuSuwayr.quantity, aircraft.M2000C.payloads[1].roles, aircraft.M2000C.payloads[1].AbuSuwayr.skill)
AbuSuwayrAirwing:NewPayload(aircraft.MF1CJ.payloads[1].template, aircraft.MF1CJ.payloads[1].AbuSuwayr.quantity, aircraft.MF1CJ.payloads[1].roles, aircraft.MF1CJ.payloads[1].AbuSuwayr.skill)


--Set home airbase
CairoWestAirwing:SetAirbase(AIRBASE:FindByName("Cairo West")) --airbase
CairoIntlAirwing:SetAirbase(AIRBASE:FindByName("Cairo Intl")) --airbase
WadiAlJandaliAirwing:SetAirbase(AIRBASE:FindByName("Wadi Al Jandali")) --airbase
AzZaqaziqAirwing:SetAirbase(AIRBASE:FindByName("AzZaqaziq")) --airbase
AlMansurahAirwing:SetAirbase(AIRBASE:FindByName("Al Mansurah")) --airbase
KibritAirwing:SetAirbase(AIRBASE:FindByName("Kibrit Air Base")) --airbase
AbuSuwayrAirwing:SetAirbase(AIRBASE:FindByName("Abu Suwayr")) --airbase


--Start
CairoWestAirwing:Start()
CairoIntlAirwing:Start()
WadiAlJandaliAirwing:Start()
AzZaqaziqAirwing:Start()
AlMansurahAirwing:Start()
KibritAirwing:Start()
AbuSuwayrAirwing:Start()


--Define CHIEF.  
Chief=CHIEF:New(coalition.side.RED, DetectionSetGroup)

--Add border zone.
Chief:AddBorderZone(REDBorderZone)

--Add airwing(s) to the chief.
Chief:AddAirwing(CairoWestAirwing)
Chief:AddAirwing(CairoIntlAirwing)
Chief:AddAirwing(WadiAlJandaliAirwing)
Chief:AddAirwing(AzZaqaziqAirwing)
Chief:AddAirwing(AlMansurahAirwing)
Chief:AddAirwing(KibritAirwing)
Chief:AddAirwing(AbuSuwayrAirwing)

--Set strategy to DEFENSIVE: Only targets within the border of the chief's territory are attacked.
Chief:SetStrategy(CHIEF.Strategy.DEFENSIVE)

--Chief:AddCapZone(REDCapZone1, 24000, 250, 360, 15) --original cap zone

--Start Chief after one second.
Chief:Start()