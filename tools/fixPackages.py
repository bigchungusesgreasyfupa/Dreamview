from pathlib import Path
import os
import subprocess

src = Path("source")

def main():
    # clearing the terminal before running because of my ocd lol -Bug
    subprocess.run('cls' if os.name == 'nt' else 'clear', shell=True)

    files = find_hx_files(src)

    for path in files:
        with open(files[1], "r") as file:
            content = file.read()

            package_line = content.find("package")

    #        print(content)

    for _path in files:
        path = str(_path)
        pkg_name = path.removeprefix(f"{src.name}\\") \
            .replace("\\", "/") \
            .removesuffix(f"/{_path.name}") \

        print(pkg_name)
        #print(str(_path.with_suffix("")).removeprefix(src.name).strip("\\").replace("\\", "/").removesuffix(_path.name))

def find_hx_files(dir: Path):
    """ Loops through a given directory and its subdirectories to find Haxe files. """

    files = []
    
    for entry in dir.iterdir():
        if entry.is_dir():
            for file in find_hx_files(entry):
                files.append(file)
        if entry.is_file() and entry.name.endswith(".hx"):
            files.append(entry)

    return files

if __name__ == "__main__":
    main()