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

Use the giant mining drill asset & sound from the AncientDrill mod (itself from Hurricane asset)

Current planned features:
- [x] Placeable on non-ore patch (taken from UberDrill logic, actually is an assembler type thing).
- [x] Use different recipes on each surface (have a `Super` version that can give Nauvis reason to not have to leave).
- [ ] Unplacable in space, landfill, foundation etc.
- [ ] Affected by mining prod (not necessary?)
- [ ] Limited to 1 per surface 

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

1. Specialist building that can craft all planet specific `structure` (can't do belts or stack inserters etc).
2. Engine/Drill/Robot specialist, not sure what's the use with a same name mod already exist & no real use of this branch in vanilla.

Can be restricted to space, but that's an old trick. No further plan until decision

## Greenhouse

Ideally allow growing algae/fungi that result in bioflux, because screw Gleba. The recipe should consume a boatload of wood to justify the use of agri towers on Nauvis.

Consider if there should be a wood producing recipe as well to be used on Vulcanus, so carbon production there can be offloaded to this in small amount.
