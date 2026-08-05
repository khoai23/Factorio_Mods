"""Used to compile the mods """

import os
import zipfile

import logging
logger = logging.getLogger()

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
                

if __name__ == "__main__":
    import argparse, json, io
    parser = argparse.ArgumentParser(prog="Factorio Zipper", description="Zipping factorio mods on this level.")
    parser.add_argument("-m", "--mod", type=str, choices=["CoreDrill", "Greenhouse", "QuantumLab", "all"], default="all", help="Mod to zip; can use `all` to zip everything.")
    parser.add_argument("-c", "--increment", type=int, default=0, help="Increment the version number before zipping. 3-2-1 is for {version}.{major_revision}.{minor_revision} format.")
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
    # store the file again 
    mod_file = f"{mod_folder}_{version}.zip"
    zip_folder_store_mode(mod_folder, mod_file)
    logger.info("Finished.")
