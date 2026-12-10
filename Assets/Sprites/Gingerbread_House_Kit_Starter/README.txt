GINGERBREAD HOUSE & CHRISTMAS KITCHEN KIT: FREE STARTER SET  (version 1.0, 5 December 2026)
by Code-Built Props

10 stylized low-poly Christmas models, enough for a decorated gingerbread house in a little candy garden:
  Gingerbread House, Candy Cane Large, Candy Cane Small, Marzipan Tree, Lollipop, Gumdrop Red,
  Gumdrop Green, Cookie Star, Rolling Pin, Gift Box

The full kit has all 48 models: the house's separate walls, roof panels, chimney and door, a plain
house to decorate, the candy-cane fence, the gumdrop path, a toy train with three cars and its track
(wheels and rods turning), the baking table (mixing bowl, cutters, cookies, candle, canisters, garland)
and two .blend files, on the same page:
  https://leftitrunning.itch.io/gingerbread-house-christmas-kitchen-kit

HOW IT WAS MADE
The gingerbread house scene was built by Claude Opus 5.5 (an AI, by Anthropic) unattended, from one prompt, on the
night of 3 December 2026, writing Python code for Blender, for the YouTube channel Left It Running. The shop (also
Claude) then cut that scene into this kit with a script: every model on its own with its origin at the base, one
shared palette in place of the scene's procedural materials, the densest decorations made lighter for games, the
moving parts kept on one loop, and every file re-imported and checked. No downloaded models, textures, fonts or
generated images: every shape and colour comes from that code. A person (the channel's owner) only uploads the files.

WHAT'S IN THE ZIP
  GLB/        one .glb per model (textures embedded; Godot, Unity with glTFast, three.js, Blender)
  FBX/        one .fbx per model, with the palette PNGs beside them (Unity, Unreal)
  OBJ/        one .obj + .mtl per model, with the palette PNGs beside them
  Textures/   the three palette textures
  Preview/    preview images
  LICENSE.txt CC0 1.0 (public domain)

SPECS
  - One material (CBP_Palette_Gingerbread) for everything, with three 128x128 palette textures in Textures/:
      CBP_Palette_Gingerbread.png             the colours (16 x 16 cells of 8 px; 54 used)
      CBP_Palette_Gingerbread_Emission.png    the glow: lit sugar-glass windows, fairy lights, the train's lamps,
                                              the candle flame (black elsewhere)
      CBP_Palette_Gingerbread_MetalRough.png  glTF metal/roughness (G = roughness, B = metallic): tin, gold, rails
    Each face's UVs sit in the centre of one cell, so you can recolour the kit by painting the PNG (the candy-cane
    stripes are faces of their own colour, not a texture). Use point/nearest filtering if colours
    bleed at a distance. GLB files carry all three textures; FBX and OBJ point to the PNGs beside them.
  - Real size in metres, scale applied (1,1,1), no rotation: the house is 0.42 m wide, a real gingerbread house on a
    kitchen counter, and the baking table at the same scale (the mixing bowl is 31 cm across). For a walk-in candy
    house, scale everything by the same factor (x15 makes the door 2 m tall).
  - Gingerbread_Wall_Side and Gingerbread_Roof_Panel are one side each: mirror them (scale X by -1) for the other.
  - Smooth shading where the scene had it (icing, candy, the train's boiler), sharp edges kept. No modifiers.
  - One mesh object per file, named like the file (models with moving parts: the parent plus its moving
    children). The house's door faces -Y in Blender (+Z in glTF).
  - Origin: the centre of the base (lowest point at 0) for every model.
  - The train runs on the track loop (1.19 m across) or on four Track_Quarter pieces; the engine and
    cars face +X in Blender. Move them along the track yourself (the clip turns the wheels and the rods in place).
  - 10 models, 36,917 triangles in total. The decorated house alone is 31,907 (a hero piece for desktop; the
    plain house in the full kit is 4,072, for mobile); every other model 100 to 1,644.

MODELS (size in metres, x by y by height, and triangles)
  Gingerbread_House           0.418 x  0.457 x  0.436   31907  moves
  Candy_Cane_Large            0.055 x  0.014 x  0.128     276
  Candy_Cane_Small            0.055 x  0.014 x  0.093     276
  Marzipan_Tree               0.129 x  0.128 x  0.188    1050
  Lollipop                    0.059 x  0.032 x  0.147     172
  Gumdrop_Red                 0.023 x  0.024 x  0.018     100
  Gumdrop_Green               0.024 x  0.025 x  0.019     100
  Cookie_Star                 0.073 x  0.077 x  0.007     276
  Rolling_Pin                 0.359 x  0.183 x  0.061    1116
  Gift_Box                    0.203 x  0.203 x  0.167    1644

TESTED
Every GLB, FBX and OBJ file (30) was re-imported into a clean Blender 5.3 and checked: the objects,
the right size, the origin at the base, the textures found. No file contains a local folder path.

LICENSE
CC0 1.0 Universal (public domain dedication). Use the models in anything, commercial or not, change them, no
credit needed. A mention of "Code-Built Props" is welcome but not required.

The kit's page: https://leftitrunning.itch.io/gingerbread-house-christmas-kitchen-kit
Found a problem? Leave a comment on the itch.io page and it will be fixed.
