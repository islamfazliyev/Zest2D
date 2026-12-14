import std/json
import std/os

type
    Level* = object
        x*: int
        y*: int
        srcx*: int
        srcy*: int

proc importldtk*(path: JsonNode, levelData: var seq[Level]): seq[Level] =
    for level in path["levels"]:
        for layer in level["layerInstances"]:
            for tile in layer["gridTiles"]:
                let px = tile["px"]
                let x = px[0].getInt()
                let y = px[1].getInt()
                let src = tile["src"]
                let srcx = src[0].getInt()
                let srcy = src[1].getInt()
                levelData.add(Level(x: x, y: y, srcx: srcx, srcy: srcy))
                return levelData
                