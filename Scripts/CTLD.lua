CTLD_Version = "vCENTCOM V3.0.0"
env.info("CTLD Troop Logistics Depoyment "..CTLD_Version.." updated 03/13/2024")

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

local CC_CTLD = CTLD:New(coalition.side.BLUE, {"Mustang", "Flipper", "Warrior", "Wolfpack"}, "82nd CAB") --helicopter CTLD

local herccargo = CTLD_HERCULES:New("blue", "Raider", CC_CTLD) --c130 CTLD and connect to helicopter ctld

env.info("CTLD Has been Sarted") --log message

--Defining Unit Capabilities
--unit type, can carry crates, can carry troops, max crates, max trrops, length in meters, max cargo weight in kgs
CC_CTLD:UnitCapabilities("UH-60L", true, true, 2, 14, 20, 3500)
CC_CTLD:SetUnitCapabilities("CH-47Fbl1", true, true, 4, 33, 20, 7000)
CC_CTLD:UnitCapabilities("AH-64D_BLK_II", false, false, 0, 0, 20, 200)
CC_CTLD:UnitCapabilities("Hercules", true, true, 7, 64, 25, 19000)


--Creating Cargo Types

--Troops
--displayed name, template(s) from miz, enumeration type, number of troops in template, weight per troop
CC_CTLD:AddTroopsCargo("Infantry Squad", {"IFS"}, CTLD_CARGO.Enum.TROOPS, 5, 80)
CC_CTLD:AddTroopsCargo("Infantry Platoon", {"IFP"}, CTLD_CARGO.Enum.TROOPS, 10, 80)
CC_CTLD:AddTroopsCargo("Infantry Platoon Large", {"IPL"}, CTLD_CARGO.Enum.TROOPS, 30, 80)
CC_CTLD:AddTroopsCargo("Mortar Squad", {"MFS"}, CTLD_CARGO.Enum.TROOPS, 3, 100)
CC_CTLD:AddTroopsCargo("Anti Air Squad", {"AAS"}, CTLD_CARGO.Enum.TROOPS, 5, 100)
CC_CTLD:AddTroopsCargo("Spec Ops Squad", {"SOS"}, CTLD_CARGO.Enum.TROOPS, 6, 80)
CC_CTLD:AddTroopsCargo("JTAC Squad", {"JTC"}, CTLD_CARGO.Enum.TROOPS, 4, 72)
CC_CTLD:AddTroopsCargo("VIP", {"VIP"}, CTLD_CARGO.Enum.TROOPS, 1, 68)
CC_CTLD:AddTroopsCargo("Engineers", {"ENG"}, CTLD_CARGO.Enum.TROOPS, 5, 68)

--Vehicles
--displayed name, template(s) from miz, enumeration type, number of crates to build, mass per crate, stock (nil if unlimited), subcategory (used to clean menus)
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

--Structures
--displayed name, template(s) from miz, enumeration type, number of crates to build, mass per crate, stock (nil if unlimited), subcategory (used to clean menus)
CC_CTLD:AddCratesCargo("FARP", {"FARP Unit"}, CTLD_CARGO.Enum.FOB, 6, 0, nil, "Structures")
CC_CTLD:AddCratesCargo("Outpost", {"Outpost Unit"}, CTLD_CARGO.Enum.FOB, 4, 0, nil, "Structures")


-- Resupplies   
--displayed name, mass per crate, stock (nil if unlimited), subcategory (used to clean menus)
CC_CTLD:AddStaticsCargo("Ammo Crate", 0, nil, "Supplies")
CC_CTLD:AddStaticsCargo("Food/Medical Crate", 0, nil, "Supplies")
CC_CTLD:AddStaticsCargo("Fuel Crate", 0, nil, "Supplies")
CC_CTLD:AddStaticsCargo("Parts Crate", 0, nil, "Supplies")
CC_CTLD:AddStaticsCargo("Mail Crate", 0, nil, "Supplies")


-- Load Zones
--zone name, zone type, smoke color when requested, active, has radio beacon, ship length (if applicable), ship width (if applicable)
CC_CTLD:AddCTLDZone("pickzone1", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("pickzone2", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("pickzone3", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("pickzone4", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("pickzone5", CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true)
CC_CTLD:AddCTLDZone("USS Tarawa", CTLD.CargoZoneType.SHIP, SMOKECOLOR.Blue, true, true, 245, 37)
CC_CTLD:AddCTLDZone("USS America", CTLD.CargoZoneType.SHIP, SMOKECOLOR.Blue, true, true, 245, 37)
CC_CTLD:AddCTLDZone("RoughRider", CTLD.CargoZoneType.SHIP, SMOKECOLOR.Blue, true, true, 330, 74)

-- Options
CC_CTLD.nobuildinloadzones = false --is building permitted in loading area?
CC_CTLD.movetroopsdistance = 7000 --distance troops are permitted to move if going to move zone
CC_CTLD.CrateDistance = 100 --distance from aircraft for crates to be registered
CC_CTLD.hoverautoloading = true --autoload crates when hovering over
CC_CTLD.maximumHoverHeight = 60 --hover height in meters
CC_CTLD.forcehoverload = false --allow loading from ground
CC_CTLD.allowcratepickupagain = true --allow crates to be picked up after placed
CC_CTLD.dropcratesanywhere = true --allow crate sto be placed anywhere
CC_CTLD.cratecountry = country.id.USA --set country of crates
CC_CTLD.buildtime = 0 --time to build crates. used with CTLD ENGINEERING
CC_CTLD.usesubcats = true --allow for subcategories in menus

-- Debug
CC_CTLD.movecratesbeforebuild = true --if in debug set to false. this allows you to build crates without having to pick them up and drop them off first


CC_CTLD:Start(5) --start after 5 seconds


--- (Internal) Function to generate valid UHF Frequencies. avoids using centcom freqs. if freq issue add to this list
function CC_CTLD:_GenerateUHFrequencies()
  self:T(self.lid .. " _GenerateUHFrequencies")
    self.FreeUHFFrequencies = {}
	self.UsedUHFFrequencies = { 255.000, 256.000, 257.000, 260.000, 258.000, 241.000, 241.500, 241.600, 241.700, 371.800, 360.100, 340.775, 250.250, 
								251.650, 250.050, 251.700, 246.000, 320.100, 320.300, 320.400, 320.500, 320.600, 321.100, 321.200, 321.300, 321.400, 
								262.000, 230.000, 243.000, 235.000, 220.000, 250.000, 226.000, 225.000, 225.100, 225.200, 225.300, 250.850, 251.100 }
    self.FreeUHFFrequencies = UTILS.GenerateUHFrequencies()    
    return self
end

--- (Internal) Function to generate valid FM Frequencies. avoids using centcom freqs. if freq issue add to this list
-- @param #CTLD self
function CC_CTLD:_GenerateFMFrequencies()
  self:T(self.lid .. " _GenerateFMrequencies")
    self.FreeFMFrequencies = {}
	self.UsedFMFrequencies = { 33.00, 33.10, 33.20, 33.30, 33.40, 32.00, 32.10, 32.20, 32.30, 32.40, 34.00, 34.10, 34.20, 34.30, 34.40, 30.00, 30.10, 30.20, 30.30, 30.40, 31.00 }
    self.FreeFMFrequencies = UTILS.GenerateFMFrequencies()
    return self
end

--- (Internal) Populate table with available VHF beacon frequencies. avoids using centcom freqs. if freq issue add to this list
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

--function to build functional FARP
function BuildAFARP(Coordinate)
  local coord = Coordinate -- Core.Point#COORDINATE create coordinate of center as passed to function

  FARPFreq = FARPFreq + 1 --increment the frequency of FARP pads
  FARPName = FARPName + 1 --increment the index of FARP name array
  Heading = 0 --specify heading to bias
  local FarpName = ((FARPName-1)%10)+1 --set name of FARP and allow for wrapping of list
  local FName = FARPClearnames[FarpName] --get name of FARP

  local ZoneSpawn = ZONE_RADIUS:New("FARP "..FName, Coordinate:GetVec2(), 160, false) --create zone around FARP for spawning and CTLD pickup

  -- Create a SPAWNSTATIC object from a template static FARP object.
  local SpawnStaticFarp1 = SPAWNSTATIC:NewFromStatic("Static Invisible FARP Template-1", country.id.USA) --create spawnable object for farp pads
  local SpawnStaticFarp2 = SPAWNSTATIC:NewFromStatic("Static Invisible FARP Template-1", country.id.USA) --create spawnable object for farp pads


  -- Spawning FARPS is special in DCS. Therefore, we need to specify that this is a FARP. We also set the callsign and the frequency.
  SpawnStaticFarp1:InitFARP(FARPName, FARPFreq, 0) --name, freq, modulation (0 = am, 1 = fm)
  SpawnStaticFarp1:InitDead(false) --dead or alive

  SpawnStaticFarp2:InitFARP(FARPName, FARPFreq, 0) --name, freq, modulation (0 = am, 1 = fm)
  SpawnStaticFarp2:InitDead(false) --dead or alive

  -- Spawn FARP 
  local FarpBerlin1=SpawnStaticFarp1:SpawnFromCoordinate(coord:Translate(50, 0), Heading, "FARP "..FName.. " 1") --spawn object at center coord offset by x meters at y heading

  local FarpBerlin2=SpawnStaticFarp2:SpawnFromCoordinate(coord:Translate(50, 180), Heading, "FARP "..FName.. " 2")--spawn object at center coord offset by x meters at y heading

  -- Spawn Tires
  local tire1 = SPAWNSTATIC:NewFromStatic("Static Tire Template-1", country.id.USA) --create spawnable object for tire markers
  local tire2 = SPAWNSTATIC:NewFromStatic("Static Tire Template-1", country.id.USA) --create spawnable object for tire markers

  tire1:SpawnFromCoordinate(coord:Translate(50, 0), Heading,"Tire1 "..FName) --spawn object at center coord offset by x meters at y heading
  tire2:SpawnFromCoordinate(coord:Translate(50, 180), Heading,"Tire2 "..FName) --spawn object at center coord offset by x meters at y heading

  -- ATC and services
  local FarpVehicles = SPAWN:NewWithAlias("FARP Vehicles Template", "FARP "..FName.." Technicals") --create spawnable vehicles based on template with given name
  FarpVehicles:InitHeading(0) --give heading units will spawn with
  local FarpVCoord = coord:Translate(125, 0) --move center coordinate by distance at bearing
  FarpVehicles:SpawnFromCoordinate(FarpVCoord) --spawn vehicles

  --spawn assets along radius from center
  local base = 330 --setup starting bearing from central point
  local delta = 30 --setup change in bearing for each spawned object

  local windsock = SPAWNSTATIC:NewFromStatic("Static Windsock Template-1", country.id.USA) --create spawnable object for wind sock
  local sockcoord = coord:Translate(125, base) --create spawn coordinate at distance in meters and bearing from center
  windsock:SpawnFromCoordinate(sockcoord, Heading, "Windsock "..FName) --spawn at coordinate with a given heading and name
  base = base - delta --set new bearing from center

  local fueldepot = SPAWNSTATIC:NewFromStatic("Static FARP Fuel Depot Template-1", country.id.USA) --create spawnable object for wind sock
  local fuelcoord = coord:Translate(125,base) --create spawn coordinate at distance in meters and bearing from center
  fueldepot:SpawnFromCoordinate(fuelcoord, Heading, "Fueldepot "..FName) --spawn at coordinate with a given heading and name
  base = base - delta --set new bearing from center

  local ammodepot = SPAWNSTATIC:NewFromStatic("Static FARP Ammo Storage Template-1", country.id.USA) --create spawnable object for wind sock
  local ammocoord = coord:Translate(125, base) --create spawn coordinate at distance in meters and bearing from center
  ammodepot:SpawnFromCoordinate(ammocoord, Heading, "Ammodepot "..FName) --spawn at coordinate with a given heading and name
  base = base - delta --set new bearing from center

  local CommandPost = SPAWNSTATIC:NewFromStatic("Static FARP Command Post Template-1", country.id.USA) --create spawnable object for wind sock
  local CommandCoord = coord:Translate(125 ,base) --create spawn coordinate at distance in meters and bearing from center
  CommandPost:SpawnFromCoordinate(CommandCoord, Heading, "Command Post "..FName) --spawn at coordinate with a given heading and name
  base = base - delta --set new bearing from center

  local Tent1 = SPAWNSTATIC:NewFromStatic("Static FARP Tent Template-1", country.id.USA) --create spawnable object for wind sock
  local Tent1Coord = coord:Translate(125, base) --create spawn coordinate at distance in meters and bearing from center
  Tent1:SpawnFromCoordinate(Tent1Coord, Heading, "Command Tent "..FName) --spawn at coordinate with a given heading and name
  base = base - delta --set new bearing from center

  local Tent2 = SPAWNSTATIC:NewFromStatic("Static FARP Tent Template-1", country.id.USA) --create spawnable object for wind sock
  local Tent2Coord = coord:Translate(125, base) --create spawn coordinate at distance in meters and bearing from center
  Tent2:SpawnFromCoordinate(Tent2Coord, Heading,"Command Tent2 "..FName) --spawn at coordinate with a given heading and name

  CC_CTLD:AddCTLDZone("FARP "..FName, CTLD.CargoZoneType.LOAD, SMOKECOLOR.Blue, true, true) --create ctld load zone
  CC_CTLD:ActivateZone("FARP "..FName, CTLD.CargoZoneType.LOAD) --activate logistics zone

  storage1 = STORAGE:New("FARP "..FName.. " 1")
  storage2 = STORAGE:New("FARP "..FName.. " 2")

  storage1:SetLiquid(STORAGE.Liquid.DIESEL, 1000) -- kgs to tons
  storage2:SetLiquid(STORAGE.Liquid.DIESEL, 1000) -- kgs to tons
  storage1:SetLiquid(STORAGE.Liquid.GASOLINE, 1000)
  storage2:SetLiquid(STORAGE.Liquid.GASOLINE, 1000)
  storage1:SetLiquid(STORAGE.Liquid.JETFUEL, 1000)
  storage2:SetLiquid(STORAGE.Liquid.JETFUEL, 1000)
  storage1:SetLiquid(STORAGE.Liquid.MW50, 1000)
  storage2:SetLiquid(STORAGE.Liquid.MW50, 1000)

  for cat,nitem in pairs(ENUMS.Storage.weapons) do
    for name,item in pairs(nitem) do
      storage1:SetItem(item, 500)
      storage2:SetItem(item, 500)
    end
  end

  MESSAGE:New(string.format("FARP %s in operation!", FName), 15, "CTLD"):ToBlue() --send message that farp is complete
end

function BuildAnOutpost(Coordinate, Heading)
  local Outpost = SPAWNSTATIC:NewFromStatic("Static FARP Tent Template-1") --create spawnable object from miz template
  local Tower = SPAWNSTATIC:NewFromStatic("Static Tower Template") --create spawnable object from miz template

  Outpost:SpawnFromCoordinate(Coordinate, 0, "Outpost") --spawn object at coordinate provided with given name
  Tower:SpawnFromCoordinate(Coordinate:Translate(18, 0), 0, "Watch Tower") --spawn object ant distance in meters and bearing from center coordinate. with given name

end

function EnableJTAC(spawnJTACs)
  local name = spawnJTACs:GetUnit(1):GetName() --get name of lead JTAC unit
  recceGroup:AddGroup(spawnJTACs) --add group to JTAC script
  autolase:SetRecceLaserCode(name, 1688) --set name and JTAC code
  autolase:SetRecceSmokeColor(name, SMOKECOLOR.Red) --set smoke color of targeted unit
end

function CC_CTLD:OnAfterCratesBuild(From,Event,To,Group,Unit,Vehicle)
  local name = Vehicle:GetName() --get group name of built group
  if string.match(name,"FARP Unit", 1, true) then
    local Coord = Vehicle:GetCoordinate()
    Vehicle:Destroy(false)
    BuildAFARP(Coord) --if FARP group prefix matches then destroy unit withou creating event, get the coordinates, and build FARP

  elseif string.match(name,"Outpost Unit", 1, true) then
    local Coord = Vehicle:GetCoordinate()
    Vehicle:Destroy(false)
    BuildAnOutpost(Coord) --if outpost group prefix matches then destroy unit withou creating event, get the coordinates, and build outpost
  end
end

function CC_CTLD:OnAfterTroopsDeployed(From,Event,To,Group,Unit,Troops)
  local name = Troops:GetName() --get group name of deployed group
  if string.match(name, "JTC") then
    EnableJTAC(Troops) --if group prefix matches JTAC template name enable the JTAC script
  end
end

function CC_CTLD:OnAfterTroopsExtracted(From,Event,To,Group,Unit,Troops)
  local name = Troops:GetName() --get group name of deployed group
  if string.match(name, "JTC") then
    recceGroup:RemoveGroupsByName(Troops:GetName()) --if group prefix matches JTAC template name, disable JTAC script
  end
end