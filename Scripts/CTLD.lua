CTLD_Version = "vCENTCOM V3.0.0"
env.info("CTLD Troop Logistics Depoyment "..CTLD_Version.." updated 06/5/2023")

local FARPFreq = 130
local FARPName = 1 -- numbers 1..10

local FARPClearnames = {
  [1]="London",
  [2]="Dallas",
  [3]="Paris",
  [4]="Moscow",
  [5]="Berlin",
  [6]="Rome",
  [7]="Madrid",
  [8]="Warsaw",
  [9]="Dublin",
  [10]="Perth",
  }


  -- Enable JTAC
local recceGroup = SET_GROUP:New():FilterPrefixes("JTC"):FilterCoalitions("blue"):FilterOnce()
local autolase = AUTOLASE:New(recceGroup, coalition.side.BLUE, "12th ACCS JTAC Team", nil)

-- JTAC settings
autolase:SetLasingParameters(35000, 300) -- Might not be needed. I believe autolase doesn't care about vertical distance, only horizontal. Unsure.
autolase:SetSmokeTargets(true, SMOKECOLOR.Red) -- Deploy smoke on targets automatically
autolase:SetNotifyPilots(true) -- Whether to flash notifications on screen when target changes, etc.
autolase:SetLaserCoolDown(false) -- Prevents laser from turning off after 5 minutes?
autolase:SetMaxLasingTargets(1) -- Lase only 1 target at once

-- Starting CTLD

local CC_CTLD = CTLD:New(coalition.side.BLUE, {"Redhawk", "Warrior", "Wolfpack"}, "82nd CAB")

local herccargo = CTLD_HERCULES:New("blue", "Raider", CC_CTLD)

env.info("CTLD Has been Sarted")

-- Defining Unit Capabilities

CC_CTLD:UnitCapabilities("UH-60L", true, true, 2, 14, 20, 3500)
CC_CTLD:UnitCapabilities("AH-64D_BLK_II", false, false, 0, 0, 20, 200)
CC_CTLD:UnitCapabilities("Hercules", true, true, 7, 64, 25, 19000)


-- Creating Cargo Types

   -- Troops

   CC_CTLD:AddTroopsCargo("Infantry Squad", {"IFS"}, CTLD_CARGO.Enum.TROOPS, 5, 80)
   CC_CTLD:AddTroopsCargo("Infantry Platoon", {"IFP"}, CTLD_CARGO.Enum.TROOPS, 10, 80)
   CC_CTLD:AddTroopsCargo("Mortar Squad", {"MFS"}, CTLD_CARGO.Enum.TROOPS, 3, 100)
   CC_CTLD:AddTroopsCargo("Anti Air Squad", {"AAS"}, CTLD_CARGO.Enum.TROOPS, 5, 100)
   CC_CTLD:AddTroopsCargo("Spec Ops Squad", {"SOS"}, CTLD_CARGO.Enum.TROOPS, 6, 33)
   CC_CTLD:AddTroopsCargo("JTAC Squad", {"JTC"}, CTLD_CARGO.Enum.TROOPS, 4, 33)
   CC_CTLD:AddTroopsCargo("VIP", {"VIP"}, CTLD_CARGO.Enum.TROOPS, 1, 25)
   CC_CTLD:AddTroopsCargo("Engineers", {"ENG"}, CTLD_CARGO.Enum.TROOPS, 5, 35)

   -- Vehicles

   CC_CTLD:AddCratesCargo("M2A2 Bradley", {"M2A2Bradley"}, CTLD_CARGO.Enum.VEHICLE, 2, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("Scout Humvee", {"ScoutHumvee"}, CTLD_CARGO.Enum.VEHICLE, 2, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("Tow Humvee", {"TowHumvee"}, CTLD_CARGO.Enum.VEHICLE, 2, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("IFV Lav 25", {"IFVLav25"}, CTLD_CARGO.Enum.VEHICLE, 2, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("M109", {"M109"}, CTLD_CARGO.Enum.VEHICLE, 2, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("MLRS M270", {"MLRSM270"}, CTLD_CARGO.Enum.VEHICLE, 2, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("Hawk SAM Site", {"HawkSAMSite"}, CTLD_CARGO.Enum.VEHICLE, 4, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("Avengers", {"Avengers"}, CTLD_CARGO.Enum.VEHICLE, 2, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("Vulcan", {"Vulcan"}, CTLD_CARGO.Enum.VEHICLE, 2, 0, nil, "Vehicles")
   CC_CTLD:AddCratesCargo("NASAM", {"NASAMSite"}, CTLD_CARGO.Enum.VEHICLE, 4, 0, nil, "Vehicles")

   -- Structures

   CC_CTLD:AddCratesCargo("FARP", {"FARP Unit"}, CTLD_CARGO.Enum.FOB, 6, 0, nil, "Structures")
   CC_CTLD:AddCratesCargo("Outpost", {"Outpost Unit"}, CTLD_CARGO.Enum.FOB, 4, 0, nil, "Structures")


    -- Resupplies   
   CC_CTLD:AddStaticsCargo("Ammo Crate", 0, nil, "Supplies")
   CC_CTLD:AddStaticsCargo("Food/Medical Crate", 0, nil, "Supplies")
   CC_CTLD:AddStaticsCargo("Fuel Crate", 0, nil, "Supplies")
   CC_CTLD:AddStaticsCargo("Parts Crate", 0, nil, "Supplies")
   CC_CTLD:AddStaticsCargo("Mail Crate", 0, nil, "Supplies")


-- Load Zones
CC_CTLD:AddCTLDZone("pickzone1", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("pickzone2", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("pickzone3", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("pickzone4", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("pickzone5", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("USS Tarawa",CTLD.CargoZoneType.SHIP, SMOKECOLOR.Blue, true, true, 245, 37)
CC_CTLD:AddCTLDZone("USS America",CTLD.CargoZoneType.SHIP, SMOKECOLOR.Blue, true, true, 245, 37)
CC_CTLD:AddCTLDZone("RoughRider",CTLD.CargoZoneType.SHIP, SMOKECOLOR.Blue, true, true, 330, 74)

-- Options
CC_CTLD.nobuildinloadzones = false
CC_CTLD.movetroopsdistance = 7000
CC_CTLD.CrateDistance = 100
CC_CTLD.hoverautoloading = true
CC_CTLD.maximumHoverHeight = 60
CC_CTLD.forcehoverload = false
CC_CTLD.allowcratepickupagain = true
CC_CTLD.dropcratesanywhere = true
CC_CTLD.cratecountry = country.id.USA
CC_CTLD.buildtime = 0
CC_CTLD.usesubcats = true
CC_CTLD.HercMinAngels = 155
CC_CTLD.HercMaxAngels = 3000
CC_CTLD.HercMaxSpeed = 77 --150kts

-- Debug
CC_CTLD.movecratesbeforebuild = true


CC_CTLD:Start(5)


-- DEBUG --
--CC_CTLD.movecratesbeforebuild = false

 --- (Internal) Function to generate valid UHF Frequencies
-- @param #CTLD self
function CC_CTLD:_GenerateUHFrequencies()
  self:T(self.lid .. " _GenerateUHFrequencies")
    self.FreeUHFFrequencies = {}
	self.UsedUHFFrequencies = { 255.000, 256.000, 257.000, 260.000, 258.000, 241.000, 241.500, 241.600, 241.700, 371.800, 360.100, 340.775, 250.250, 
								251.650, 250.050, 251.700, 246.000, 320.100, 320.300, 320.400, 320.500, 320.600, 321.100, 321.200, 321.300, 321.400, 
								262.000, 230.000, 243.000, 235.000, 220.000, 250.000, 226.000, 225.000, 225.100, 225.200, 225.300, 250.850, 251.100 }
    self.FreeUHFFrequencies = UTILS.GenerateUHFrequencies()    
    return self
end

--- (Internal) Function to generate valid FM Frequencies
-- @param #CTLD self
function CC_CTLD:_GenerateFMFrequencies()
  self:T(self.lid .. " _GenerateFMrequencies")
    self.FreeFMFrequencies = {}
	self.UsedFMFrequencies = { 33.00, 33.10, 33.20, 33.30, 33.40, 32.00, 32.10, 32.20, 32.30, 32.40, 34.00, 34.10, 34.20, 34.30, 34.40, 30.00, 30.10, 30.20, 30.30, 30.40, 31.00 }
    self.FreeFMFrequencies = UTILS.GenerateFMFrequencies()
    return self
end

--- (Internal) Populate table with available VHF beacon frequencies.
-- @param #CTLD self
function CC_CTLD:_GenerateVHFrequencies()
  self:T(self.lid .. " _GenerateVHFrequencies")
  self.FreeVHFFrequencies = {}
  self.UsedVHFFrequencies = { 129.750, 133.000, 134.000, 135.000, 136.000, 127.500, 127.400, 127.300, 129.000, 129.100, 122.800, 118.100, 118.200, 
								118.300, 118.400, 141.000, 140.000, 125.500, 139.000, 139.100, 139.200, 139.300, 138.000, 138.100, 138.200, 138.300, 
								138.400, 138.500, 125.000, 125.100, 125.200, 125.300, 131.000, 131.100, 131.200, 131.300 }
  self.FreeVHFFrequencies = UTILS.GenerateVHFrequencies()
  return self
end 

function BuildAFARP(Coordinate)
  local coord = Coordinate -- Core.Point#COORDINATE
  
  FARPFreq = FARPFreq + 1
  FARPName = FARPName + 1
  Heading = 0
  local FarpName = ((FARPName-1)%10)+1
  local FName = FARPClearnames[FarpName]

  local ZoneSpawn = ZONE_RADIUS:New("FARP "..FName,Coordinate:GetVec2(),160,false)
  
  -- Create a SPAWNSTATIC object from a template static FARP object.
  local SpawnStaticFarp1=SPAWNSTATIC:NewFromStatic("Static Invisible FARP Template-1", country.id.USA)
  local SpawnStaticFarp2=SPAWNSTATIC:NewFromStatic("Static Invisible FARP Template-1", country.id.USA)

  
  -- Spawning FARPS is special in DCS. Therefore, we need to specify that this is a FARP. We also set the callsign and the frequency.
  SpawnStaticFarp1:InitFARP(FARPName, FARPFreq, 0)
  SpawnStaticFarp1:InitDead(false)

  SpawnStaticFarp2:InitFARP(FARPName, FARPFreq, 0)
  SpawnStaticFarp2:InitDead(false)
  
  -- Spawn FARP 
  local FarpBerlin1=SpawnStaticFarp1:SpawnFromCoordinate(coord:Translate(50, 0), Heading, "FARP "..FName.. " 1")

  local FarpBerlin2=SpawnStaticFarp2:SpawnFromCoordinate(coord:Translate(50, 180), Heading, "FARP "..FName.. " 2")

  -- Spawn Tires
  local tire1 = SPAWNSTATIC:NewFromStatic("Static Tire Template-1",country.id.USA)
  local tire2 = SPAWNSTATIC:NewFromStatic("Static Tire Template-1",country.id.USA)

  tire1:SpawnFromCoordinate(coord:Translate(50, 0),Heading,"Tire1 "..FName)
  tire2:SpawnFromCoordinate(coord:Translate(50, 180),Heading,"Tire2 "..FName)
  
  -- ATC and services
  local FarpVehicles = SPAWN:NewWithAlias("FARP Vehicles Template","FARP "..FName.." Technicals")
  FarpVehicles:InitHeading(0)
  local FarpVCoord = coord:Translate(125,0)
  FarpVehicles:SpawnFromCoordinate(FarpVCoord)
  
  local base = 330
  local delta = 30
  
  local windsock = SPAWNSTATIC:NewFromStatic("Static Windsock Template-1",country.id.USA)
  local sockcoord = coord:Translate(125,base)
  windsock:SpawnFromCoordinate(sockcoord,Heading,"Windsock "..FName)
  base=base-delta
  
  local fueldepot = SPAWNSTATIC:NewFromStatic("Static FARP Fuel Depot Template-1",country.id.USA)
  local fuelcoord = coord:Translate(125,base)
  fueldepot:SpawnFromCoordinate(fuelcoord,Heading,"Fueldepot "..FName)
  base=base-delta
  
  local ammodepot = SPAWNSTATIC:NewFromStatic("Static FARP Ammo Storage Template-1",country.id.USA)
  local ammocoord = coord:Translate(125,base)
  ammodepot:SpawnFromCoordinate(ammocoord,Heading,"Ammodepot "..FName)
  base=base-delta
  
  local CommandPost = SPAWNSTATIC:NewFromStatic("Static FARP Command Post Template-1",country.id.USA)
  local CommandCoord = coord:Translate(125,base)
  CommandPost:SpawnFromCoordinate(CommandCoord,Heading,"Command Post "..FName)
  base=base-delta
  
  local Tent1 = SPAWNSTATIC:NewFromStatic("Static FARP Tent Template-1",country.id.USA)
  local Tent1Coord = coord:Translate(125,base)
  Tent1:SpawnFromCoordinate(Tent1Coord,Heading,"Command Tent "..FName)
  base=base-delta
  
  local Tent2 = SPAWNSTATIC:NewFromStatic("Static FARP Tent Template-1",country.id.USA)
  local Tent2Coord = coord:Translate(125,base)
  Tent2:SpawnFromCoordinate(Tent2Coord,Heading,"Command Tent2 "..FName)
   
  CC_CTLD:AddCTLDZone("FARP "..FName,CTLD.CargoZoneType.LOAD,SMOKECOLOR.Blue,true,true)
  CC_CTLD:ActivateZone("FARP "..FName,CTLD.CargoZoneType.LOAD)
  local m  = MESSAGE:New(string.format("FARP %s in operation!",FName),15,"CTLD"):ToBlue()

end

function BuildAnOutpost(Coordinate, Heading)
  local Outpost = SPAWNSTATIC:NewFromStatic("Static FARP Tent Template-1")
  local Tower = SPAWNSTATIC:NewFromStatic("Static Tower Template")

  Outpost:SpawnFromCoordinate(Coordinate, 0, "Outpost")
  Tower:SpawnFromCoordinate(Coordinate:Translate(18, 0), 0, "Watch Tower")

end

function EnableJTAC(spawnJTACs)
  local name = spawnJTACs:GetUnit(1):GetName()
  recceGroup:AddGroup(spawnJTACs)
  autolase:SetRecceLaserCode(name, 1688)
  autolase:SetRecceSmokeColor(name, SMOKECOLOR.Red)
end

function CC_CTLD:OnAfterCratesBuild(From,Event,To,Group,Unit,Vehicle)
  local name = Vehicle:GetName()
  if string.match(name,"FARP Unit",1,true) then
    local Coord = Vehicle:GetCoordinate()
    Vehicle:Destroy(false)
    BuildAFARP(Coord)
  
  elseif string.match(name,"Outpost Unit",1,true) then
    local Coord = Vehicle:GetCoordinate()
    Vehicle:Destroy(false)
    BuildAnOutpost(Coord)
  end
end

function CC_CTLD:OnAfterTroopsDeployed(From,Event,To,Group,Unit,Troops)
  local name = Troops:GetName()
  if string.match(name, "JTC") then
    EnableJTAC(Troops)
  end
end

function CC_CTLD:OnAfterTroopsExtracted(From,Event,To,Group,Unit,Troops)
  local name = Troops:GetName()
  if string.match(name, "JTC") then
    recceGroup:RemoveGroupsByName(Troops:GetName())
  end
end