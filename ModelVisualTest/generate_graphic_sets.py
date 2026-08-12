"""Script to generate graphic sets for all items. Should put at prototypes/automated_sets.lua to be then referred by items/recipes."""

import os, json, math, io
from PIL import Image

from typing import Tuple, List, Union, Optional, Any

target_lua_file = "prototypes/automated_sets.lua"

graphic_folder = "graphics"

# each should be a valid icon
valid_items = [f for f in os.listdir(graphic_folder) if os.path.isdir(os.path.join(graphic_folder, f))]
print(valid_items)

"""First phase - raw data parse"""

# for each of them, try to find width, height & all graphical elements
SEARCH_KEY = {
  "base": "animation", # base working animation. Used to calculate height, width and frame automatically.
  "effect": "emission", # glow effect. Can be multiple.
  "color": "color", # colorable tints.
  "frozen": "frozen", # frozen form, can be used if available,
  "shadow": "shadow", # shadow 
  "icon": "icon", # can have icon/icon-big variant
}

def parse_properties(folder, item: str=None, expected_col: int=8, expected_row: int=8,
                     override_height: int=None, overide_frame_count: int=None) -> dict:
  """Main parsing function. Allow overriding as we go."""
  # go into the folder and find all files valid on the search key 
  image_files = [os.path.join(root, f) for root, _, files in os.walk(folder) for f in files if f.endswith(".png")]
  sorted_files = {
      key: [f for f in image_files if searcher in f]
      for key, searcher in SEARCH_KEY.items()
  }
  # start with the base file to try to determine animation
  base_files = sorted_files["base"]
  # retrieve width/height of 1st image 
  width, height = Image.open(base_files[0]).size
  base_width = width // expected_col # pretty universal; except the research-center thing which is in row 10. WTF?
  if len(base_files) > 1:
    # multiple sheet => 1st sheet is 8x8
    base_height = height // expected_row
    # assume all sheets are filled. ~~TODO allow overriding with custom (eg some with 60 instead of 64 & 100 instead of 104)~~ see the logic below
    _, second_height = Image.open(base_files[1]).size 
    frame_count = expected_row * (expected_col + second_height // base_height)
  else:
    # single sheet => try to get best of 6-7-8
    valid_divisor = [v for v in [6, 7, 8] if height % v == 0]
    if override_height:
      print(f"{item}: override_height specified: {override_height}")
      base_height = override_height
      frame_count = (height // base_height) * expected_col
    elif len(valid_divisor) == 1:
      row = valid_divisor[0]
      base_height = height // row 
      frame_count = expected_col * row
    else:
      valid_base_height = [height // v for v in valid_divisor]
      print(f"{item}: Unknown best {valid_base_height} for {height}, should choose.")
      base_height = height // valid_divisor[0] # since this is biggest; swap back later.
      frame_count = (height // base_height) * expected_col

  # consider the last sheet; cut out the last cell and if they are empty, reduce the frame_count by 4 
  last_base = Image.open(base_files[-1])
  lwidth, lheight = last_base.size
  last_iter_frame = last_base.crop((lwidth-base_width, lheight-base_height, lwidth, lheight))
  if overide_frame_count:
    print(f"{item}: frame count is overriden as {overide_frame_count} (parsed {frame_count}) ")
    frame_count = overide_frame_count
  elif all(a == 0 for a in last_iter_frame.getdata()):
    print(f"{item}: last frame empty, the frame_count should be reduced from {frame_count}.")
    frame_count -=4

  return {"width": base_width, "height": base_height, "frame_count": frame_count, **sorted_files}

def show_catalog(properties):
  """Helper to show and debug. This allow creation of overrides dict to adjust properties below."""
  # create and show the current cropables.
  max_width = max(p["width"] or 0 for p in properties.values())
  max_height = max(p["height"] or 0 for p in properties.values())
  display_size = int(math.sqrt(len(properties))+1)
  print(max_width, max_height, display_size)
  
  # create a catalog image 
  catalog = Image.new("RGB", (max_width*display_size, max_height*display_size), "white") 
  for i, prop in enumerate(properties.values()):
    row = i // display_size
    col = i % display_size 
    x, y = row * max_height, col * max_width
    # open the image 
    entity_image = Image.open(prop["base"][0]).crop((0, 0, prop["width"], prop["height"]))
    catalog.paste(entity_image, (x, y))
  catalog.show()


# custom override
overrides = {
    "arc-furnace": dict(overide_frame_count=50),
    "scrubber": dict(expected_col=10),
    "research-center": dict(expected_col=10),
    "atom-forge": dict(expected_col=10, override_height=480),
    "gravity-assembler": dict(expected_col=10, expected_row=10, override_height=320),
}

# parse the items 1st pass
properties = {}
for item in valid_items:
  test_folder = os.path.join(graphic_folder, item)
  properties[item] = parse_properties(test_folder, item=item, **overrides.get(item, {}))
  # print(item, "\t:", properties[item])
# show_catalog(properties)



"""Second phase - reorganize other elements."""

TINT_ORDERS = ["primary", "secondary", "tertiary", "quarternary"]
def form_graphic_set(props: dict, item: str=None) -> dict:
  """Consult the base ops to form relevant data.
  Graphic sets will construct in 'animation' (shadow + base), ~~'working_visualisations' (effect + color)~~ 'effect' and 'color' to separate into sub-items in 'working_visualisations', 'frozen-patch' (frozen)"""
  base_images = props["base"]
  graphics_set_base = dict(props)
  # reset to ensure clean transition from props
  graphics_set_base.update(shadow=None, frozen_patch=None, base=None, effect=[], color=[])
  # shadow is ALWAYS one-liner
  if props["shadow"]:
    # raise a warning if this doesnt exist 
    graphics_set_base["shadow"] = props["shadow"][0]
  else:
    print(f"{item}: shadow graphic missing. Props: {props}")

  if len(base_images) == 1:
    # single animation sheet (<=64), all other animation-based signature is singular.
    
    # if has frozen graphic, add it in 
    if props["frozen"]:
      graphics_set_base["frozen_patch"] = props["frozen"][0]

    # animation section
    # always have base animation
    graphics_set_base["base"] = base_images[0]
  
    # working_visualisations section. 
    # always have default emission type
    graphics_set_base["effect"].extend(props["effect"])
    if props["color"]:
      # color is optional; and if this happen, tinting should be straightforward after sorting
      graphics_set_base["color"].extend({"data": cf, "tint": tint} for cf, tint in zip(sorted(props["color"]), TINT_ORDERS))
    #print(f"Converted 1-sheet, data for item {item}:\n {json.dumps(graphics_set_base, indent=2)}")
  else:
    # print(f"Unimplemented, data for item {item}:\n {json.dumps(props, indent=2)}")
    # for now we only have 2-sheet and they are always marked properly with -1 & -2 

    # always have base animation in this form
    graphics_set_base["base"] = base_images

    # working_visualisations section. 
    # ensure all items are organized on same-prefix principles & match the user demand
    prefixes = {}
    for ip in props["effect"]:
      prefix = ip[:-6] # "-1.png" etc
      group = prefixes[prefix] = prefixes.get(prefix, [])
      group.append(ip)
    assert all(len(g) == len(base_images) for g in prefixes.values()), f"Failed to group with {base_images} [=] {prefixes} (effect phase)"
    graphics_set_base["effect"].extend(prefixes.values())
    prefixes.clear()

    for ip in props["color"]:
      prefix = ip[:-6] # "-1.png" etc
      group = prefixes[prefix] = prefixes.get(prefix, [])
      group.append(ip)
    assert all(len(g) == len(base_images) for g in prefixes.values()), f"Failed to group with {base_images} [=] {prefixes} (color phase)"
    graphics_set_base["color"].extend([{"data": g, "tint": tint } for g, tint in zip(sorted(prefixes.values()), TINT_ORDERS)])

  return graphics_set_base

# sheet (animation object stripes/filename. Put into sheet_string above
SHEET_SINGULAR_TEMPLATE = """filename = {sheet}, 
  line_length = {col},
  lines_per_file = {row},
"""
SHEET_MULTIPLE_TEMPLATE = """stripes = {{
{{
  filename = {sheet_1},
  width_in_frames = {col},
  height_in_frames = {row1},
}}, {{
  filename = {sheet_2},
  width_in_frames = {col},
  height_in_frames = {row2},
}}
}}"""

# shadow. Always one image with its own width-height

SHADOW_TEMPLATE = """{{
  filename = {sheet},
  priority = "high",
  width = {width},
  height = {height},
  frame_count = 1,
  repeat_count = {frame_count},
  animation_speed = {prefix}animation_speed,
  draw_as_shadow = true,
  scale = {prefix}scale
}}"""

# animation (base) template. width/height here are frame level
ANIMATION_TEMPLATE = """{{
  priority = "high",
  width = {width},
  height = {height},
  frame_count = {frame_count},
  animation_speed = {prefix}animation_speed,
  scale = {prefix}scale,
  blend_mode = "normal",
  {sheet_string}
}}"""

# effect (aka emission) template. Glow + additive on top of base animation
EFFECT_TEMPLATE = """{{
  priority = "high",
  width = {width},
  height = {height},
  frame_count = {frame_count},
  animation_speed = {prefix}animation_speed,
  scale = {prefix}scale,
  draw_as_glow = true,
  blend_mode = "additive",
  {sheet_string}
}}"""

# color; intended to be tinted & not glowing, thus it should be normal to allow overriding
COLOR_TEMPLATE = """{{
  priority = "high",
  width = {width},
  height = {height},
  frame_count = {frame_count},
  animation_speed = {prefix}animation_speed,
  scale = {prefix}scale,
  {sheet_string}
}}"""

def filepath_to_modpath(filepath: str, mod_name="mod_name"):
  """Convert filepath (whatever.png) to mod path (mod_name ... "whatever" ).
  This expect `mod_name` variable to exist."""
  assert filepath.endswith(".png"), filepath 
  modpath = filepath.replace("\\", "/") # Somehow I'm crazy
  if not modpath.startswith("/"):
    modpath = "/" + modpath
  return f"mod_name..\"{modpath}\""

def get_rowcol(filepath: str, width: int, height: int) -> Tuple[int, int]:
  """Get (row, col) tuple from the filepath. Kinda wasteful but eh."""
  try:
    iw, ih = Image.open(filepath).size 
  except AttributeError as e:
    print(sys.exc_info())
    raise e
  return ih // height , iw // width

def convert_to_animation(filepaths: Union[str, List[str]], template: str, width: int=None, height: int=None, **properties) -> str:
  """Helper to convert properties + filepaths into a lua table object equivalent to one animation."""
  if isinstance(filepaths, str):
    # 1-sheet variant, use the templates accordingly with line_length specified
    row, col = get_rowcol(filepaths, width, height)
    sheet_string = SHEET_SINGULAR_TEMPLATE.format(sheet=filepath_to_modpath(filepaths), col=col, row=row)
  else:
    # 2-sheet variant, calculate its row/col solution 
    f1, f2 = filepaths 
    row1, col1 = get_rowcol(f1, width, height)
    row2, col2 = get_rowcol(f2, width, height)
    assert col1 == col2, f"Mismatch: {f1} != {f2}"
    sheet_string = SHEET_MULTIPLE_TEMPLATE.format(sheet_1=filepath_to_modpath(f1), sheet_2=filepath_to_modpath(f2), row1=row1, row2=row2, col=col1)
  animation_data = template.format(sheet_string=sheet_string, width=width, height=height, **properties)
  return animation_data


def format_graphics_set_lua(graphics_set_base: dict) -> str:
  """Convert into lua-compatible string to be dumped into automated_sets as planned.
  These should be part of a localized group to allow item/entity/recipes to reach them for use.
  This expect {prefix}animation_speed & {prefix}scale as local variables to use; thus their declaration should be before this. Use "" for now
  """
  animation = []
  frame_count = graphics_set_base["frame_count"]
  base_width, base_height = graphics_set_base["width"], graphics_set_base["height"]

  if graphics_set_base["shadow"]:
    filepath = graphics_set_base["shadow"]
    # print(filepath)
    width, height = Image.open(filepath).size 
    shadow_data = SHADOW_TEMPLATE.format(sheet=filepath_to_modpath(filepath), width=width, height=height, frame_count=frame_count, prefix="")
    animation.append(shadow_data)

  animation_data = convert_to_animation(graphics_set_base["base"], ANIMATION_TEMPLATE, width=base_width, height=base_height, frame_count=frame_count, prefix="")
  animation.append(animation_data)

  # join together as animation object; use python2 parser to keep bracket thing
  animation_str = "animation = { layers = { %s } }" % ", ".join(animation)

  # emissions are similarly layered
  working_visualisations = []
  effects = []

  for group in graphics_set_base["effect"]:
    group_data = convert_to_animation(group, EFFECT_TEMPLATE, width=base_width, height=base_height, frame_count=frame_count, prefix="")
    effects.append(group_data)
  
  # if effect is available, append it with fade-able
  if effects:
    effect_str = ",".join(effects)
    working_visualisations.append("""{
        secondary_draw_order = 127,
        fadeout = true,
        sync_fadeout = true,
        always_draw = true,
        animation = { layers = { %s } }
}""" % effect_str )

  # if colors is available, put it with lower draw order & separate tint on each piece
  for group in graphics_set_base["color"]:
    group_data = convert_to_animation(group["data"], COLOR_TEMPLATE, width=base_width, height=base_height, frame_count=frame_count, prefix="")
    separate_visual = """{
        secondary_draw_order = 126,
        always_draw = true,
        apply_recipe_tint = "%s",
        animation = %s
    }""" % (group['tint'], group_data)
    working_visualisations.append( separate_visual )


  # after everything, join into the visualization str 
  if working_visualisations:
    visualization_str = "working_visualisations = { %s }" % ", ".join(working_visualisations)
  else:
    print("Failed to construct visualization; this will fail further testings.")

  graphics_set_str = "{ %s, %s }" % (animation_str, visualization_str)
  return graphics_set_str

#for item, props in properties.items():
#  graphics_set_base = form_graphic_set(props, item=item)
#  print(f"{item}: {json.dumps(graphics_set_base, indent=2)}")
#
#  if item.startswith("s"): # test
#    lua_data = format_graphics_set_lua(graphics_set_base)
#    print(lua_data)



"""Third phase - put relevant variable and put into the automated_sets file."""

# icon for items

FILE_TEMPLATE_ICON = """
local mod_name = "__ModelVisualTest__"
local icons = {{ }};

---- AUTOGENERATED
{icons}
----\AUTOGENERATED

return icons
"""

# choice mode template. The data is put into the object returned by the module. Due to animation & scale being locked this is for viewing directly and/or select one + tweaking the values with it.


FILE_TEMPLATE_CHOICE = """
local animation_speed = 1.0
local scale = 0.5
local mod_name = "__ModelVisualTest__"

local graphics = {{ }};

----AUTOGENERATED
{graphics}
----\AUTOGENERATED

return graphics
"""

def build_autogenerated_lua(properties: dict):
  """Use above graphic sets and put them into FILE_TEMPLATE_CHOICE. This allow us to create a single entity switching between appropriate sets according to setting level. """
  all_available_sets = []
  all_icons = []
  for item, props in properties.items():
    graphics_set_base = form_graphic_set(props, item=item) 
    lua_data = format_graphics_set_lua(graphics_set_base)
    # use assignment to put them into table afterward.
    all_available_sets.append(f"graphics[\"{item}\"] = " + lua_data)
    # also list icons. TODO parse it in a separate function 
    big_icon = next((i for i in props["icon"] if "big" in i), None)
    normal_icon = next((i for i in props["icon"] if i != big_icon), None)
    if normal_icon:
      all_icons.append(f"icons[\"{item}\"] = {filepath_to_modpath(normal_icon)}")
    else:
      print(f"Cannot find icon for {item}")
  data = FILE_TEMPLATE_CHOICE.format(graphics="\n".join(all_available_sets))
  with io.open("prototypes/automated_sets.lua", "w", encoding="utf-8") as asf:
    asf.write(data)
  icon_data = FILE_TEMPLATE_ICON.format(icons="\n".join(all_icons))
  with io.open("prototypes/automated_icons.lua", "w", encoding="utf-8") as isf:
    isf.write(icon_data)

  print("Written autogenerated lua file.")

# need to ignore alloy-forge because sprite sheet is too big. Revisit it later.
# actually misread
# accepted = {k: v for k, v in properties.items() if k != "alloy-forge"}
accepted = properties

build_autogenerated_lua(accepted)
