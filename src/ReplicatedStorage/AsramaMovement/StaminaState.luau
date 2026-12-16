local Config = require(script.Parent.Config)
local State = {}

function State.new()
 return {Stamina=Config.MaxStamina, SinceDrain=0, Exhausted=false, NeedsRelease=false, Sprinting=false}
end

function State.step(state, dt, requested, moving)
 if not requested then state.NeedsRelease=false end
 if state.Exhausted and state.Stamina >= Config.RestartStamina then state.Exhausted=false end
 local sprinting=requested and not state.Exhausted and not state.NeedsRelease
 if sprinting and moving then
  state.Stamina=math.max(0,state.Stamina-Config.DrainPerSecond*dt)
  state.SinceDrain=0
  if state.Stamina <= 0.0001 then
   state.Stamina=0
   state.Exhausted=true
   state.NeedsRelease=true
   sprinting=false
  end
 else
  state.SinceDrain+=dt
  local recoveryTime=math.clamp(state.SinceDrain-Config.RecoveryDelay,0,dt)
  state.Stamina=math.min(Config.MaxStamina,state.Stamina+Config.RecoveryPerSecond*recoveryTime)
 end
 if state.Exhausted and state.Stamina >= Config.RestartStamina then state.Exhausted=false end
 state.Sprinting=sprinting
end

return State
