from pathlib import Path

# OKAY THIS IS REALLY BADLY MADE I DONT USE PYTHON A LOT SO IM NOT THE BEST AT IT OKAY JSJDSKSJK -Bug

src = Path("source")

def main():
    files = find_hx_files(src)

    # loop through found files
    for path in files:
        # open file for reading and writing
        with open(path, "r+", encoding="utf-8") as file:
            while True:
                # save stream position
                pkg_pos = file.tell()
                
                line = file.readline()
                if line == "":
                    break
                
                if line.startswith("package"):
                    content = file.read()
                    file.seek(pkg_pos)

                    pkg_name = (" " + str(path).removeprefix(f"source\\") \
                        .replace("\\", "/") \
                        .removesuffix(f"/{path.name}") \
                        .replace("/", "."))

                    if pkg_name == f" {path.name}":
                        pkg_name = ""
                        
                    pkg_name = f"package{pkg_name};"

                    if line.strip() != pkg_name:
                        file.write(f"{pkg_name}\n{content}")
                        file.truncate()
                    
                    break
            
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