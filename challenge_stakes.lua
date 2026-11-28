-- ChallengeStakes: lets every challenge be played on any stake.

ChallengeStakes = ChallengeStakes or {}

local function profile_memory()
  local profile = G.PROFILES and G.SETTINGS and G.PROFILES[G.SETTINGS.profile]
  if profile then
    profile.MEMORY = profile.MEMORY or {}
    return profile.MEMORY
  end
end

-- Stake index currently chosen for challenges (1 = White).
function ChallengeStakes.get_stake()
  local pool = G.P_CENTER_POOLS and G.P_CENTER_POOLS.Stake or {}
  local mem = profile_memory()
  local stake = mem and mem.challenge_stake or 1
  if type(stake) ~= 'number' or stake < 1 or stake > #pool then stake = 1 end
  return stake
end

G.FUNCS.cs_change_challenge_stake = function(args)
  local mem = profile_memory()
  if mem then mem.challenge_stake = args.to_key end
end

-- Option cycle shown above the challenge "Play" button.
function ChallengeStakes.stake_selector()
  local options = {}
  for i, stake in ipairs(G.P_CENTER_POOLS.Stake) do
    options[i] = localize{type = 'name_text', set = 'Stake', key = stake.key}
  end
  return {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
    create_option_cycle({
      label = 'Stake',
      options = options,
      current_option = ChallengeStakes.get_stake(),
      opt_callback = 'cs_change_challenge_stake',
      colour = G.C.RED,
      w = 4.5,
      scale = 0.8,
      no_pips = #options > 15,
    })
  }}
end

-- Stakes are applied before the challenge's rules, and challenge rules like
-- "discards = 6" overwrite starting params outright, which would erase e.g.
-- Blue Stake's -1 discard. Record how the stake changed the starting params
-- so the challenge values can be offset by the same amount.
function ChallengeStakes.capture_stake_delta(game)
  local delta = {}
  local base = get_starting_params()
  for k, v in pairs(game.starting_params or {}) do
    if type(v) == 'number' and type(base[k]) == 'number' and v ~= base[k] then
      delta[k] = v - base[k]
    end
  end
  ChallengeStakes.delta = delta
end

function ChallengeStakes.adjust(id, value)
  local d = ChallengeStakes.delta and ChallengeStakes.delta[id]
  if d and type(value) == 'number' then return math.max(0, value + d) end
  return value
end
