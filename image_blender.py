import os
from PIL import Image

DEFAULT_SECONDARY_ORDER = [(0, 0), (32, 0), (0, 32), (32, 32)]
RIGHT_SECONDARY_ORDER = [(32, 0), (0, 0), (32, 32), (0, 32)]

def merge_icons(
        primary_path, secondary_path, output_path,
        primary_scale=0.8, secondary_scale=0.5,
        primary_align_bottom=None, primary_on_top=True, secondary_right=True,
        debug_view: bool=False
    ):

    # if primary_align_bottom not specified, autoalign (True if <=2 and False otherwise)
    if primary_align_bottom is None:
        primary_align_bottom = len(secondary_path) <= 2

    primary = Image.open(primary_path).crop((0, 0, 64, 64))
    primary_scaled = primary.resize((int(64 * primary_scale), int(64 * primary_scale)), Image.LANCZOS)

    base = Image.new("RGBA", (64, 64), (0, 0, 0, 0))
    
    if not primary_on_top:
        base_x = (64 - primary_scaled.width) // 2
        base_y = (64 - primary_scaled.height) // 2 if not primary_align_bottom else (64 - primary_scaled.height)
        base.paste(primary_scaled, (base_x, base_y), primary_scaled)

    if isinstance(secondary_path, (list, tuple)):
        for path, pos in zip(secondary_path, RIGHT_SECONDARY_ORDER if secondary_right else DEFAULT_SECONDARY_ORDER):
            secondary = Image.open(path).crop((0, 0, 64, 64))
            secondary_scaled = secondary.resize((int(64 * secondary_scale), int(64 * secondary_scale)), Image.LANCZOS)
            base.paste(secondary_scaled, pos, secondary_scaled)
    else:
        secondary = Image.open(secondary_path).crop((0, 0, 64, 64))
        secondary_scaled = secondary.resize((int(64 * secondary_scale), int(64 * secondary_scale)), Image.LANCZOS)
        base.paste(secondary_scaled, RIGHT_SECONDARY_ORDER[0] if secondary_right else DEFAULT_SECONDARY_ORDER[0], secondary_scaled)

    if primary_on_top:
        base_x = (64 - primary_scaled.width) // 2
        base_y = (64 - primary_scaled.height) // 2 if not primary_align_bottom else (64 - primary_scaled.height)
        base.paste(primary_scaled, (base_x, base_y), primary_scaled)

    mipmap = Image.new("RGBA", (120, 64), (0, 0, 0, 0))
    mipmap.paste(base, (0, 0))
    current_position = 64
    for size in [32, 16, 8]:
        layer = base.resize((size, size), Image.LANCZOS)
        mipmap.paste(layer, (current_position, 0), layer)
        current_position += size

    mipmap.save(output_path)
    if debug_view:
        base.save(output_path.replace(".png", "_64x64.png"))

### CONFIG subparsers
import argparse
import json
from pathlib import Path

def setup_config_parser(parser, subparsers=None):
    if not subparsers:
        subparsers = parser.add_subparsers(dest="command", required=True)
    config_parser = subparsers.add_parser("config", help="Configure input and output folders.")
    config_parser.add_argument("-p", "--path", type=str, nargs="+", help="List of input folders to search for images.")
    config_parser.add_argument("-o", "--output", type=str, default=None, help="Default output folder (default: 'output').")
    return parser, subparsers

# config path is fixed unless said otherwise
config_dir = Path("./prototype")
config_dir.mkdir(exist_ok=True)
config_path = config_dir / "config.json"

def save_config(input_folders, output_folder):
    config = {"input_folders": input_folders, "output_folder": output_folder}
    with open(config_path, "w") as f:
        json.dump(config, f, indent=4)
    print(f"Configuration saved to {config_path}")

def load_config():
    if os.path.isfile(config_path):
        with open(config_path, "r") as f:
            return json.load(f)
    return {}

### BLEND (main) parser

def setup_blend_parser(parser, subparsers=None):
    if not subparsers:
        subparsers = parser.add_subparsers(dest="command", required=True)

    blend_parser = subparsers.add_parser("blend", help="Perform image blending.")
    blend_parser.add_argument("primary_path", type=str, help="Path to the primary icon.")
    blend_parser.add_argument("secondary_path", type=str, nargs="+", help="Path(s) to the secondary icon(s).")
    blend_parser.add_argument("-o", "--output_path", type=str, default="output.png", help="Path to save the output mipmap. Default \"output.png\".")
    blend_parser.add_argument("--primary_scale", type=float, default=0.8, help="Scale for the primary icon (default: 0.8).")
    blend_parser.add_argument("--secondary_scale", type=float, default=0.5, help="Scale for the secondary icon(s) (default: 0.5).")
    blend_parser.add_argument("--secondary_right", action="store_true", help="Position secondary icons to the right.")
    blend_parser.add_argument("--primary_to_bottom", action="store_true", help="Render the primary icon to bottom.")
    blend_parser.add_argument("--debug_view", action="store_true", help="Render extra 64x64 base")
    return parser, subparsers

def get_path(paths: list, folders=None, strict=False) -> list:
    # check input for 1st match in the folders. Return None if nothing found. Always include local folder 
    # if not strict, use os walk instead
    if folders:
        checks = folders + ["."]
    else:
        checks = ["."]
    converted = []
    for p in paths:
        if p.startswith("/") or p[1] == ":":
            # either UNIX absolute or Window drive letter
            if os.path.isfile(p):
                converted.append(p)
            else:
                print("Does not found absolute path", p)
                converted.append(None)
        else:
            # relative, attempt to join and check. This permit .png auto-add 
            if "." not in p:
                p = p + ".png"
            if strict:
                # strict mode only check for immediate child
                valid = next((os.path.join(f, p) for f in checks if os.path.isfile(os.path.join(f, p))), None)
            else:
                # non-strict use os.walk 
                filename = os.path.basename(p)
                valid = next((os.path.join(root, file) 
                              for folder in folders
                              for root, _, files in os.walk(folder) 
                              for file in files if file == filename), None)

            if not valid:
                print("Does not found path in any of the folder", p, folders)
            else:
                print("Found path", valid, "for", p)
            converted.append(valid)
    return converted


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Merge icons into a mipmap with customizable properties.")
    parser, subparsers = setup_config_parser(parser)
    parser, subparsers = setup_blend_parser(parser, subparsers)

    args = parser.parse_args()
    
    if args.command == "blend":
        config = load_config()
        # input
        input_paths = get_path([args.primary_path] + args.secondary_path, config.get("input_folders", None))
        assert all(input_paths), "One of the input path does not exist, check detail."
        primary_path = input_paths[0]
        secondary_paths = input_paths[1:]
        output_path = args.output_path if not config.get("output_folder", None) else os.path.join(config["output_folder"], args.output_path)
        if "." not in output_path:
            output_path = output_path + ".png"
        merge_icons(primary_path, secondary_paths, output_path, primary_scale=args.primary_scale, secondary_scale=args.secondary_scale, secondary_right=args.secondary_right, primary_on_top=not args.primary_to_bottom, debug_view=args.debug_view)
    elif args.command == "config":
        save_config(args.path, args.output)
