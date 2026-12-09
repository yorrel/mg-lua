local class = require 'utils.class'
local kampf = require 'battle'
local inv   = require 'inventory'

local Guild = class()

local trigger = {}

function Guild:createSubstrTrigger(pattern, f, style, prio)
  local id = client.createSubstrTrigger(pattern, f, style, prio)
  trigger[#trigger+1] = id
  return id
end

function Guild:createRegexTrigger(pattern, f, style, prio)
  local id = client.createRegexTrigger(pattern, f, style, prio)
  trigger[#trigger+1] = id
  return id
end

function Guild:createMultiLineRegexTrigger(pattern, f, style, prio)
  local id = client.createMultiLineRegexTrigger(pattern, f, style, prio)
  trigger[#trigger+1] = id
  return id
end

function Guild.attackFunWithEnemy(skill, hands, delay)
  return function()
    local attack = skill .. ' ' .. kampf.getGegner()
    if hands == nil then
      client.send(attack)
    else
      inv.doWithHands(hands, attack, delay)
    end
  end
end

function Guild.cmdFunWithHands(cmd, n, delay)
  return
    function()
      inv.doWithHands(n, cmd, delay)
    end
end

function Guild:identifiziere(item)
    client.send('identifiziere '..item)
end

function Guild:schaetz(item)
    client.send('schaetz '..item)
end

function Guild:entsorgeLeiche()
    client.send('streue pulver ueber leiche')
end

function Guild:info()
end

function Guild:enable()
end

return Guild
