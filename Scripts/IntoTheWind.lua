function ResumeCourse(Asset)
  Asset:TurnIntoWindStop()
  MESSAGE:New("99 " ..Asset:GetName().. "recovery opperations complete, returning to base course", 10):ToAll()
end

function TurnITW(Asset, Time, Offset, Speed)
  timenow = timer.getAbsTime()
  timeend = timenow + Time * 60
  timerecovery_start = UTILS.SecondsToClock(timenow, false)
  timerecovery_end = UTILS.SecondsToClock(timeend, false)

  Asset:AddTurnIntoWind(timerecovery_start, timerecovery_end, Speed, false, Offset)
  MESSAGE:New("99 Rough Rider Turning, at time "..timerecovery_start.." until "..timerecovery_end):ToAll()
end


CarrierMenu = MENU_COALITION:New(coalition.side.BLUE, "Carrier Menus" )

if GROUP:FindByName("RoughRider") then
  RRD = NAVYGROUP:New("RoughRider")

  if GROUP:FindByName("RRD Rescue Helo") then
    rescuehelo=RESCUEHELO:New(UNIT:FindByName("RoughRider"), "RRD Rescue Helo")
    rescuehelo:SetHomeBase(AIRBASE:FindByName("TiconderogaR"))
    rescuehelo:SetTakeoffAir()
    rescuehelo:SetModex(610)
    rescuehelo:Start()
  end

  if GROUP:FindByName("Arco RRD") then
    tanker = RECOVERYTANKER:New(UNIT:FindByName("RoughRider"), "Arco RRD")
    tanker:SetCallsign(CALLSIGN.Tanker.Arco, 1)
    --tanker:SetTakeoffAir()
    tanker:SetAltitude(7000)
    tanker:SetSpeed(310)
    tanker:SetRadio(252)
    tanker:SetModex(701)
    tanker:SetTACAN(19, "ARC")
    tanker:SetUnlimitedFuel(true)
    tanker:SetTakeoffAir()
    tanker:Start()
  end

  RoughRiderMenu = MENU_COALITION:New(coalition.side.BLUE, "USS Rough Rider" , CarrierMenu)
  RoughRiderStop = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Stop Recovery and return to base course", RoughRiderMenu, ResumeCourse, RRD)
  RoughRider30 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Rough Rider turn into the wind for 30 minutes", RoughRiderMenu, TurnITW, RRD, 30, -2, 25)
  RoughRider60 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Rough Rider turn into the wind for 60 minutes", RoughRiderMenu, TurnITW, RRD, 60, -2, 25)
  RoughRider90 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Rough Rider turn into the wind for 90 minutes", RoughRiderMenu, TurnITW, RRD, 90, -2, 25)
  RoughRider120 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Rough Rider turn into the wind for 2 hours", RoughRiderMenu, TurnITW, RRD, 120, -2, 25)
end

if GROUP:FindByName("USS Tarawa") then
  TRW = NAVYGROUP:New("USS Tarawa")

  TarawaMenu = MENU_COALITION:New(coalition.side.BLUE, "USS Tarawa" , CarrierMenu)
  TarawaStop = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Stop Recovery and return to base course", TarawaMenu, ResumeCourse, TRW)
  Tarawa30 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Tarawa turn into the wind for 30 minutes", TarawaMenu, TurnITW, TRW, 30, 0, 10)
  Tarawa60 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Tarawa turn into the wind for 60 minutes", TarawaMenu, TurnITW, TRW, 60, 0, 10)
  Tarawa90 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Tarawa turn into the wind for 90 minutes", TarawaMenu, TurnITW, TRW, 90, 0, 10)
  Tarawa120 = MENU_COALITION_COMMAND:New(coalition.side.BLUE,"Request Tarawa turn into the wind for 2 hours", TarawaMenu, TurnITW, TRW, 120, 0, 10)
end

tacanTimer = TIMER:New(
function()
  function RRDTCN()
    RoughRiderUnit = UNIT:FindByName("RoughRider")

    RoughRiderUnit:CommandSetFrequency(127.5)

    RoughRiderBeacon = RoughRiderUnit:GetBeacon()

    RoughRiderBeacon:ActivateTACAN(71, "X", "RRD", true)

    RoughRiderBeacon:ActivateICLS(11, "RRD")

    RoughRiderUnit:CommandActivateLink4(336, nil, "RRD")
    RoughRiderUnit:CommandActivateACLS(nil, "RRD", 2)
  end

  function TRWTCN()
    TarawaUnit = UNIT:FindByName("USS Tarawa")

    TarawaUnit:CommandSetFrequency(129)

    TarawaBeacon = TarawaUnit:GetBeacon()

    TarawaBeacon:ActivateTACAN(70, "X", "LHA", true)

    TarawaBeacon:ActivateICLS(10, "LHA")
  end

  pcall(RRDTCN)
  pcall(TRWTCN)
end)

tacanTimer:Start(60,3600)