"""Used to compile the mods """

from datetime import datetime
import os, io
import zipfile

import logging
logger = logging.getLogger()

SEPARATOR = "-" * 20
CHANGE_FORMAT = """
Version: {version}
Date: {date}
  {message}
"""

def edit_changelog(path: str, change_desc: str, version: str):
    """Get and edit the changelog for the mod for the specific version. If the entry is found, edit it; if not create new.
    If new, the data will always be appended on top. TODO consider if want to trim past 20 changes or so."""
    logger.debug(f"Updating changelog at {path} with {version}: {change_desc}")
    if os.path.isfile(path):
        with io.open(path, "r") as old:
            old_data = old.read()
        changes = old_data.split(SEPARATOR) if SEPARATOR in old_data else [old_data]
    else:
        changes = []
    new_change = CHANGE_FORMAT.format(version=version, date=datetime.now().strftime("%d %b %Y"), message=change_desc)

    # only check for latest version very crudely
    if len(changes) and version in changes[0]:
        logger.info(f"Found old data for {version}, this is replaced.")
        logger.debug(changes[0].strip())
        changes[0] = new_change 
    else:
        changes.insert(0, new_change)
    # put back into file
    true_separator = "\n" + SEPARATOR + "\n"
    new_data = true_separator.join((c.strip() for c in changes))
    with io.open(path, "w") as new:
        new.write(new_data)



def zip_folder_store_mode(folder_path, output_zip_path):
    # Create a ZipFile object in write mode with ZIP_STORED (Store mode)
    # this is a bit different in that it places the whole folder inside (so CoreDrill/info.json -> CoreDrill_0.1.2/CoreDrill/info.json etc.
    with zipfile.ZipFile(output_zip_path, 'w', compression=zipfile.ZIP_STORED) as zipf:
        # Walk through the folder directory
        for root, dirs, files in os.walk(folder_path):
            for file in files:
                file_path = os.path.join(root, file)
                # arcname prevents the full local directory structure from being stored
                arcname = os.path.join(folder_path, os.path.relpath(file_path, start=folder_path)) # can be better with . instead ?
                zipf.write(file_path, arcname=arcname)
    return output_zip_path
                

MODS = ["CoreDrill", "AlternateRecipes", "RadioStation", "ModelVisualTest", "Greenhouse", "SpaceLab"]

if __name__ == "__main__":
    import argparse, json, io
    parser = argparse.ArgumentParser(prog="Factorio Zipper", description="Zipping factorio mods on this level.")
    parser.add_argument("-m", "--mod", type=str, choices=MODS + ["all"], default="all", help="Mod to zip; can use `all` to zip everything.")
    parser.add_argument("-c", "--increment", type=int, default=0, help="Increment the version number before zipping. 3-2-1 is for {version}.{major_revision}.{minor_revision} format.")
    parser.add_argument("-l", "--changelog", type=str, nargs="+", default=None, help="Put in the changelog message for the current version. If used with -c, this write the log on the changed version.")
    parser.add_argument("-o", "--extra_output_path", type=str, default=None, help="If specified, also put a copy of the mod at this folder.")
    parser.add_argument("-r", "--extra_output_path_clear", action="store_true", help="Set to clear previous version of the mod from the {extra_output_path}.")
    args = parser.parse_args()

    logging.basicConfig(level=logging.INFO)
    if args.mod == "all":
        raise NotImplementedError("ALL mode not yet built.")
    mod_folder = args.mod 
    with io.open(os.path.join(mod_folder, "info.json"), "r", encoding="utf-8") as infofile:
        info = json.load(infofile)
    version = info["version"]
    if args.increment:
        split_version = [int(n) for n in version.split(".")][::-1] # split to minor/major/ver 
        split_version[args.increment-1] += 1 # increment version by 1 and everything below reset to 0 eg 1.2.13 with C2 -> 1.3.0
        for i in range(args.increment-1):
            split_version[i] = 0
        new_version = ".".join( [str(v) for v in split_version[::-1]] )
        logger.info(f"Increment specified for value {args.increment}, package raised from {version} -> {new_version}")
        info["version"] = version = new_version
        # update with the new version number
        with io.open(os.path.join(mod_folder, "info.json"), "w", encoding="utf-8") as infofile:
            json.dump(info, infofile, indent=2)
    if args.changelog:
        # rejoin the changelog since it's nargs; this will allow typing up plaintext. This support \n to endline
        if isinstance(args.changelog, list):
          changelog_str = " ".join(args.changelog)
        else:
          changelog_str = str(args.changelog)
        changelog_str = changelog_str.replace("\\n", "\n")
        changelog_path = os.path.join(mod_folder, "changelog.txt")
        edit_changelog(changelog_path, changelog_str, version)

    # store the file in build folder
    mod_file = f"{mod_folder}_{version}.zip"
    true_mod_file = zip_folder_store_mode(mod_folder, os.path.join("build", mod_file))
    if args.extra_output_path:
        # remove any old file
        if args.extra_output_path_clear:
          for f in os.listdir(args.extra_output_path):
            if f.startswith(mod_folder):
              logger.warning(f"Found same-mod file {f}, this will be removed.")
              os.remove(os.path.join(args.extra_output_path, f))
        import shutil
        extra_output_path = os.path.join(args.extra_output_path, mod_file)
        shutil.copyfile(true_mod_file, extra_output_path)
        logger.info(f"Copied {true_mod_file} to {extra_output_path}")
    logger.info("Finished.")
