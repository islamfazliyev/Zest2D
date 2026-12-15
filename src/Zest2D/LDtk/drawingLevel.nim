import importer
import std/[os, json]
import ../graphics
import ../types
import ../textures

var loadedTextures = false
var loadedWorld = false
var worldTexture: Texture
var lvl: seq[Level]

proc drawLevel*(levelPath: JsonNode, level: var seq[Level]) =
    if not loadedWorld:
        lvl = importldtk(levelPath, level)
        loadedWorld = true

    for l in lvl:
        if not loadedTextures:
            worldTexture = loadTexture(getAppDir() / l.texturePath)
            loadedTextures = true

        drawTexture(
            worldTexture, 
            Rectangle(pos: Vector2(x: l.srcx.toFloat(), y: l.srcy.toFloat()), scale: Vector2(x: l.gridSize.toFloat(), y: l.gridSize.toFloat())),
            Rectangle(pos: Vector2(x: l.x.toFloat(), y: l.y.toFloat()), scale: Vector2(x: l.gridSize.toFloat(), y: l.gridSize.toFloat())),
            Vector2(x: 0, y: 0),
            0,
            White
            )