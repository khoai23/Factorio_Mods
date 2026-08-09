# Factorio Mods

Mods for playing with Factorio. Mostly ideas for now. Trying to use Hurricane graphic.

There are several points of Factorio that I'd prefer differently:
- Space is generally relegated to a defensive puzzle against asteroid, while I prefer it has some unique draw for infrastructure there; as I do like having a personal fully customized ship 
- Wood & Agriculture is quite useless on Nauvis due to no real way to convert it to coal or bioflux/nutrient, understandable in goal (idea is to force player to properly set up interplanetary logistic) but I dislike the reliance.
- Casting molten recipes should be even more OP; it does not makes sense to me that directly pour molten metal into a cast cost **more** than forming a sheet metal plate and then try to form the shape with it.
- On another point, Vulcanus should have heat-shielding variants of pipes & items. The decision is again understandable, but it still bug the hell out of me.
- If ever have the time I would like to make a military themed world that marry the rest of the game that I feel underutilized (flying frame, poison, cryogenic plant etc)


## Core Drill

Massive drill that can be placed anywhere (not on ore patch). Balance should be either very costly or can only place 1 per surface (akin to cargo landing pad).

Use the giant mining drill asset & sound from the AncientDrill mod (itself from Hurricane asset). This one is buggy but still quite lovely.

Current planned features:
- [x] Placeable on non-ore patch (taken from UberDrill logic, actually is an assembler type thing).
- [x] Use different recipes on each surface (have a `Super` version that can give Nauvis reason to not have to leave).
- [ ] Unplacable in space, landfill, foundation etc.
- [x] Affected by mining prod (not necessary?)
- [x] Limited to 1 per surface (look somewhat jank atm)
- [ ] Visual & Animation fix (pipes doesn't connect correctly, still jank if it doesn't run in proper loop)

Available in the `CoreDrill` folder.

## Quantum Lab

Biolab-equivalent, ideally available after Aquilo (SA) or very late game (base). To balance, this should also get limited to 1.
If SA, this should be only available in space and on 1 space platform; so there is incentive to build a single personal ship to house this one.

Current plan:
- [ ] Copy stat from biolab.
- [ ] Placement restriction for either mode
- [ ] Graphic (Likely the `Quantum Stabilizer` visual)

## Custom Assembler

2 idea atm

1. Specialist building that can craft all planet specific `structure` (can't do belts or stack inserters etc). This can use the `Quantum Lab` visual, owning to the fact it has that coil-looking thing that can sorta pretend to be an environment replacement. Maybe do ALL things that can require planet-specific instead?
2. Engine/Drill/Robot specialist, not sure what's the use with a same name mod already exist & no real use of this branch in vanilla. This likely will use the `Gravity Assembler` visual.

Can be restricted to space, but that's an old trick. No further plan until decision

## Greenhouse

Ideally allow growing algae/fungi that result in bioflux, because screw Gleba. The recipe should consume a boatload of wood to justify the use of agri towers on Nauvis.

Consider if there should be a wood producing recipe as well to be used on Vulcanus, so carbon production there can be offloaded to this in small amount.

## Inspector-based machine

Idea is to use the `Photometric Lab` visual for this. Two ideas so far:
- [Harder] Completely overturn the quality mechanism. In this idea, all items start on `uninspected` state and quality module shouldn't work. The machine will then allow inspecting the item to output all other actual quality. To make it balanced (no reason whatsoever to not just always run everything through the lab), should have losses or broken quality so things like science packs will just end up with roughly the same output average.
    - Above probs don't work as-is, considering there is no incentive for inspecting late (inspecting & get legendary material early + productivity = a lot more intermediates)
- [Easier] Just make a custom crafter to mass craft science packs in bulk.


# Scripting

Inevitably this has some helper in python:
- `compile.py`: Select one of the available mod and run to compile to ZIP\_STORED. If minor/major changes had been made, use `-c` 1/2/3 to indicate.
- `image_blender.py`: Create recipe image using base one. Make sure to set up the `input_folder` via the `config` mode toward all the location that contains icon (`{mod_name}/graphics/icons`). Allow up to 4 secondary icons around a primary one.
