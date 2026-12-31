/*
 *******************************************************************
 *** This software is copyright 2008 by Marcel van Tongeren      ***
 *** You have permission to use, modify, copy, and distribute    ***
 *** this software so long as this copyright notice is retained. ***
 *** This software may not be used in commercial applications    ***
 *** without express written permission from the author.         ***
 *******************************************************************
*/

#include "wx/wxprec.h"

#ifdef __BORLANDC__
#pragma hdrstop
#endif

#ifndef WX_PRECOMP
    #include "wx/wx.h"
#endif

#if !wxUSE_COMBOCTRL
    #error "Please set wxUSE_COMBOCTRL to 1 and rebuild the library."
#endif

#include "main.h"
#include "wx/stopwatch.h"
#include "sound.h"

#if defined(__linux__)
#define CLOCK_FACTOR 2
#define SAMPLE_RATE 44100
#else
#define CLOCK_FACTOR 1
#define SAMPLE_RATE 44100
#endif

// INP-triggered speaker level: amplitudeFactor index, same default as the tone channels (8).
#define INPUT_SPEAKER_LEVEL 8

// 15 - 0.455 => 15.00
// 14 - 0.440 => 14.51
// 13 - 0.420 => 13.85
// 12 - 0.405 => 13.35
// 11 - 0.385 => 12.69
// 10 - 0.370 => 12.20
//  9 - 0.300 =>  9.89
//  8 - 0.190 =>  6.26
//  7 - 0.165 =>  5.44
//  6 - 0.100 =>  3.30
//  5 - 0.074 =>  2.44
//  4 - 0.048 =>  1.58
//  3 - 0.035 =>  1.15
//  2 - 0.024 =>  0.79
//  1 - 0.017 =>  0.56
//  0         =>  0

int ayAmplitudeFactor[] = {-1500, -1451, -1385, -1335, -1269, -1220, -989, -626, -544, -330, -244, -158, -115, -79, -56, 0, 56, 79, 115, 158, 244, 330, 544, 626, 989, 1220, 1269, 1335, 1385, 1451, 1500};

int comxAmplitudeFactor[] = {-1500, -1400, -1300, -1200, -1100, -1000, -900, -800, -700, -600, -500, -400, -300, -200, -100, 0, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500};

// Headroom for the tone levels. Every tone channel bound to the same output buffer sums into it, so the tone levels
// in toneAmplitudeFactor[] are scaled per card so that the channels that can be at maximum amplitude, all in phase,
// at the same time stay inside 16 bit. Noise follows the same per-buffer table on the AY-3-8912 (TEST PSG with
// noise clipping, 2026-12-15); every other sound type keeps noise on amplitudeFactor[] unchanged. Input and psave
// levels use amplitudeFactor[] unchanged everywhere.
//
// AY-3-8912: tone levels follow the same rule as VP550/VP551, VP_HEADROOM / voicesPerBuffer, where voicesPerBuffer is
// the largest number of AY tone channels the configured channel map sends to one output buffer (SBC1802 dual chip,
// L = 4 voices -> 0.125; single chip a+c / b+c -> 2 voices -> 0.25). The earlier fixed divisor of 3 let two in-phase
// full-amplitude voices on one buffer clip (TEST PSG, 2026-12-15). Noise levels are not divided (open, see todo 12.17).
//
// VP550/VP551: Mono duplicates every voice to both buffers (channels 2n and 2n+1 are the same voice), so all voices
// of the card sum into one buffer. Stereo binds every second voice to the other buffer. Tone levels are scaled by
// VP_HEADROOM / voicesPerBuffer, so a buffer at maximum amplitude is VP_HEADROOM of one voice at full scale. At
// VP_HEADROOM 0.5 the worst case (one voice at maximum level, delta 1500 after scaling) peaks at about 31,500.
//
// The Blip synths never change volume. Blip rounds a synth volume to an integer multiplier (delta_factor), so a
// volume taken from the slider would step in whole multipliers and the headroom would move with the slider. Every
// synth uses a fixed multiplier instead, and the slider is applied afterwards as the output gain (Sync_Audio::set_gain
// in initSound() and setVolume()).
#define VP_HEADROOM 0.5f
#define BLIP_SYNTH_FACTOR 11     // tone, noise and input synths: same level at slider 100 as the old gain_/100 volume
#define BLIP_PSAVE_FACTOR 1092   // psave synths: the old volume gain_ gave 1092 * slider / 100 in multiplier units

// Blip_Synth<...,30>::volume(v) sets volume_unit = v / 30, and delta_factor = round(volume_unit * 2^30 / 32768).
// So v = factor * 30 / 32768 gives exactly the integer multiplier factor.
static double blipVolume(int factor)
{
    return factor * 30.0 / 32768.0;
}


Sound::Sound()
{
    soundBufferPointerLeft = new Blip_Buffer();
    soundBufferPointerRight = new Blip_Buffer();
    tapeBufferPointer = new Blip_Buffer();
    audioPointer = new Sync_Audio();

    for (int i=0; i<MAX_NUMBER_OF_TONE_CHANNELS; i++)
    {
        toneSynthPointer[i] = new Blip_Synth<blip_high_quality,30>;
        frequencySuper_[i] = 0;
        toneAmplitude_[i] = 0;
        selectedToneAmplitude_[i] = 0;
        octaveSuper_[i] = 4;
        tonePeriod_[i] = 32;
        decayBeep_[i] = false;
    }
    for (int i=0; i<MAX_NUMBER_OF_NOISE_CHANNELS; i++)
    {
        noiseSynthPointer[i] = new Blip_Synth<blip_high_quality,30>;
        noiseAmplitude_[i] = 0;
        noisePeriod_[i] = 0;
    }
    for (int i=0; i<2; i++)
        psaveSynthPointer[i] = new Blip_Synth<blip_high_quality,30>;
    tapeSynthPointer = new Blip_Synth<blip_high_quality,30>;
    for (int i=0; i<2; i++)
        inputSynthPointer[i] = new Blip_Synth<blip_high_quality,30>;
    inputPulseCount_ = 0;
    inputLevel_ = false;

    activeSoundType_ = SOUND_EXT_BEEPER;
    amplitudeTablesBuilt_ = false;
    audioLatchCoin_ = 0;        // until the first OUT 5 latch write; a tone-on before that is 25 kHz, not audible
    audioIn_ = false;
    audioOut_ = false;
    idlePaceSamples_ = 0;
    idlePaceStarted_ = false;
    stereo_ = 1;                // mono by default (as soundConfiguration.stereo); initSound() sets the real value
    toneChannels_ = 0;          // no channels until initSound(); loops over channels are no-ops before that
    noiseChannels_ = 0;
}

Sound::~Sound()
{
    if (hwSaveOn_ || hwSavePaused_)
    {
        if (tapeHwReadyToReceive_ == 1)
            writeSaveTapeHw(tapeHwOutputValue_, 1);

        ploadWavePointer->closeFile();
        delete ploadWavePointer;
        if (currentMachine()->isPrimary())
            p_Main->guiHwTapeStateChange(HW_TAPE_STATE_OFF);
    }
    if (ploadOn_ || ploadPaused_)
    {
        delete ploadWavePointer;
        if (currentMachine()->isPrimary())
            p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
    }
    if (psaveOn_)
    {
        psaveWavePointer->closeFile();
        delete psaveWavePointer;
        if (currentMachine()->isPrimary())
            p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
    }
    if (wavOn_)
        delete wavSoundPointer;

    delete soundBufferPointerLeft;
    delete soundBufferPointerRight;
    delete tapeBufferPointer;
    delete audioPointer;
    for (int i=0; i<MAX_NUMBER_OF_TONE_CHANNELS; i++)
        delete toneSynthPointer[i];
    for (int i=0; i<MAX_NUMBER_OF_NOISE_CHANNELS; i++)
        delete noiseSynthPointer[i];
    for (int i=0; i<2; i++)
        delete psaveSynthPointer[i];
    delete tapeSynthPointer;
    for (int i=0; i<2; i++)
        delete inputSynthPointer[i];
    
#if defined (__WXMSW__) || defined(__linux__)
    if (audioIn_)
        SDL_CloseAudioIn();
#endif
}

void Sound::buildAmplitudeTables()
{
    // Tone/noise amplitude tables for the *active* sound type. Rebuilt by initSound() and by setSoundType()
    // (the PS/2 GPIO path switches a machine that has no <sound> section from SOUND_OFF to SOUND_EXT_BEEPER or
    // SOUND_Q_SW at run time, after initSound() has built the tables, so the headroom would otherwise be lost).
    const int configuredToneChannels = (stereo_ == 2) ? toneChannels_ : toneChannels_ / 2;
    if (computerConfiguration_.ay_3_8912Configuration.defined)
    {
        for (int i=0; i<31; i++)
            amplitudeFactor[i] = ayAmplitudeFactor[i];
    }
    else
    {
        for (int i=0; i<31; i++)
            amplitudeFactor[i] = comxAmplitudeFactor[i];
    }
    // Tone levels: the card headroom (see above). Synths are bound alternately to the two output buffers in both mono
    // and stereo (even index -> left, odd index -> right). Cards that duplicate each voice onto two synths (VP550/VP551)
    // therefore carry the same voices in both buffers; VIS1870 and CDP1863/1864 drive one channel per buffer. The common
    // rule is that a buffer at maximum amplitude is VP_HEADROOM of one voice at full scale. The VIS1870, CDP1863/1864,
    // Studio and Mephisto machines are mono only.
    float toneScale = 1.0f;
    if (activeSoundType_ == SOUND_AY_3_8912)
    {
        // Voices per output buffer from the configured AY channel map. Synth index parity selects the buffer in
        // both mono and stereo (even = left, odd = right). Chip 2 (synths +6) counts only when its register port is
        // defined. Same rule as VP550/VP551: a buffer at maximum amplitude is VP_HEADROOM of one voice at full scale.
        const AY_3_8912Configuration& ay = computerConfiguration_.ay_3_8912Configuration;
        const int ayToneMax = 6;   // TONE_MAX in ay-3-8912.h: synth offset of chip 2
        int chips = (ay.registerAddressAy2.portNumber[0] != -1) ? 2 : 1;
        int channels[6] = {ay.channel_a_1, ay.channel_a_2, ay.channel_b_1, ay.channel_b_2, ay.channel_c_1, ay.channel_c_2};
        int voicesPerBufferAy[2] = {0, 0};
        for (int chip=0; chip<chips; chip++)
        {
            for (int k=0; k<6; k++)
            {
                if (channels[k] >= 0)
                    voicesPerBufferAy[(channels[k] + chip*ayToneMax) & 1]++;
            }
        }
        int voicesPerBuffer = (voicesPerBufferAy[0] > voicesPerBufferAy[1]) ? voicesPerBufferAy[0] : voicesPerBufferAy[1];
        if (voicesPerBuffer < 1)
            voicesPerBuffer = 1;
        toneScale = VP_HEADROOM / (float) voicesPerBuffer;
    }
    else if (activeSoundType_ == SOUND_1863_1864 ||
             activeSoundType_ == SOUND_EXT_BEEPER)
    {
        // CDP1863/1864 (type 1): channels 0 and 1 drive one voice each, bound left and right respectively, so one
        // voice per buffer. A single voice at full amplitude (delta 1600) peaks at about 32,300 and clipped on the
        // 2026-12-15 conic run (6 samples). Mono only. The coin path (SOUND_1863_NOQ) keeps the unscaled table:
        // it was measured clean.
        // SOUND_EXT_BEEPER (type 0): the PS/2 GPIO beeper (startTone via setToneFrequency, src/ps2gpio.cpp) uses the
        // same unscaled table; one voice at +-800 peaked at 31,600 / -32,409 on the 2026-12-15 i8275 run.
        toneScale = VP_HEADROOM;
    }
    else if (activeSoundType_ == SOUND_SUPER_VP550 ||
             activeSoundType_ == SOUND_SUPER_VP551)
    {
        int voicesPerBuffer = (stereo_ == 2) ? (configuredToneChannels + 1) / 2 : configuredToneChannels;
        if (voicesPerBuffer < 1)
            voicesPerBuffer = 1;
        toneScale = VP_HEADROOM / (float) voicesPerBuffer;
    }
    else if (computerConfiguration_.vis1870Configuration.defined)
    {
        // VIS1870 (COMX-35, Cidelsa): mono only. Both tone channels always carry the same level and period, and
        // channel 0 and channel 1 bind to the left and right buffer, so one voice per buffer. Same rule as AY and VP:
        // a buffer at maximum amplitude is VP_HEADROOM of one voice at full scale.
        toneScale = VP_HEADROOM;
    }
    for (int i=0; i<31; i++)
    {
        float scaled = amplitudeFactor[i] * toneScale;
        toneAmplitudeFactor[i] = (int) (scaled >= 0 ? scaled + 0.5f : scaled - 0.5f);
    }
    // Noise: AY uses the same per-buffer headroom as the tone voices (SBC1802 TEST PSG, 2026-12-15: one amplitude-7
    // voice peaked at 21,849; amplitude 15 would exceed full scale on its own). The VIS1870 needs it too (COMX-35
    // run 2026-12-15 22:14: both noise channels at amplitude 15 still reached full scale with the tone headroom
    // only). Every other sound type keeps the unscaled table as before.
    if (activeSoundType_ == SOUND_AY_3_8912 ||
        computerConfiguration_.vis1870Configuration.defined)
    {
        for (int i=0; i<31; i++)
            noiseAmplitudeFactor[i] = toneAmplitudeFactor[i];
    }
    else
    {
        for (int i=0; i<31; i++)
            noiseAmplitudeFactor[i] = amplitudeFactor[i];
    }
    amplitudeTablesBuilt_ = true;
}

void Sound::setSoundType(int status)
{
    if (status == activeSoundType_)
        return;
    activeSoundType_ = status;
    if (amplitudeTablesBuilt_)
        buildAmplitudeTables();
}

void Sound::initSound(double percentageClock, int bass, int treble, int toneChannels, int noiseChannels, int stereo, const ComputerConfiguration& computerConfig, bool enableOutput)
{
    soundClock_ = computerConfig.clockSpeed_;
    percentageClock_ = percentageClock;
    idlePaceSamples_ = 0;
    idlePaceStarted_ = false;
    computerConfiguration_ = computerConfig;
    // Configured type: startComputer() -> configureSoundExtensions() sets this later, after initSound,
    // so set it here too, otherwise the tables at init would use the constructor default.
    activeSoundType_ = computerConfig.soundConfiguration.type;
    if ((percentageClock_*soundClock_) < 0.000045)  percentageClock_ = (double) 0.000045/soundClock_;
    gain_ = (float) computerConfig.soundConfiguration.volume / 100;
    stereo_ = stereo;
    toneChannels_ = (stereo_ == 2) ? toneChannels : toneChannels * 2;
    noiseChannels_ = (stereo_ == 2) ? noiseChannels : noiseChannels * 2;
    realCassetteLoad_ = computerConfig.realCassetteLoad_;
    audioIn_ = enableOutput;
    audioOut_ = enableOutput;
    tapeNumber_ = "";

    setPsaveSettings();

    for (int i=0; i<MAX_NUMBER_OF_TONE_CHANNELS; i++)
    {
        envelopeActive_[i] = false;
        toneOn_[i] = false;
        decayTime_[i] = 0;
    }
    for (int i=0; i<MAX_NUMBER_OF_NOISE_CHANNELS; i++)
        noiseOn_[i] = false;
    
    buildAmplitudeTables();

    envelopePeriod_ = 0;
    envelopeAmplitude_ = 0xf;
    envelopeContinues_ = true;
    envelopeAttack_ = 1;
    envelopeAlternate_ = true;
    envelopeHold_ = true;

    psaveOn_ = false;
    ploadOn_ = false;
    hwSaveOn_ = false;
    startNewRecording_ = true;
    somethingSaved_ = false;
    hwSavePaused_ = false;
    ploadPaused_ = false;
    forwardOn_ = false;
    rewindOn_ = false;
    wavOn_ = false;
    stopTheTape_ = false;
    tapeHwReadyToReceive_ = 0;
    numberOfSamples_ = 0;
    soundTime_ = 0;
    beepOffPending_ = false;

    psaveAmplitude_ = 0;

    tapeBufferPointer->clock_rate((soundClock_ * 1000000));
    tapeSynthPointer->volume(1);
    tapeSynthPointer->output(tapeBufferPointer);

    inputPulseCount_ = 0;
    inputLevel_ = false;
    for (int i=0; i<2; i++)
    {
        // INP speaker (Mephisto): no treble boost. The firmware reads INP 1 in a tight loop, far above
        // the sample rate, so a treble boost turns the pulse train into a full-scale clipped buzz.
        // setEqualization() leaves this at 0.
        inputSynthPointer[i]->treble_eq(0);
        // Fixed Blip volume, same as the tone channels; the slider is applied as the output gain.
        inputSynthPointer[i]->volume(blipVolume(BLIP_SYNTH_FACTOR));
        inputSynthPointer[i]->output(i == 0 ? soundBufferPointerLeft : soundBufferPointerRight);
    }

    if (enableOutput)
    {
#if defined (__WXMAC__)
        audioIn_ = false;
#else
        int result = SDL_Init(SDL_INIT_AUDIO);
        if (result < 0)
            p_Main->message("SDL audio initialization failed");
        atexit(SDL_Quit);

        result = SDL_InitAudioIn();
        if(result < 0)
        {
            p_Main->message("SDL audio input initialization failed");
            audioIn_ = false;
        }
#endif
    }
    else
        audioIn_ = false;

    p_Computer->setSoundClockRate(computerConfig.clockSpeed_);
    if (soundBufferPointerLeft->set_sample_rate(SAMPLE_RATE))
        p_Main->message("Sound error: out of memory");
    if (soundBufferPointerRight->set_sample_rate(SAMPLE_RATE))
        p_Main->message("Sound error: out of memory");

    soundBufferPointerLeft->bass_freq(bass);
    soundBufferPointerRight->bass_freq(bass);

    // Fixed Blip volume for all tone, noise and input synths; the slider is applied as the output gain below.
    double toneGain = blipVolume(BLIP_SYNTH_FACTOR);

    if (stereo_ == 2)
    {
        toneSynthPointer[0]->treble_eq(treble);
        toneSynthPointer[0]->volume(toneGain);
        toneSynthPointer[0]->output(soundBufferPointerLeft);
        toneSynthPointer[1]->treble_eq(treble);
        toneSynthPointer[1]->volume(toneGain);
        toneSynthPointer[1]->output(soundBufferPointerRight);
        toneSynthPointer[2]->treble_eq(treble);
        toneSynthPointer[2]->volume(toneGain);
        toneSynthPointer[2]->output(soundBufferPointerLeft);
        toneSynthPointer[3]->treble_eq(treble);
        toneSynthPointer[3]->volume(toneGain);
        toneSynthPointer[3]->output(soundBufferPointerRight);
        noiseSynthPointer[0]->treble_eq(treble);
        noiseSynthPointer[0]->volume(toneGain);
        noiseSynthPointer[0]->output(soundBufferPointerLeft);
        noiseSynthPointer[1]->treble_eq(treble);
        noiseSynthPointer[1]->volume(toneGain);
        noiseSynthPointer[1]->output(soundBufferPointerRight);
    }
    else
    {
        for (int i=0; i<toneChannels_; i+=2)
        {
            toneSynthPointer[i]->treble_eq(treble);
            toneSynthPointer[i]->volume(toneGain);
            toneSynthPointer[i]->output(soundBufferPointerLeft);
            toneSynthPointer[i+1]->treble_eq(treble);
            toneSynthPointer[i+1]->volume(toneGain);
            toneSynthPointer[i+1]->output(soundBufferPointerRight);
        }
        for (int i=0; i<noiseChannels_; i+=2)
        {
            noiseSynthPointer[i]->treble_eq(treble);
            noiseSynthPointer[i]->volume(toneGain);
            noiseSynthPointer[i]->output(soundBufferPointerLeft);
            noiseSynthPointer[i+1]->treble_eq(treble);
            noiseSynthPointer[i+1]->volume(toneGain);
            noiseSynthPointer[i+1]->output(soundBufferPointerRight);
        }
    }

    for (int i=0; i<2; i++)
    {
        psaveSynthPointer[i]->treble_eq(treble);
        psaveSynthPointer[i]->volume(blipVolume(BLIP_PSAVE_FACTOR));
    }
    psaveSynthPointer[0]->output(soundBufferPointerLeft);
    psaveSynthPointer[1]->output(soundBufferPointerRight);

    // Only after every tone synth is bound to a buffer: setToneAmplitude -> startTone -> update().
    setToneAmplitude(0, 8, false);
    setToneAmplitude(1, 8, false);


    // Output gain = slider, applied after the Blip synths (fixed volumes, see the headroom comment above).
    audioPointer->set_gain(gain_);
    if (enableOutput)
    {
        if (audioPointer->play_start(SAMPLE_RATE, 100) != 0)
        {
            if (p_Main->showSoundError())
            {
                int answer = wxMessageBox("SDL audio output could not be started\nCorrect audio configuration to run Emma 02 with correct speed\n\nShow this error next time?",
                    "Emma 02", wxICON_ERROR | wxYES_NO);

                if (answer == wxNO)
                {
                    p_Main->hideSoundError();
                }
            }
            else
                p_Main->message("SDL audio output could not be started");

            audioOut_ = false;
        }
#if defined (__WXMSW__) || defined(__linux__)
        if (audioPointer->record_start(SAMPLE_RATE, gain_, inputChannel_) != 0)
        {
            p_Main->message("SDL audio input could not be started\n");
            audioIn_ = false;
        }
#endif
    }
    
    for (int i=0; i<toneChannels_; i++)
        toneSynthPointer[i]->update(soundTime_, 0);
    for (int i=0; i<noiseChannels_; i++)
        noiseSynthPointer[i]->update(soundTime_, 0);
    for (int i=0; i<2; i++)
        psaveSynthPointer[i]->update(soundTime_, 0);
    if (audioIn_)
        record_pause(computerConfig.realCassetteLoad_);
    else
    {
        if (realCassetteLoad_ && currentMachine()->isPrimary())
            p_Main->setRealCasOff();
        realCassetteLoad_ = false;
    }
}

void Sound::toneCoinOn()
{
    tonePeriod_[0] = tonePeriod_[1] = (computerConfiguration_.cdp1863Configuration.toneFactor *(audioLatchCoin_ + 1));
    if (!toneOn_[0])
    {
        // First half-cycle at full scale, from the same table as toneSoundCycle(), with positive phase so the
        // first toggle goes to -amplitude. (The raw toneAmplitude_ = +8 was pushed here before, 1/100th of the
        // +/-800 level used by every later half-cycle.)
        for (int i=0; i<2; i++)
        {
            int level = toneAmplitudeFactor[selectedToneAmplitude_[i]+15];
            toneAmplitude_[i] = selectedToneAmplitude_[i];
            toneTime_[i] = tonePeriod_[i];
            toneSynthPointer[i]->update(soundTime_, level);
        }
    }
    toneOn_[0] = toneOn_[1] = true;
}

void Sound::toneCoinOff()
{
    for (int i=0; i<toneChannels_; i++)
    {
        toneOn_[i] = false;
        // Rest the synth at zero, so the level held from the last half-cycle is not the first step at the next onset
        toneSynthPointer[i]->update(soundTime_, 0);
    }
}

void Sound::setTonePeriod(int channel, int period, bool toneOn)
{
    tonePeriod_[channel] = period;
    startTone(channel, toneOn);
}

void Sound::setToneFrequency(int channel, int frequency, bool toneOn)
{
    tonePeriod_[channel] = (int)((soundClock_ * 1000000) / frequency / 2);
    startTone(channel, toneOn);
}

void Sound::setToneAmplitude(int channel, int amplitude, bool toneOn)
{
    if (!toneOn_[channel])
    {
        if (toneAmplitude_[channel] >= 0)
            toneAmplitude_[channel] = amplitude;
        else
            toneAmplitude_[channel] = -(amplitude);
    }
    else
        toneAmplitude_[channel] = amplitude;
    
    selectedToneAmplitude_[channel] = amplitude;
 //   if (selectedToneAmplitude_[channel] == 0)
 //       toneOn_[channel] = false;
 //   else
        startTone(channel, toneOn);
}

void Sound::startTone(int channel, bool toneOn)
{
    if (!toneOn) // || selectedToneAmplitude_[channel] == 0)
    {
        toneOn_[channel] = false;
        // Rest at 0 instead of holding the last level: a held DC level bleeds off through the
        // output high-pass as a thump at every tone-off, and it is not what any caller wants.
toneSynthPointer[channel]->update(soundTime_, 0);
    }
    else
     {
        if (!toneOn_[channel])
        {
            // Every sound type starts on a full positive half period (as beepQOn and toneCoinOn), not a blip of
            // selectedToneAmplitude_ clocks. The first toggle then goes to -selectedToneAmplitude_. The former
            // non-AY branch gave an 8-15 clock full-scale pulse at every onset (VT100 bell and keyclick, PS/2
            // keyboard beep, toneBeep(), VIS1870 tone).
            toneAmplitude_[channel] = selectedToneAmplitude_[channel];
            toneTime_[channel] = tonePeriod_[channel];
            toneSynthPointer[channel]->update(soundTime_, toneAmplitudeFactor[selectedToneAmplitude_[channel]+15]);
        }
        toneOn_[channel] = true;
     }
}

void Sound::startToneDecay(int channel, int startFrequency, int endFrequecny, int decay)
{
    tonePeriod_[channel] = (int)((soundClock_ * 1000000) / startFrequency / 2);
    targetPeriod_[channel] = (int)((soundClock_ * 1000000) / endFrequecny / 2);

    beepPeriod_[channel] = tonePeriod_[channel];
    
    decayTime_[channel] = decay;
    decayPeriod_[channel] = (decay / (targetPeriod_[channel] - beepPeriod_[channel]))*8;
    saveDecayPeriod_[channel] = decayPeriod_[channel];
    decayBeep_[channel] = true;

    // Onset: start directly on the first (negative) phase of the decay pattern, which lasts
    // 2/3 of the period. Using the shared startTone() here pushed +800 for only 8 clocks
    // (selectedToneAmplitude_), which was masked by the first toggle landing in the same
    // output sample. Starting on the first phase keeps the waveform identical to the
    // steady-state decay pattern.
    if (!toneOn_[channel])
    {
        toneAmplitude_[channel] = -8;
        toneTime_[channel] = tonePeriod_[channel] * 2 / 3;
        toneSynthPointer[channel]->update(soundTime_, toneAmplitudeFactor[-8 + 15]);
    }
    toneOn_[channel] = true;
}

void Sound::startQTone(int channel, bool toneOn)
{
    // Q-driven speaker (SOUND_Q_SW, GPIO speaker states, BIT_SOUND_OUT ports): the level follows the
    // bit, it is not a gated oscillator. Push the level for Q=1 and rest at 0 for Q=0, and keep
    // toneOn_ clear so soundCycle() never runs the free-running oscillator behind the Q gating
    // (tonePeriod_ is uninitialised for this path).
    toneSynthPointer[channel]->update(soundTime_, toneOn ? toneAmplitudeFactor[toneAmplitude_[channel]+15] : 0);
    toneOn_[channel] = false;
}

// Q-driven fixed-frequency beeper (SOUND_EXT_BEEPER, e.g. Elf 2000 <sound type="q"><hw>).
// startTone() is shared with AY/1863/VP/Studio/vt100 and sets the first half-cycle to selectedToneAmplitude_
// clocks (8), so the onset was a 2.2 us blip instead of a full half period. Here the first half-cycle is a
// full tonePeriod_, and tone-off rests the synth at 0 (same as toneCoinOff()), so no DC is held between beeps.
void Sound::beepQOn(int channel, int frequency)
{
    tonePeriod_[channel] = (int)((soundClock_ * 1000000) / frequency / 2);
    if (!toneOn_[channel])
    {
        toneAmplitude_[channel] = selectedToneAmplitude_[channel];   // positive: first toggle goes to -amplitude
        toneTime_[channel] = tonePeriod_[channel];
        toneSynthPointer[channel]->update(soundTime_, toneAmplitudeFactor[selectedToneAmplitude_[channel]+15]);
        toneOn_[channel] = true;
    }
}

void Sound::beepQOff(int channel)
{
    toneOn_[channel] = false;
    toneSynthPointer[channel]->update(soundTime_, 0);
}

void Sound::setNoisePeriod(int channel, int period)
{
    noisePeriod_[channel] = period;
}

void Sound::setNoiseAmplitude(int channel, int amplitude)
{
    noiseAmplitude_[channel] = amplitude;

    if (noiseAmplitude_[channel] == 0)
        noiseOn_[channel] = false;
}

int Sound::startNoise(int channel, bool noiseOn, int previousNoisePeriod)
{
    int noisePeriod = -1;
    
    if (!noiseOn || noiseAmplitude_[channel] == 0)
    {
        noiseOn_[channel] = false;
    }
    else
    {
        if (!noiseOn_[channel])
        {
            if (previousNoisePeriod != -1)
                noiseTime_[channel] = previousNoisePeriod;
            else
                noiseTime_[channel] = noisePeriod_[channel]*((rand() % 7) + 1);
            noiseSynthPointer[channel]->update(soundTime_, noiseAmplitudeFactor[noiseAmplitude_[channel]+15]);
        }
        noiseOn_[channel] = true;
        noisePeriod = noiseTime_[channel];   // period actually used, so the paired channel can share the phase
    }
    return noisePeriod;
}

void Sound::setEnvelopePeriod(int period)
{
    envelopePeriod_ = period;
}

void Sound::ayEnvelopeActive(int channel, bool envelopeActive)
{
    envelopeActive_[channel] = envelopeActive;
    selectedToneAmplitude_[channel] = envelopeAmplitude_;
    envelopeTime_[channel] = envelopePeriod_;
}

void Sound::ayEnvelopeShape(Byte envelopeShape)
{
    envelopeShape_ = envelopeShape;
}

void Sound::ayEnvelopeContinues(bool envelopeContinues)
{
    envelopeContinues_ = envelopeContinues;
}

void Sound::ayEnvelopeAttack(bool envelopeAttack)
{
    envelopeAttack ? envelopeAmplitude_ = 0 : envelopeAmplitude_ = 0xf;
    envelopeAttack ? envelopeAttack_ = 1 : envelopeAttack_ = -1;
}

void Sound::ayEnvelopeAlternate(bool envelopeAlternate)
{
    envelopeAlternate_ = envelopeAlternate;
}

void Sound::ayEnvelopeHold(bool envelopeHold)
{
    envelopeHold_ = envelopeHold;
}

void Sound::amplitudeSuper(int channel, int amplitude)
{
    int amp = amplitude & 0xf;

    // Amplitude 0 is silence. soundCycle() skips toneSoundCycle() while selectedToneAmplitude_ is 0, so the synth
    // would keep holding the level of the last half period: that DC plateau bleeds off through the output high-pass
    // as a thump. Storing 0 in toneAmplitude_ also loses the polarity, so the first toggle after the amplitude is
    // restored can push the level the synth already holds (a zero delta, a lost edge). Rest at 0 and leave
    // toneAmplitude_ alone, so the polarity survives the silence.
    if (stereo_ == 2)
    {
        selectedToneAmplitude_[channel] = amp;
        if (amp == 0)
            toneSynthPointer[channel]->update(soundTime_, 0);
        else if (toneAmplitude_[channel] < 0)
            toneAmplitude_[channel] = -amp;
        else
            toneAmplitude_[channel] = amp;
    }
    else
    {
        selectedToneAmplitude_[channel*2] = selectedToneAmplitude_[channel*2+1] = amp;
        if (amp == 0)
        {
            toneSynthPointer[channel*2]->update(soundTime_, 0);
            toneSynthPointer[channel*2+1]->update(soundTime_, 0);
        }
        else if (toneAmplitude_[channel*2] < 0)
            toneAmplitude_[channel*2] = toneAmplitude_[channel*2+1] = -amp;
        else
            toneAmplitude_[channel*2] = toneAmplitude_[channel*2+1] = amp;
    }

}


void Sound::frequencySuper(int channel, int frequency)
{
    if (stereo_ == 2)
    {
        frequencySuper_[channel] = frequency;
        tonePeriod_[channel] = (32 * octaveSuper_[channel] * (frequencySuper_[channel] + 1));
    }
    else
    {
        frequencySuper_[channel*2] = frequencySuper_[channel*2+1] = frequency;
        tonePeriod_[channel*2] = tonePeriod_[channel*2+1] = (32 * octaveSuper_[channel*2] * (frequencySuper_[channel*2] + 1));
    }
}

void Sound::octaveSuper(int channel, int octave)
{
    if (stereo_ == 2)
    {
        octaveSuper_[channel] = ((octave&0x3) ^ 3) + 1;
        tonePeriod_[channel] = (32 * octaveSuper_[channel] * (frequencySuper_[channel] + 1));
    }
    else
    {
        octaveSuper_[channel*2] = octaveSuper_[channel*2+1] = ((octave&0x3) ^ 3) + 1;
        tonePeriod_[channel*2] = tonePeriod_[channel*2+1] = (32 * octaveSuper_[channel*2] * (frequencySuper_[channel*2] + 1));
    }
}

void Sound::toneSuper()
{
    for (int i=0; i<toneChannels_; i++)
    {
        if (!toneOn_[i])
        {
            // AY-style onset (as startTone() for SOUND_AY_3_8912): start on a full positive half period and set
            // toneAmplitude_ so the first toggle goes to -selectedToneAmplitude_. Without it the polarity is whatever
            // the last toggle left behind, so the first half period can lose its edge.
            toneAmplitude_[i] = selectedToneAmplitude_[i];
            toneTime_[i] = tonePeriod_[i];
            toneSynthPointer[i]->update(soundTime_, toneAmplitudeFactor[selectedToneAmplitude_[i]+15]);
        }
        toneOn_[i] = true;
    }
}

void Sound::toneSuperOff()
{
    for (int i=0; i<toneChannels_; i++)
    {
        toneOn_[i] = false;
        // Rest at 0 (as startTone(false) and toneCoinOff()): a held level bleeds off through the output high-pass
        // as a thump at every tone-off.
        toneSynthPointer[i]->update(soundTime_, 0);
    }
}

void Sound::toneBeep(int frequency, bool status)
{
    if (status)
    {
        setToneFrequency(0, frequency, true);
        setToneFrequency(1, frequency, true);
    }
    else
    {
        startTone(0, false);
        startTone(1, false);
    }
}

void Sound::applyPendingBeepOff()
{
    if (!beepOffPending_)
        return;
    beepOffPending_ = false;
    toneBeep(-1, false);
}

void Sound::soundCycle()
{
    for (int channel=0; channel<toneChannels_; channel++)
    {
        if (toneOn_[channel])
        {
            if (selectedToneAmplitude_[channel] != 0)
                toneSoundCycle(channel);
            if (envelopeActive_[channel])
                envelopeSoundCycle(channel);
        }
    }
    for (int channel=0; channel<noiseChannels_; channel+=2)
    {
        int noisePeriod = noisePeriod_[channel]*((rand() % 7) + 1);
        if (noiseOn_[channel])
            noiseSoundCycle(channel, noisePeriod);
        if (noiseOn_[channel+1])
            noiseSoundCycle(channel+1, noisePeriod);
    }
    inputSoundCycle();
    soundTime_+=8;
    playSound();
}

void Sound::inputSoundPulse(int clocks)
{
    // INP-triggered speaker (MAME brikett: each INP 1 read holds the output high for 8 clocks).
    // soundCycle() runs once per machine cycle (8 clocks), so round the pulse up to whole cycles.
    int cycles = (clocks + 7) / 8;
    if (cycles < 1)
        cycles = 1;
    if (inputPulseCount_ < cycles)
        inputPulseCount_ = cycles;
}

void Sound::inputSoundCycle()
{
    bool high = (inputPulseCount_ > 0);
    if (high)
        inputPulseCount_--;

    if (high != inputLevel_)
    {
        inputLevel_ = high;
        int level = high ? amplitudeFactor[INPUT_SPEAKER_LEVEL+15] : 0;
        inputSynthPointer[0]->update(soundTime_, level);
        inputSynthPointer[1]->update(soundTime_, level);
    }
}

void Sound::toneSoundCycle(int channel)
{
    if (decayTime_[channel] > 0)
    {
        decayTime_[channel]-=8;
        decayPeriod_[channel]-=8;
        
        if (decayPeriod_[channel] <= 0)
        {
            beepPeriod_[channel] += 8;
            tonePeriod_[channel] = beepPeriod_[channel];
            decayPeriod_[channel] = saveDecayPeriod_[channel];
        }
    }
    
    toneTime_[channel]-=8;
    if (toneTime_[channel] <= 0)
    {
        if (decayBeep_[channel])
        {
            if (toneAmplitude_[channel] > 0)
            {
                toneTime_[channel] = tonePeriod_[channel] * 2 / 3;
                toneAmplitude_[channel] = -8;
            }
            else
            {
                toneTime_[channel] = tonePeriod_[channel] * 4 / 3;
                toneAmplitude_[channel] = 4;
            }
        }
        else
        {
            toneTime_[channel] = tonePeriod_[channel];
            if (toneAmplitude_[channel] >= 0)
                toneAmplitude_[channel] = -selectedToneAmplitude_[channel];
            else
                toneAmplitude_[channel] = selectedToneAmplitude_[channel];
        }
        int level = toneAmplitudeFactor[toneAmplitude_[channel]+15];
        toneSynthPointer[channel]->update(soundTime_, level);
    }
}

void Sound::envelopeSoundCycle(int channel)
{
    
    envelopeTime_[channel]-=8;
    if (envelopeTime_[channel] <= 0)
    {
        Byte envelopeAmplitude = envelopeAmplitude_ + envelopeAttack_;
        if ((envelopeAmplitude & 0xf0) != 0)
        {
            switch (envelopeShape_)
            {
                case ENVELOPE_SHAPE_DOWN_ZERO_1:    // 0
                case ENVELOPE_SHAPE_UP_ZERO_1:      // 4
                case ENVELOPE_SHAPE_DOWN_ZERO_2:    // 9
                case ENVELOPE_SHAPE_UP_ZERO_2:      // F
                    envelopeActive_[channel] = false;
                    envelopeAmplitude_ = 0;
                break;
                    
                case ENVELOPE_SHAPE_DOWN_MAX:       // B
                case ENVELOPE_SHAPE_UP_MAX:         // D
                    envelopeActive_[channel] = false;
                    envelopeAmplitude_ = 0xf;
                break;

                case ENVELOPE_SHAPE_DOWN_CONT:      // 8
                    envelopeAmplitude_ = 0xf;
                break;

                case ENVELOPE_SHAPE_DOWN_CONT_ALT:  // A
                case ENVELOPE_SHAPE_UP_CONT_ALT:    // B
                    envelopeAttack_ = -envelopeAttack_;
                break;

                case ENVELOPE_SHAPE_UP_CONT:        // C
                    envelopeAmplitude_ = 0;
                break;
            }
        }
        else
            envelopeAmplitude_ = envelopeAmplitude_ + envelopeAttack_;

        selectedToneAmplitude_[channel] = envelopeAmplitude_;
    //    if (selectedToneAmplitude_[channel] != 0)
    //        toneOn_[channel] = true;

        envelopeTime_[channel] = envelopePeriod_;
    }
}

void Sound::noiseSoundCycle(int channel, int noisePeriod)
{
    noiseTime_[channel]-=8;
    if (noiseTime_[channel] <= 0)
    {
        noiseTime_[channel] = noisePeriod;
        noiseAmplitude_[channel] = -noiseAmplitude_[channel];
        noiseSynthPointer[channel]->update(soundTime_, noiseAmplitudeFactor[noiseAmplitude_[channel]+15]);
    }
}

void Sound::playSound()
{
    if (psaveOn_ || ploadOn_ || wavOn_ || hwSaveOn_)
        return;

    playSoundBuffer();
}

void Sound::playSoundBuffer()
{
    soundBufferPointerLeft->end_frame(soundTime_);
    soundBufferPointerRight->end_frame(soundTime_);
    int const soundBufferSize = 2048;
    short samples [soundBufferSize];
    while(true)
    {
        // Read as many samples as possible
        int sample_count = (int)soundBufferPointerLeft->read_samples(samples, soundBufferSize/2, 1);
        sample_count = (int)soundBufferPointerRight->read_samples(samples + 1, sample_count, 1);

        // Stop if no more samples are avialable
        if (sample_count == 0)
            break;

        // Play the samples
        if (audioOut_)
            audioPointer->play_write(samples, sample_count*2);
        else
            idlePaceSamples_ += sample_count;
    }
    if (!audioOut_ && idlePaceSamples_ > 0)
    {
        // No SDL output device: normally Sync_Audio::play_write() blocks on the
        // SDL callback's free-buffer semaphore and paces the emulation thread to
        // real time. Without that device (secondary machines until the shared
        // audio mixer, step 1.5b) pace on the produced sample count. The watch
        // is anchored at the first sample so sleep overshoot does not drift.
        if (!idlePaceStarted_)
        {
            idlePaceWatch_.Start();
            idlePaceStarted_ = true;
        }
        uint64_t targetMs = idlePaceSamples_ * 1000 / SAMPLE_RATE;
        long elapsedMs = idlePaceWatch_.Time();
        if (targetMs > (uint64_t) elapsedMs)
        {
            long sleepMs = (long) (targetMs - elapsedMs);
            if (wxThread::IsMain())
                wxMilliSleep(sleepMs);
            else
                wxThread::This()->Sleep(sleepMs);
        }
    }
    soundTime_ = 0;
}

void Sound::psaveAmplitudeChange(int q)
{
    if (!psaveOn_)
    {
        if (realCassetteLoad_)
        {
            if (q == 0)
                psaveAmplitude_ = psaveVolume_;
            else
                psaveAmplitude_ = -psaveVolume_;
            psaveSynthPointer[0]->update(soundTime_,(int)(psaveAmplitude_/2));
            psaveSynthPointer[1]->update(soundTime_,(int)(psaveAmplitude_/2));
        }
        else
        {
            switch (activeSoundType_)
            {
                case SOUND_Q_SW:
                    startQTone(0, q==1);
                    startQTone(1, q==1);
                break;

                case SOUND_EXT_BEEPER:
                    if (q)
                    {
                        beepQOn(0, computerConfiguration_.soundConfiguration.beepFrequency);
                        beepQOn(1, computerConfiguration_.soundConfiguration.beepFrequency);
                    }
                    else
                    {
                        beepQOff(0);
                        beepQOff(1);
                    }
                break;

                case SOUND_1863_1864:
                    if (q)
                    {
                        startTone(0, true);
                        startTone(1, true);
                    }
                    else
                    {
                        startTone(0, false);
                        startTone(1, false);
                    }
                break;

                case SOUND_STUDIO:
                    if (q)
                    {
                        startToneDecay(0, computerConfiguration_.soundConfiguration.beepFrequency,  computerConfiguration_.soundConfiguration.targetBeepFrequency, computerConfiguration_.soundConfiguration.decay);
                        startToneDecay(1, computerConfiguration_.soundConfiguration.beepFrequency,  computerConfiguration_.soundConfiguration.targetBeepFrequency, computerConfiguration_.soundConfiguration.decay);
                    }
                   else
                   {
                       startTone(0, false);
                       startTone(1, false);
                   }
                break;

                case SOUND_SUPER_VP550:
                case SOUND_SUPER_VP551:
                    if (q)
                        toneSuper();
                    else
                        toneSuperOff();
                break;
            }
            p_Computer->printOutPecom(q);
        }
    }
    else
    {
        if (q == 0)
            psaveAmplitude_ = psaveVolume_;
        else
            psaveAmplitude_ = -psaveVolume_;
        tapeSynthPointer->update(soundTime_, psaveAmplitude_);
        psaveSynthPointer[0]->update(soundTime_,(int)(psaveAmplitude_/2));
        psaveSynthPointer[1]->update(soundTime_,(int)(psaveAmplitude_/2));
    }
}

void Sound::psaveAmplitudeZero()
{
    tapeSynthPointer->update(soundTime_, 0);
    psaveSynthPointer[0]->update(soundTime_, 0);
    psaveSynthPointer[1]->update(soundTime_, 0);
}

void Sound::playSaveLoad()
{
    if (stopTheTape_)
    {
        if (p_Main->isTapeHwCybervision())
        {
 //           resetTape();
            pauseTape();
            if (somethingSaved_)
                ploadWavePointer->flush();
            p_Main->guiHwTapeStateChange(HW_TAPE_STATE_OFF);
            stopTheTape_ = false;
            somethingSaved_ = false;
        }
        else
            stopTape();
        return;
    }

    if (!psaveOn_ && !ploadOn_ && !wavOn_ && !hwSaveOn_)
        return;

    tapeBufferPointer->end_frame(soundTime_);

    int const soundBufferSize = 256;
    short samples [soundBufferSize];

    while(true)
    {
        // Read as many samples as possible
        int sample_count = (int)tapeBufferPointer->read_samples(samples, soundBufferSize);

        // Stop if no more samples are avialable
        if (sample_count == 0)
        {
            break;
        }

        if (hwSaveOn_)
        {
            numberOfSamples_ += sample_count;
            if (tapeHwReadyToReceive_ == 1)
            {
                if (numberOfSamples_ > (sampleRate_/401))
                {
                    if (startNewRecording_)
                    {
                        numberOfSamples_ -= writeSaveTapeHw(0xF8, 4);
                        numberOfSamples_ -= writeSaveTapeHw(0xBD, 1);
                        startNewRecording_ = false;
                    }
                    numberOfSamples_ -= writeSaveTapeHw(tapeHwOutputValue_, 1);
                }
            }
            else
            {
                while (numberOfSamples_ > 0)
                {
                    writeSilenceTapeHw();
                    numberOfSamples_--;
                }
            }
        }

        if (forwardOn_)
        {
            if (ploadWavePointer->eof())
            {
                if (p_Main->isTapeHwCybervision())
                    pauseTape();
                else
                    stopTape();
            }
            else
            {
                // Unity gain here: the slider is applied as the output gain in Sync_Audio::play_write (set_gain),
                // so applying gain_ here as well would scale the sample twice.
                long in = ploadWavePointer->read(ploadSamples_, sample_count*forwardSpeed_, 1.0f);
                p_Computer->stepCassetteCounter(in);
                if (ploadOn_)
                {
                    soundBufferPointerLeft->mix_samples(ploadSamples_, in);
                    soundBufferPointerRight->mix_samples(ploadSamples_, in);
                }
            }
        }

        if (rewindOn_)
        {
            sample_count = (int)ploadWavePointer->rewind(rewindSpeed_);
            p_Computer->stepCassetteCounter(-rewindSpeed_);

            if (sample_count <= 0)
            {
                if (p_Main->isTapeHwCybervision())
                    pauseTape();
                else
                    stopTape();
            }
        }

        if (ploadOn_ && !forwardOn_ && !rewindOn_)
        {
            if (ploadWavePointer->eof())
            {
                if (p_Main->isTapeHwCybervision())
                    pauseTape();
                else
                    stopTape();
            }
            else
            {
                // Unity gain: the slider is applied as the output gain in Sync_Audio::play_write (set_gain).
                long in = ploadWavePointer->read(ploadSamples_, sample_count, 1.0f);
                p_Computer->stepCassetteCounter(in);
                if (ploadOn_)
                {
                    soundBufferPointerLeft->mix_samples(ploadSamples_, in);
                    soundBufferPointerRight->mix_samples(ploadSamples_, in);
                }
            }
        }

        if (wavOn_)
        {
            // Unity gain: the slider is applied as the output gain in Sync_Audio::play_write (set_gain).
            long in = wavSoundPointer->read(ploadSamples_, sample_count, 1.0f);
            soundBufferPointerLeft->mix_samples(ploadSamples_, in);
            soundBufferPointerRight->mix_samples(ploadSamples_, in);
            if (wavSoundPointer->eof())
            {
                delete wavSoundPointer;
                wavOn_ = false;
            }
        }
        
        if (psaveOn_)
        {
            if (stopTapeCounter_ > 0)
            {
                stopTapeCounter_--;
                if (computerConfiguration_.swTapeConfiguration.flipq)
                {
                    if ((stopTapeCounter_ % (int)(sampleRate_ / 1000)) == 0)
                        stopDelayQ_ = stopDelayQ_ ^ 1;
                    psaveAmplitudeChange(stopDelayQ_);
                }
                if (stopTapeCounter_ == 0)
                {
                    p_Computer->stopTape();
                    return;
                }
            }

            if (psaveBitsPerSample_ == 0)
            {
                unsigned char samples8bit [soundBufferSize/2];
                convertTo8Bit(samples, sample_count, samples8bit);
                psaveWavePointer->write(samples8bit, sample_count);
            }
            else
                psaveWavePointer->write(samples, sample_count);

            // Save VU meter: peak level of the samples being written to the wav
            // (divisor 8: max psave volume 15 shows ~60% of the bar)
            int peak = 0;
            for (int i=0; i<sample_count; i++)
            {
                int a = (samples[i] < 0) ? -samples[i] : samples[i];
                if (a > peak)
                    peak = a;
            }
            p_Computer->setGaugeValue(peak / 8);

            p_Computer->stepCassetteCounter(sample_count);
        }
        
    }
    playSoundBuffer();
}

void Sound::convertTo8Bit(const short* in, int count, unsigned char* out)
{
    for (int i=0; i<count; i++)
        out[i]= (unsigned char) ((in[i] >> 8) ^ 0x80);
}

bool Sound::ploadStartTape(wxString fileName, wxString tapeNumber)
{
    tapeNumber_ = tapeNumber;
    
    ploadWavePointer = new WaveReader(true);
    
    sampleRate_ = ploadWavePointer->openFile(fileName);
    if (sampleRate_ != 0)
    {
        if (tapeBufferPointer->set_sample_rate(sampleRate_))
        {
            p_Main->message("Cassette sound error: out of memory");
            delete ploadWavePointer;
            p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
            return false;
        }
        else
        {
            ploadOn_ = true;
            p_Main->turboOn();
            return true;
        }
    }
    else
    {
        delete ploadWavePointer;
        p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
        return false;
    }
}

void Sound::startWavSound(wxString fileName)
{
    wavSoundPointer = new WaveReader();
    
    sampleRate_ = wavSoundPointer->openFile(fileName);
    if (sampleRate_ != 0)
    {
        if (tapeBufferPointer->set_sample_rate(sampleRate_))
        {
            p_Main->message("Wav sound error: out of memory");
            delete wavSoundPointer;
        }
        else
            wavOn_ = true;
    }
    else
        delete wavSoundPointer;
}

void Sound::startSaveTape(wxString fileName, wxString tapeNumber)
{
    tapeNumber_ = tapeNumber;

    sampleRate_ = 22050;
    switch (psaveBitRate_)
    {
        case 0:
            sampleRate_ = 11025;
        break;
        case 1:
            sampleRate_ = 22050;
        break;
        case 2:
            sampleRate_ = 44100;
        break;
        case 3:
            sampleRate_ = 88200;
        break;
    }
    if (tapeBufferPointer->set_sample_rate(sampleRate_))
        p_Main->message("Cassette sound error: out of memory");
    if (psaveBitsPerSample_ == 0)
        psaveWavePointer = new WaveWriter(sampleRate_, 8);
    else
        psaveWavePointer = new WaveWriter(sampleRate_, 16);

    if (psaveWavePointer->openFile(fileName))
    {
        psaveOn_ = true;
        stopTapeCounter_ = 0;
        p_Main->turboOn();
    }
    else
    {
        p_Main->message("Cassette sound error: Can't open file");
        delete psaveWavePointer;
        p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
    }
}

void Sound::startSaveTapeHw(wxString fileName, wxString tapeNumber)
{
    tapeNumber_ = tapeNumber;
    
    if (ploadPaused_)
    {
        hwSaveOn_ = true;
        tapeRecording_ = true;
        ploadPaused_ = false;
        return;
    }
    
    if (hwSavePaused_)
    {
        hwSaveOn_ = true;
        tapeRecording_ = true;
        hwSavePaused_ = false;
        return;
    }

    if (ploadOn_)
    {
        pauseTape();
        hwSaveOn_ = true;
        tapeRecording_ = true;
        return;
    }
    
    sampleRate_ = 22050;
    switch (psaveBitRate_)
    {
        case 0:
            sampleRate_ = 11025;
        break;
        case 1:
            sampleRate_ = 22050;
        break;
        case 2:
            sampleRate_ = 44100;
        break;
        case 3:
            sampleRate_ = 88200;
        break;
    }
    
    if (tapeBufferPointer->set_sample_rate(sampleRate_))
        p_Main->message("Cassette sound error: out of memory");
    ploadWavePointer = new WaveReader(true);
    
    if (!wxFile::Exists(fileName))
    {
        if (ploadWavePointer->createFile(fileName, sampleRate_, (psaveBitsPerSample_ + 1) * 8))
        {
            hwSaveOn_ = true;
            tapeRecording_ = true;
        }
        else
        {
            p_Main->message("Cassette sound error: Can't open file");
            delete ploadWavePointer;
            p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
        }
    }
    else
    {
        sampleRate_ = ploadWavePointer->openFile(fileName);
        if (sampleRate_ != 0)
        {
            if (tapeBufferPointer->set_sample_rate(sampleRate_))
            {
                p_Main->message("Cassette sound error: out of memory");
                delete ploadWavePointer;
                p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
            }
            else
            {
                hwSaveOn_ = true;
                tapeRecording_ = true;
            }
        }
        else
        {
            delete ploadWavePointer;
            p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
        }
    }
}

void Sound::outSaveTapeHw(Byte value)
{
    tapeHwOutputValue_ = value;
    tapeHwReadyToReceive_ = 1;
}

void Sound::writeSilenceTapeHw()
{
    somethingSaved_ = true;
    
    short samples [1];

    samples[0] = 0;
    if (psaveBitsPerSample_ == 0)
    {
        unsigned char samples8bit [1];
        convertTo8Bit(samples, 1, samples8bit);
        ploadWavePointer->write(samples8bit[0]);
    }
    else
        ploadWavePointer->write(samples[0]);
    
    p_Computer->stepCassetteCounter(1);
    p_Computer->setGaugeValue(0);
}

int Sound::writeSaveTapeHw(Byte value, Byte numberOfStopBits)
{
    if (!hwSaveOn_)
        return 0;
    
    short samples [1];
    unsigned char samples8bit [1];
    int sample_count = 0;

    int const amplitude_max = 16384;
    int frequency[2];
    frequency[0] = p_Computer->getFrequency0();
    frequency[1] = p_Computer->getFrequency1();
    int const startBit = p_Computer->getStartBit()&1;
    int const dataBits = p_Computer->getDataBits();
    int const stopBit = p_Computer->getStopBit();
    float period;
    
    if (frequency[0] < frequency[1])
        period = (float)1/frequency[0];
    else
        period = (float)1/frequency[1];

    int freq = frequency[startBit];
        
    for (int bit = 0; bit <(1+dataBits+numberOfStopBits); bit++)
    {
        while((float)sample_count/sampleRate_ < (float)(bit+1) * period)
        {
            somethingSaved_ = true;

            samples[0] = (amplitude_max * sin(2 * freq * M_PI*((float)sample_count/sampleRate_ - (float)bit * period)));
            sample_count++;
            if (psaveBitsPerSample_ == 0)
            {
                convertTo8Bit(samples, 1, samples8bit);
                ploadWavePointer->write(samples8bit[0]);
            }
            else
                ploadWavePointer->write(samples[0]);
        }
        
        if (bit >= dataBits)
            freq = frequency[stopBit&1];
        else
        {
            freq = frequency[(value & 0x80)>>7];
            value = value << 1;
        }
    }
    p_Computer->stepCassetteCounter(sample_count);
    tapeHwReadyToReceive_ = 0;

    // Save VU meter: HW save writes a sine wave at fixed amplitude
    p_Computer->setGaugeValue(amplitude_max / 8);

    return sample_count;
}

void Sound::stopTape()
{
    if (!ploadOn_ && !psaveOn_ && !forwardOn_ && !rewindOn_ && !hwSaveOn_ && !hwSavePaused_ && !ploadPaused_)
        return;

    p_Computer->resetGaugeValue();
    tapeCounterStep_ = 0;
    tapePeriod_ = 0;
    stopTheTape_ = false;
    somethingSaved_ = false;
    forwardOn_ = false;
    rewindOn_ = false;
    p_Main->turboOff();
    if (ploadOn_ || ploadPaused_)
    {
        delete ploadWavePointer;
        ploadPaused_ = false;
//        if (computerType_ == ETI) TO BE CHECKED - is it ok to execute below on all states?
//            p_Computer->finishStopTape();
    }
    if (hwSaveOn_ || hwSavePaused_)
    {
        if (tapeHwReadyToReceive_ == 1)
            writeSaveTapeHw(tapeHwOutputValue_, 1);

        ploadWavePointer->closeFile();
        delete ploadWavePointer;
        hwSaveOn_ = false;
        hwSavePaused_ = false;
    }
    if (psaveOn_)
    {
        psaveWavePointer->closeFile();
        delete psaveWavePointer;
        psaveOn_ = false;
    }
    p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
    p_Computer->finishStopTape(ploadOn_);
    ploadOn_ = false;
    if (p_Vt100[UART1] != NULL)
        p_Vt100[UART1]->ResetIo();
    if (p_Vt100[UART2] != NULL)
        p_Vt100[UART2]->ResetIo();
}

void Sound::pauseTape()
{
    forwardOn_ = false;
    rewindOn_ = false;

    if (ploadOn_)
    {
//        p_Main->turboOff();
        ploadOn_ = false;
        ploadPaused_ = true;
        hwSavePaused_ = false;
    }
    if (psaveOn_)
    {
//        p_Main->turboOff();
        psaveOn_ = false;
    }
    if (hwSaveOn_)
    {
        if (tapeHwReadyToReceive_ == 1)
            writeSaveTapeHw(tapeHwOutputValue_, 1);

        if (somethingSaved_)
            ploadWavePointer->flush();
        somethingSaved_ = false;
        
        hwSaveOn_ = false;
        hwSavePaused_ = true;
        ploadPaused_ = false;
        startNewRecording_ = true;
    }

    if (p_Main->isTapeHwFred())
        p_Main->guiSetTapeState(TAPE_PAUSE, tapeNumber_);
    else
        p_Main->guiSetTapeState(TAPE_STOP, tapeNumber_);
    p_Computer->resetGaugeValue();
}

void Sound::restartTapeSave(int tapeState)
{
//    p_Main->turboOn();
    psaveOn_ = true;
    p_Main->guiSetTapeState(tapeState, tapeNumber_);
}

void Sound::restartHwTapeSave(int tapeState)
{
    forwardOn_ = false;
    rewindOn_ = false;
    ploadOn_ = false;
    ploadPaused_ = false;
    hwSaveOn_ = true;
    hwSavePaused_ = false;
    p_Main->guiSetTapeState(tapeState, tapeNumber_);
}

void Sound::restartTapeLoad(int tapeState)
{
//    p_Main->turboOn();
    forwardOn_ = false;
    rewindOn_ = false;
    ploadOn_ = true;
    ploadPaused_ = false;
    hwSavePaused_ = false;
    hwSaveOn_ = false;
    p_Main->guiSetTapeState(tapeState, tapeNumber_);
}

void Sound::stopPausedLoad()
{
    ploadOn_ = true;
    ploadPaused_ = false;
    stopTheTape_ = true;
}

void Sound::stopPausedSave()
{
    psaveOn_ = true;
    stopTheTape_ = true;
}

void Sound::stopSaveLoad()
{
    stopTheTape_ = true;
}

void Sound::forwardTape(int tapeState)
{
    rewindOn_ = false;
    forwardOn_ = (tapeState == TAPE_FF);
    ploadOn_ = (tapeState == TAPE_FF);
    p_Main->guiSetTapeState(tapeState, tapeNumber_);
}

void Sound::rewindTape(int tapeState)
{
    rewindOn_ = (tapeState == TAPE_RW);
    forwardOn_ = false;
    ploadOn_ = (tapeState == TAPE_RW);
    p_Main->guiSetTapeState(tapeState, tapeNumber_);
}

void Sound::setVolume(int volume)
{
    // The slider is the output gain only. The Blip synths keep the fixed volumes set in initSound().
    gain_ = (float) volume / 100;
    audioPointer->set_gain(gain_);
    audioPointer->setAudioInGain(gain_);
}

void Sound::setSoundClockRate(double clock)
{
    soundClock_ = clock;
    soundBufferPointerLeft->clock_rate((double)(soundClock_/CLOCK_FACTOR) * percentageClock_ * 1000000);
    soundBufferPointerRight->clock_rate((double)(soundClock_/CLOCK_FACTOR) * percentageClock_ * 1000000);
}

void Sound::setPercentageClock(double percentage)
{
    percentageClock_ = percentage;
    if ((percentageClock_*soundClock_) < 0.000045)  percentageClock_ = (double) 0.000045/soundClock_;
    p_Computer->setClockRate(soundClock_);
}

bool Sound::isSaving()
{
    return(psaveOn_);
}

bool Sound::isLoading()
{
    return(ploadOn_);
}

void Sound::setEqualization(int bass, int treble)
{
    soundBufferPointerLeft->bass_freq(bass);
    soundBufferPointerRight->bass_freq(bass);
    for (int i=0; i<toneChannels_; i++)
        toneSynthPointer[i]->treble_eq(treble);
    for (int i=0; i<noiseChannels_; i++)
        noiseSynthPointer[i]->treble_eq(treble);
    for (int i=0; i<2; i++)
    {
        psaveSynthPointer[i]->treble_eq(treble);
    }
}
void Sound::record_pause(bool status)
{
    audioPointer->record_pause(status);
    realCassetteLoad_ = status;
}

void Sound::setPsaveSettings()
{
    psaveVolume_ = p_Main->getPsaveData(0);
    psaveBitRate_ = p_Main->getPsaveData(1);
    psaveBitsPerSample_ = p_Main->getPsaveData(2);
    if (p_Main->getPsaveData(4) == 0)
        inputChannel_ = LEFTCHANNEL;
    else
        inputChannel_ = RIGHTCHANNEL;
    bool playback = (p_Main->getPsaveData(5) != 0);
    p_Computer->setTapePolarity(p_Main->getPsaveData(6));
    p_Computer->setConversionType(p_Main->getPsaveData(3), p_Main->getPsaveData(7));
    audioPointer->setTapeConfig(inputChannel_, playback);
    threshold8_ = p_Main->getPsaveData(8);
    threshold16_ = p_Main->getPsaveData(9);
    threshold24_ = p_Main->getPsaveData(14);
    fredFreq_ = (float) p_Main->getPsaveData(10)/10;
    useXmlThreshold_ = (p_Main->getPsaveData(13) != 0);
}

