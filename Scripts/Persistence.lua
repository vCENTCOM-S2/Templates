--MUST BE LOADED BEFORE ANY OTHER PERSISTENT SCRIPTS AS IT CLEARS THE MAP. ALL NON-PERSISTENT GROUPS GET WIPED
--ROUTES ARE NOT SAVED, ONLY GROUND AND SHIPS ARE SAVED. FANCY WORK TO NOT INCLUDE BLUE CARRIER GROUP
local saveinterval = 600 --seconds

local savePath = "C:\\Users\\admin\\Saved Games\\DCS.Core\\Persistence\\Persistence.lua" --path and name for file to save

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

-- DO NOT TOUCH VVVVVVV

function FilterAssets(grp)
  local include = true --setup default return. allowed until proven disallowed

  for index, value in pairs(excludeGroupPrefix) do --iterate through excluded names
    if string.find(grp:GetName(), value, 1, true) then --determine if group neame to be filtered matches excluded name
      include = false --dont include if prefix is found in name
    end
  end

  return include --return true if included in set
end

--made by grimes
function IntegratedbasicSerialize(s)
  if s == nil then
    return "\"\""
  else
    if ((type(s) == 'number') or (type(s) == 'boolean') or (type(s) == 'function') or (type(s) == 'table') or (type(s) == 'userdata') ) then
      return tostring(s)
    elseif type(s) == 'string' then
      return string.format('%q', s)
    end
  end
end

--imported slmod.serializeWithCycles (Speed) made by grimes
function IntegratedserializeWithCycles(name, value, saved)
  local basicSerialize = function (o)
    if type(o) == "number" then
      return tostring(o)
    elseif type(o) == "boolean" then
      return tostring(o)
    else -- assume it is a string
      return IntegratedbasicSerialize(o)
    end
  end

  local t_str = {}
  saved = saved or {}       -- initial value
  if ((type(value) == 'string') or (type(value) == 'number') or (type(value) == 'table') or (type(value) == 'boolean')) then
    table.insert(t_str, name .. " = ")
    if type(value) == "number" or type(value) == "string" or type(value) == "boolean" then
      table.insert(t_str, basicSerialize(value) ..  "\n")
    else

      if saved[value] then    -- value already saved?
        table.insert(t_str, saved[value] .. "\n")
      else
        saved[value] = name   -- save name for next time
        table.insert(t_str, "{}\n")
        for k,v in pairs(value) do      -- save its fields
          local fieldname = string.format("%s[%s]", name, basicSerialize(k))
          table.insert(t_str, IntegratedserializeWithCycles(fieldname, v, saved))
        end
      end
    end
    return table.concat(t_str)
  else
    return ""
  end
end

--made by grimes
function Writemission(data, file)
  File = io.open(file, "w")
  File:write(data)
  File:close()
end

local groups = SET_GROUP:New():FilterCategoryGround():FilterCategoryShip():FilterActive(true):FilterFunction(FilterAssets):FilterOnce() --filter groups on map once

local f = io.open(savePath, "r") --open persistence file to check if exists

--on load clean groups then reload state
if (f~=nil) then
  --Found save file
  io.close(f) --close file to avoid issues

  groups:ForEachGroup(function (grp)
    grp:Destroy() --clean the map of any groups persistence could save
  end)

  dofile(savePath) --data is saved as lua file with lua code. run file to populate variable called "temp groups"

  for index, template in pairs(tempGroups) do
    template.hidden = true --make units hidden on F10 incase they werent already
    _DATABASE:Spawn(template) --iterate through all saved groups and spawn them through MOOSE database. this spawns them and registers them as valid in MOOSE internal database
  end
end

--on saveinterval
function Save()
  groups:FilterOnce() --filter groups to ensure latest dataset
  tempGroups = {} --temporary array that will house saved data

  groups:ForEachGroup(function (grp) --iterate through all groups filtered
    if grp:IsAlive() then --save only alive groups
      local groupTemplate = grp:GetTemplate() --get group data
      groupTemplate.units = {} --remove all units from the group

      for index, unit in pairs(grp:GetUnits()) do --iterate through all units in a group
        if unit:IsAlive() then --save only alive units
          table.insert(groupTemplate.units, unit:GetTemplate()) --add the unit template to the group template
        end
      end

      table.insert(tempGroups, groupTemplate) --add group to the save array
    end
  end)

  NewMissionStr = IntegratedserializeWithCycles("tempGroups", tempGroups) --save the Table as a serialised type with key
  Writemission(NewMissionStr, savePath) --write the file from the above to savePath and name
end

TIMER:New(Save):Start(saveinterval, saveinterval) --setup timer to save every saveinterval seconds