--MUST BE LOADED BEFORE ANY OTHER PERSISTENT SCRIPTS AS IT CLEARS THE MAP. ALL NON-PERSISTENT GROUPS GET WIPED
--ROUTES ARE NOT SAVED, ONLY GROUND AND SHIPS ARE SAVED. FANCY WORK TO NOT INCLUDE BLUE CARRIER GROUP
local saveinterval = 600 --seconds

local savePath = "C:\\Users\\admin\\Saved Games\\DCS.Core\\Persistence\\Persistence.txt"

local excludeGroupPrefix = { --NOTE: any group with this in the name is excluded from persistence
  "RoughRider", --begin naval carrier
  "USS Tarawa", --end naval carrier
  "Downed Pilot", --CSAR
  "IFS", --begin CTLD
  "IFP",
  "MFS",
  "AAS",
  "SOS",
  "JTC",
  "VIP",
  "ENG",
  "M2A2Bradley",
  "ScoutHumvee",
  "TowHumvee",
  "IFVLav25",
  "M109",
  "MLRSM270",
  "HawkSAMSite",
  "Avengers",
  "Vulcan",
  "NASAMSite" --end CTLD
}

-- DO NOT TOUCH

function FilterAssets(grp)
  local include = true

  for index, value in pairs(excludeGroupPrefix) do
    if string.find(grp:GetName(), value, 1, true) then
      include = false --dont include if prefix is found in name
    end
  end

  return include --return true if included in set
end

local groups = SET_GROUP:New():FilterCategoryGround():FilterCategoryShip():FilterActive(true):FilterFunction(FilterAssets):FilterStart()

local f = io.open(savePath, "r")

local tempGroups = {}

--on load clean groups then reload state
if (f~=nil) then
  --Found save file
  io.close(f) --close file to avoid issues

  groups:ForEachGroup(function (grp)
    grp:Destroy() --clean the map of any groups
  end)
  local saveTable, err = salt.load(savePath) --load table to saveTable
  tempGroups = saveTable[1] --get the first element as the saved data

  for index, template in pairs(tempGroups) do
    coalition.addGroup(template.CountryID, template.CategoryID, template) --iterate through all saved groups and spawn them using DCS function
  end
end

--on saveinterval
function Save()
  tempGroups = {} --temporary array that will house saved data
  groups:ForEachGroupAlive(function (grp)
    local groupTemplate = grp:GetTemplate() --get group data
    groupTemplate.units = {} --remove all units from the group

    for index, unit in pairs(grp:GetUnits()) do
      if unit:IsAlive() then
        table.insert(groupTemplate.units, unit:GetTemplate()) --iterate through all units in group and add alive units to the group data unit list
      end
    end

    table.insert(tempGroups, groupTemplate) --add group to the save array
  end)
  salt.save({tempGroups}, savePath) --save data to file NOTE: must save array as an array for some reason...
end

TIMER:New(Save):Start(saveinterval, saveinterval) --save interval