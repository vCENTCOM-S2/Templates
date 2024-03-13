CSAR_Version = "vCENTCOM V3.0.2"
env.info("Combat Search and Rescue"..CSAR_Version.." updated 06/8/2023")

_SETTINGS:SetPlayerMenuOff()
_SETTINGS:SetA2G_BR()
_SETTINGS:SetA2A_BULLS()
_SETTINGS:SetImperial()


local CC_CSAR = CSAR:New(coalition.side.BLUE,"Downed Pilot","Luftrettung")
CC_CSAR.useprefix = true  -- Use the Prefixed defined below, Requires Unit have the Prefix defined below 
CC_CSAR.csarPrefix = { "Redhawk", "Warrior", "Wolfpack"}
CC_CSAR.loadDistance = 75 -- configure distance for pilot to get in helicopter in meters.
CC_CSAR.extractDistance = 500 -- Distance the Downed pilot will run to the rescue helicopter
CC_CSAR.loadtimemax = 135 -- Seconds
CC_CSAR.coordtype = 2 -- MGRS
CC_CSAR.pilotRuntoExtractPoint = true
CC_CSAR.ADFRadioPwr = 10000
CC_CSAR.SkipFrequencies = {
  745,381,384,300.50,312.5,1175,342,735,300.50,353.00,
  440,795,525,520,690,625,291.5,300.50,
  435,309.50,920,1065,274,312.50,
  580,602,297.50,750,485,950,214,
  1025,730,995,455,307,670,329,395,770,
  380,705,300.5,507,740,1030,515,330,309.5,348,462,905,352,1210,942,435,
  324,320,420,311,389,396,862,680,297.5,920,662,866,907,309.5,822,515,470,342,1182,309.5,720,528,
  337,312.5,830,740,309.5,641,312,722,682,1050,
  1116,935,1000,430,577,540,550,560,570,
  } -- Frequencies that won't be assigned to downed pilots


CC_CSAR:__Start(5)



function Spawn_CSAR_BM(CC_CSAR) --Spawn CSAR only in CSAR Zone 1
	CC_CSAR:_SpawnCsarAtZone( "BM_CSAR", coalition.side.BLUE,"Maulwurf", true )
end
function Spawn_CSAR_CM(CC_CSAR) --Spawn CSAR only in CSAR Zone 2
	CC_CSAR:_SpawnCsarAtZone( "CM_CSAR", coalition.side.BLUE,"Schnake", true )
end
function Spawn_CSAR_DM(CC_CSAR) --Spawn CSAR only in CSAR Zone 3
	CC_CSAR:_SpawnCsarAtZone( "DM_CSAR", coalition.side.BLUE,"Chickendog", true )
end
function Spawn_CSAR_EM(CC_CSAR) --Spawn CSAR only in CSAR Zone 3
	CC_CSAR:_SpawnCsarAtZone( "EM_CSAR", coalition.side.BLUE,"Luftrettung", true )
end
function Spawn_CSAR_DN(CC_CSAR) --Spawn CSAR only in CSAR Zone 3
	CC_CSAR:_SpawnCsarAtZone( "DN_CSAR", coalition.side.BLUE,"Ace", true )
end
function Spawn_CSAR_DP(CC_CSAR) --Spawn CSAR only in CSAR Zone 3
	CC_CSAR:_SpawnCsarAtZone( "DP_CSAR", coalition.side.BLUE,"Bimmer", true )
end
function Spawn_CSAR_CP(CC_CSAR) --Spawn CSAR only in CSAR Zone 3
	CC_CSAR:_SpawnCsarAtZone( "CP_CSAR", coalition.side.BLUE,"Stugar", true )
end
function Spawn_CSAR_XF(CC_CSAR) --Spawn CSAR only in CSAR Zone 3
	CC_CSAR:_SpawnCsarAtZone( "XF_CSAR", coalition.side.BLUE,"Maulwurf", true )
end
function Spawn_CSAR_AA(CC_CSAR) --Spawn CSAR only in CSAR Zone 3
	CC_CSAR:_SpawnCsarAtZone( "Amphibious Assault_CSAR", coalition.side.BLUE,"Schnake", true )
end


function CC_CSAR:_AddMedevacMenuItem()
  self:T(self.lid .. " _AddMedevacMenuItem")
  
  local coalition = self.coalition
  local allheligroupset = self.allheligroupset
  local _allHeliGroups = allheligroupset:GetSetObjects()

  -- rebuild units table
  local _UnitList = {}
  for _key, _group in pairs (_allHeliGroups) do  
    local _unit = _group:GetUnit(1) -- Asume that there is only one unit in the flight for players
    if _unit then 
      if _unit:IsAlive() then         
          local unitName = _unit:GetName()
          _UnitList[unitName] = unitName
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
          local _rootPath = MENU_GROUP:New(_group,"CSAR")
          local _rootMenu1 = MENU_GROUP_COMMAND:New(_group,"List Active CSAR",_rootPath, self._DisplayActiveSAR,self,_unitName)
          local _rootMenu2 = MENU_GROUP_COMMAND:New(_group,"Check Onboard",_rootPath, self._CheckOnboard,self,_unitName)
          local _rootMenu3 = MENU_GROUP_COMMAND:New(_group,"Request Signal Flare",_rootPath, self._SignalFlare,self,_unitName)
          local _rootMenu4 = MENU_GROUP_COMMAND:New(_group,"Request Smoke",_rootPath, self._Reqsmoke,self,_unitName)

		      local _rootMenu5 = MENU_GROUP:New(_group,"CSAR Spawning",_rootPath) -- comment out for JOs
		      local _spawnMenu1 = MENU_GROUP_COMMAND:New(_group,"Spawn BM CSAR",_rootMenu5, Spawn_CSAR_BM,CC_CSAR,_unitName) -- comment out for JOs
		      local _spawnMenu2 = MENU_GROUP_COMMAND:New(_group,"Spawn CM CSAR",_rootMenu5, Spawn_CSAR_CM,CC_CSAR,_unitName) -- comment out for JOs
          local _spawnMenu3 = MENU_GROUP_COMMAND:New(_group,"Spawn CP CSAR",_rootMenu5, Spawn_CSAR_CP,CC_CSAR,_unitName) -- comment out for JOs
		      local _spawnMenu4 = MENU_GROUP_COMMAND:New(_group,"Spawn DM CSAR",_rootMenu5, Spawn_CSAR_DM,CC_CSAR,_unitName) -- comment out for JOs
          local _spawnMenu5 = MENU_GROUP_COMMAND:New(_group,"Spawn DN CSAR",_rootMenu5, Spawn_CSAR_DN,CC_CSAR,_unitName) -- comment out for JOs
          local _spawnMenu6 = MENU_GROUP_COMMAND:New(_group,"Spawn DP CSAR",_rootMenu5, Spawn_CSAR_DP,CC_CSAR,_unitName) -- comment out for JOs
          local _spawnMenu7 = MENU_GROUP_COMMAND:New(_group,"Spawn EM CSAR",_rootMenu5, Spawn_CSAR_EM,CC_CSAR,_unitName) -- comment out for JOs
          local _spawnMenu8 = MENU_GROUP_COMMAND:New(_group,"Spawn XF CSAR",_rootMenu5, Spawn_CSAR_XF,CC_CSAR,_unitName) -- comment out for JOs
          local _spawnMenu9 = MENU_GROUP_COMMAND:New(_group,"Spawn Amphibious CSAR",_rootMenu5, Spawn_CSAR_AA,CC_CSAR,_unitName) -- comment out for JOs
		      :Refresh()
        end

      end
	end
 end
end