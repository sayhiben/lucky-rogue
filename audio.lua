local Audio = {}

Audio.sounds = {}
Audio.music = {}
Audio.volume = {
    master = 1.0,
    sfx = 1.0,
    music = 0.7
}

function Audio:init()
    self.sounds.spin = self:generateSound("spin", 440, "sine", 0.2)
    self.sounds.coin = self:generateSound("coin", 880, "square", 0.1)
    self.sounds.win = self:generateSound("win", 660, "triangle", 0.3)
    self.sounds.click = self:generateSound("click", 220, "noise", 0.05)
    self.sounds.levelup = self:generateSound("levelup", 523, "sine", 0.5)
    self.sounds.gameover = self:generateSound("gameover", 110, "sawtooth", 0.8)
end

function Audio:generateSound(name, frequency, waveform, duration)
    local sampleRate = 44100
    local samples = math.floor(sampleRate * duration)
    local soundData = love.sound.newSoundData(samples, sampleRate, 16, 1)
    
    for i = 0, samples - 1 do
        local t = i / sampleRate
        local sample = 0
        
        if waveform == "sine" then
            sample = math.sin(2 * math.pi * frequency * t)
        elseif waveform == "square" then
            sample = math.sin(2 * math.pi * frequency * t) > 0 and 1 or -1
        elseif waveform == "triangle" then
            local period = 1 / frequency
            local phase = (t % period) / period
            sample = math.abs(phase * 4 - 2) - 1
        elseif waveform == "sawtooth" then
            local period = 1 / frequency
            sample = ((t % period) / period) * 2 - 1
        elseif waveform == "noise" then
            sample = math.random() * 2 - 1
        end
        
        local fadeIn = math.min(1, i / (samples * 0.1))
        local fadeOut = math.min(1, (samples - i) / (samples * 0.2))
        sample = sample * fadeIn * fadeOut * 0.3
        
        soundData:setSample(i, sample)
    end
    
    return love.audio.newSource(soundData, "static")
end

function Audio:play(soundName)
    if self.sounds[soundName] then
        local sound = self.sounds[soundName]:clone()
        sound:setVolume(self.volume.sfx * self.volume.master)
        sound:play()
    end
end

function Audio:playCoinSound(amount)
    if amount > 0 then
        local pitch = 1.0 + math.min(amount / 100, 1.0)
        local sound = self.sounds.coin:clone()
        sound:setPitch(pitch)
        sound:setVolume(self.volume.sfx * self.volume.master)
        sound:play()
    end
end

function Audio:playSpinSound()
    self:play("spin")
end

function Audio:playWinSound(amount)
    if amount > 50 then
        self:play("levelup")
    elseif amount > 10 then
        self:play("win")
    else
        self:play("coin")
    end
end

function Audio:playClickSound()
    self:play("click")
end

function Audio:playGameOverSound()
    self:play("gameover")
end

function Audio:setMasterVolume(volume)
    self.volume.master = math.max(0, math.min(1, volume))
end

function Audio:setSFXVolume(volume)
    self.volume.sfx = math.max(0, math.min(1, volume))
end

function Audio:setMusicVolume(volume)
    self.volume.music = math.max(0, math.min(1, volume))
end

return Audio