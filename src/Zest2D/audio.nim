import raylib
import std/tables

var sounds*: Table[string, Sound]
var currentMusic: Music
var currentMusicPath = ""
var hasMusic = false

proc playAudioOnce*(path: string) =
  if path notin sounds:
    sounds[path] = loadSound(path)
  
  raylib.playSound(sounds[path])

proc playAudioLoop*(path: string) =
  if hasMusic and currentMusicPath == path:
    return

  if hasMusic:
    stopMusicStream(currentMusic)

  currentMusic = loadMusicStream(path)
  currentMusic.looping = true
  currentMusicPath = path
  hasMusic = true
  raylib.playMusicStream(currentMusic)

proc updateAudio*() =
  if hasMusic:
    updateMusicStream(currentMusic)

proc clear*() =
  sounds.clear()
  if hasMusic:
    stopMusicStream(currentMusic)
    reset(currentMusic)
    hasMusic = false
    currentMusicPath = ""