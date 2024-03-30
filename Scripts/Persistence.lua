local saveinterval = 600 --seconds

local savePath = "C:\\Users\\admin\\Saved Games\\DCS.Core\\Persistence\\Persistence.lua"

local excludeGroupPrefix = { --NOTE: any group with this in the name is excluded from persistence
  "RoughRider", --begin naval carrier
  "USS Tarawa", --end naval carrier
  "Downed Pilot", --begin CSAR
  "Pilot", --end CSAR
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
  "NASAMSite", --end CTLD
  "Spawnwable" --spawnable missions
}

local fixTheGroups = {}

function BackupIntegratedbasicSerialize(s)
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

-- imported slmod.serializeWithCycles (Speed)
function BackupIntegratedserializeWithCycles(name, value, saved)
  local basicSerialize = function (o)
    if type(o) == "number" then
      return tostring(o)
    elseif type(o) == "boolean" then
      return tostring(o)
    else -- assume it is a string
      return BackupIntegratedbasicSerialize(o)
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
          table.insert(t_str, BackupIntegratedserializeWithCycles(fieldname, v, saved))
        end
      end
    end
    return table.concat(t_str)
  else
    return ""
  end
end

function BackupWritemission(data, file)
  File = io.open(file, "w")
  File:write(data)
  File:close()
end

function BackupFilterAssets(grp)
    local include = true

    for index, value in pairs(excludeGroupPrefix) do
      if string.find(grp:GetName(), value, 1, true) then
        include = false --dont include if prefix is found in name
      end
    end

    return include --return true if included in set
end

local groups = SET_GROUP:New():FilterCategoryGround():FilterCategoryShip():FilterActive(true):FilterFunction(FilterAssets):FilterOnce()

local f = io.open(savePath, "r")

--on load clean groups then reload state
if (f~=nil) then
  --Found save file
  io.close(f) --close file to avoid issues
  groups:ForEachGroup(function (grp)
    grp:Destroy() --clean the map of any groups
  end)

  dofile(savePath) --load data

  for index, template in pairs(tempGroups) do
    template.hidden = true
    _DATABASE:Spawn(template) --iterate through all saved groups and spawn them using MOOSE database
  end
end

function BackupSave()
  fixTheGroups = {}
  _DATABASE:ForEachGroup(function (grp)
      pcall(function ()
          if ((grp:IsShip() or grp:IsGround()) and grp:IsActive()) and BackupFilterAssets(grp) then
              table.insert(fixTheGroups, grp)
          end
      end)
  end)

  tempGroups = {} --temporary array that will house saved data

  for index, grp in pairs(fixTheGroups) do
      if grp:IsAlive() then
      local groupTemplate = grp:GetTemplate() --get group data
      groupTemplate.units = {} --remove all units from the group

      for index, unit in pairs(grp:GetUnits()) do
          if unit:IsAlive() then
          table.insert(groupTemplate.units, unit:GetTemplate()) --iterate through all units in group and add alive units to the group data unit list
          end
      end

      table.insert(tempGroups, groupTemplate) --add group to the save array
      end
  end

  NewMissionStr = BackupIntegratedserializeWithCycles("tempGroups", tempGroups) --save the Table as a serialised type with key SaveUnits
  BackupWritemission(NewMissionStr, savePath)--write the file from the above to SaveUnits.lua
end

TIMER:New(BackupSave):Start(saveinterval, saveinterval) --save interval