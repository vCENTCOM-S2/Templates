TDR = NAVYGROUP:New("RoughRider") --detect and activate roughrider carrier
TDR:Activate()


rescuehelo=RESCUEHELO:New(UNIT:FindByName("RoughRider"), "RRD Rescue Helo") --create new rescue helicopter attacted to first param with miz template second param
rescuehelo:SetHomeBase(AIRBASE:FindByName("TiconderogaR")) --set home base as boat in fleet
rescuehelo:SetTakeoffAir() --set takeoff type
rescuehelo:SetModex(610) --set modex
rescuehelo:Start() --start


tanker=RECOVERYTANKER:New(UNIT:FindByName("RoughRider"), "Arco RRD") --create new recovery tanker attatched to first param with miz template second param
tanker:SetCallsign(CALLSIGN.Tanker.Arco, 1) --set callsign of tanker
--tanker:SetTakeoffAir() --set takeoff type
tanker:SetAltitude(7000) --set altitude in ft
tanker:SetSpeed(310) --set speed in knots
tanker:SetRadio(252) --set radio freq
tanker:SetModex(701) --set modex
tanker:SetTACAN(19, "ARC") --set tacan and identifier
tanker:SetUnlimitedFuel(true) --unlimited fuel
tanker:Start() --start

function case111()
  TDR:TurnIntoWindStop()
  MESSAGE:New("99 Rough Rider recovery opperations complete, returning to base course" ):ToAll()
end

function case112()
  local timenow=timer.getAbsTime( )
  local timeend=timenow+30*60
  local timerecovery_start = UTILS.SecondsToClock(timenow,false)
  timerecovery_end = UTILS.SecondsToClock(timeend,false)

  TDR:AddTurnIntoWind(timerecovery_start,timerecovery_end,28,false,-9)
  MESSAGE:New("99 Rough Rider Turning, at time "..timerecovery_start.." until "..timerecovery_end):ToAll()
end

function case113()
  local timenow=timer.getAbsTime( )
  local timeend=timenow+60*60
  local timerecovery_start = UTILS.SecondsToClock(timenow,false)
  timerecovery_end = UTILS.SecondsToClock(timeend,false)

  TDR:AddTurnIntoWind(timerecovery_start,timerecovery_end,28,false,-9)
  MESSAGE:New("99 Rough Rider Turning, at time "..timerecovery_start.." until "..timerecovery_end):ToAll()
end

function case114()
  local timenow=timer.getAbsTime( )
  local timeend=timenow+90*60
  local timerecovery_start = UTILS.SecondsToClock(timenow,false)
  timerecovery_end = UTILS.SecondsToClock(timeend,false)

  TDR:AddTurnIntoWind(timerecovery_start,timerecovery_end,28,false,-9)
  MESSAGE:New("99 Rough Rider Turning, at time "..timerecovery_start.." until "..timerecovery_end):ToAll()
end

function case115()
  local timenow=timer.getAbsTime( )
  local timeend=timenow+120*60
  local timerecovery_start = UTILS.SecondsToClock(timenow,false)
  timerecovery_end = UTILS.SecondsToClock(timeend,false)

  TDR:AddTurnIntoWind(timerecovery_start,timerecovery_end,28,false,-9)
  MESSAGE:New("99 Rough Rider Turning, at time "..timerecovery_start.." until "..timerecovery_end):ToAll()
end

tacanTimer = TIMER:New(
function()
  RoughRiderUnit = UNIT:FindByName("RoughRider")

  RoughRiderUnit:CommandSetFrequency(127.5)

  RoughRiderBeacon = RoughRiderUnit:GetBeacon()

  RoughRiderBeacon:ActivateTACAN(71, "X", "RRD", true)

  RoughRiderBeacon:ActivateICLS(11, "RRD")

  RoughRiderUnit:CommandActivateLink4(336, nil, "RRD")
  RoughRiderUnit:CommandActivateACLS(nil, "RRD", 2)
end)

tacanTimer:Start(60,60)


TopMenu1 = MENU_COALITION:New(coalition.side.BLUE, "Carrier Menus" )

Menu11 = MENU_COALITION:New(coalition.side.BLUE, "USS Rough Rider" , TopMenu1)

Menu111 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Stop Recovery and return to base course", Menu11, case111)
Menu112 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Rough Rider turn into the wind for 30 minutes", Menu11, case112)
Menu113 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Rough Rider turn into the wind for 60 minutes", Menu11, case113)
Menu114 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Rough Rider turn into the wind for 90 minutes", Menu11, case114)
Menu115 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Rough Rider turn into the wind for 2 hours", Menu11, case115)