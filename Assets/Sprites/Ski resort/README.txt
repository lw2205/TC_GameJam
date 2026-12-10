OP STUDIOS - Ski Resort Kit (free, low poly)
================================================
Gondola cabin, snow groomer, snowmobile, A-frame ski chalet, chairlift tower with chair, ski jump kicker, lift station with bullwheel, snow maker, ski rack, snowboard stand, slalom gates, trail markers and safety fence for ski resort, winter and snow maps.

WHAT IS INSIDE
- FBX/   one .fbx per prop, with simple collision (UCX_ meshes: boxes, plus convex hulls on sloped or round parts) for Unreal Engine and UEFN
- GLB/   one .glb per prop (Godot, web, Blender; texture embedded; no collision meshes)
- OBJ/   one .obj + .mtl per prop
- Textures/   One shared 512 x 512 colour palette texture (Textures/OP_Palette.png) for every prop: one material, everything batches together.
- Previews/   a picture of every prop

DETAILS
- 13 props, 164 to 668 triangles each (4964 in total; collision meshes not counted)
- Real-world size: 1 Blender metre = 100 cm in Unreal / UEFN, so the props import at the right size
- Pivot at the bottom centre of every prop, clean names (SM_OP_<Name>)
- Flat shaded low poly

IMPORT INTO UEFN / UNREAL
1. Content Browser > Import > pick the files in FBX/.
2. In the FBX import options keep "Generate Missing Collision" OFF: the UCX_ shapes in each file become the collision.
3. Import Textures/OP_Palette.png, set its Filter to Nearest, and plug it into the material's Base Color.
4. LODs: the props are light, so no LOD meshes are included. If UEFN adds automatic LODs on import, open the mesh in the
   Static Mesh Editor, set the number of LODs to 1 and LOD For Collision to 0, so players on low graphics settings still
   see the full shape.
- Unity: drag the FBX folder in and set the material's Albedo to the texture.
- Godot / web: use the GLB files, the texture is already inside.

PROPS
- Gondola_Cabin             244 triangles  1.9 x 3.2 x 3.81 m
- Snow_Groomer              580 triangles  4.51 x 5.74 x 2.5 m
- Snowmobile                264 triangles  0.98 x 2.94 x 1.22 m
- Ski_Chalet                384 triangles  8.25 x 5.59 x 4.7 m
- Chairlift_Tower           488 triangles  4.88 x 6.0 x 7.48 m
- Ski_Jump                  204 triangles  3.34 x 5.5 x 2.6 m
- Lift_Station              420 triangles  5.3 x 6.0 x 4.27 m
- Snow_Maker                668 triangles  1.55 x 1.88 x 2.67 m
- Ski_Rack                  612 triangles  2.1 x 1.07 x 1.72 m
- Snowboard_Stand           264 triangles  1.6 x 0.45 x 1.52 m
- Slalom_Gates              240 triangles  2.72 x 2.52 x 1.8 m
- Trail_Markers             164 triangles  0.48 x 0.5 x 2.45 m
- Safety_Fence              432 triangles  4.15 x 0.15 x 1.4 m

LICENCE (short version, full text in LICENSE.txt)
Free for personal and commercial use in your own islands and games. No resale or redistribution as an asset pack.
Credit optional.

Need it built into your map? OP Studios does custom UEFN work, and the island health check is free:
https://opstudios.net/hq?utm_source=readme-SkiResortKit

MORE FROM OP STUDIOS
- Discord (free files, updates, help): https://discord.com/invite/fZyuVxASsU
- YouTube: https://www.youtube.com/@opstudiosofficial
