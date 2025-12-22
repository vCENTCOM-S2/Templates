CSAR_Version = "vCENTCOM V3.0.2"
env.info("Combat Search and Rescue"..CSAR_Version.." updated 03/13/2024")

_SETTINGS:SetPlayerMenuOff()
_SETTINGS:SetA2G_BR()
_SETTINGS:SetA2A_BULLS()
_SETTINGS:SetImperial()


local CC_CSAR = CSAR:New(coalition.side.BLUE,"Downed Pilot","Luftrettung")
CC_CSAR.useprefix = true  --use the Prefixed defined below, Requires Unit have the Prefix defined below 
CC_CSAR.csarPrefix = {"Mustang", "Flipper", "Warrior", "Wolfpack", "Saber"}
CC_CSAR.loadDistance = 75 --configure distance for pilot to get in helicopter in meters.
CC_CSAR.extractDistance = 500 --distance the Downed pilot will run to the rescue helicopter
CC_CSAR.loadtimemax = 135 --seconds
CC_CSAR.coordtype = 2 --MGRS
CC_CSAR.pilotRuntoExtractPoint = true
CC_CSAR.ADFRadioPwr = 10000 --10kw power
CC_CSAR.SkipFrequencies = {} --frequencies that won't be assigned to downed pilots
CC_CSAR.enableForAI = true --allow ai aircraft to spawn csar
CC_CSAR.csarUsePara = true --wait till guy lands then trigger csar at that location

--persistence
----CC_CSAR.enableLoadSave = true --allow auto-saving and loading of files
--CC_CSAR.saveinterval = 600 --save every 10 minutes
--CC_CSAR.filename = "csar.csv" --save filename
--CC_CSAR.filepath = "C:\\Users\\admin\\Saved Games\\DCS.Core\\Persistence" --save path
--end persistence

CC_CSAR:__Start(5)
--CC_CSAR:__Load(10) --load persistence after 10 seconds



function Spawn_CSAR_EXAMPLE_FUNC(CC_CSAR) --Spawn CSAR only in CSAR Zone
	CC_CSAR:_SpawnCsarAtZone( "YOUR CSAR ZONE", coalition.side.BLUE, "Maulwurf", true )
end


function CC_CSAR:_AddMedevacMenuItem()
  self:T(self.lid .. " _AddMedevacMenuItem") -- not sure what this does

  -- setup local variables to be used without manipulating globals
  local coalition = self.coalition
  local allheligroupset = self.allheligroupset
  local _allHeliGroups = allheligroupset:GetSetObjects()

  -- rebuild table of active helicopter units
  local _UnitList = {}
  for _key, _group in pairs (_allHeliGroups) do  
    local _unit = _group:GetUnit(1) -- Asume that there is only one unit in the flight for players
    if _unit then
      if _unit:IsAlive() then
          local unitName = _unit:GetName()
          _UnitList[unitName] = unitName -- add unit name to variable for later
      end
    end
  end
  self.csarUnits = _UnitList

  -- build unit menus  
  for _, _unitName in pairs(self.csarUnits) do
    local _unit = self:_GetSARHeli(_unitName) -- Wrapper.Unit#UNIT
    if _unit then
      local _group = _unit:GetGroup() -- Wrapper.Group#GROUP
     if _group then
        local groupname = _group:GetName()
        if self.addedTo[groupname] == nil then
          self.addedTo[groupname] = true
          local _rootPath = MENU_GROUP:New(_group,"CSAR") --create CSAR main menu for helos
          -- create sub menus for helos
          local _rootMenu1 = MENU_GROUP_COMMAND:New(_group, "List Active CSAR", _rootPath, self._DisplayActiveSAR, self, _unitName)
          local _rootMenu2 = MENU_GROUP_COMMAND:New(_group, "Check Onboard", _rootPath, self._CheckOnboard, self, _unitName)
          local _rootMenu3 = MENU_GROUP_COMMAND:New(_group, "Request Signal Flare", _rootPath, self._SignalFlare, self, _unitName)
          local _rootMenu4 = MENU_GROUP_COMMAND:New(_group, "Request Smoke", _rootPath, self._Reqsmoke, self, _unitName)

          --create spawning menus for training. comment for JOs
		      --local _rootMenu5 = MENU_GROUP:New(_group, "CSAR Spawning", _rootPath) -- main menu
		      --local _spawnMenu1 = MENU_GROUP_COMMAND:New(_group, "YOUR BUTTON NAME ex: Spawn CSAR BM", _rootMenu5, Spawn_CSAR_EXAMPLE_FUNC, CC_CSAR, _unitName) -- spawn location
		      :Refresh()
        end
      end
    end
  end
end