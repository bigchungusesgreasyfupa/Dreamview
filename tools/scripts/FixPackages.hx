import sys.FileSystem as FS;
import sys.io.File;

using StringTools;

/** Tool to fix Haxe package names in the source directory. **/
class FixPackages
{
    static var files = [];  
    static var srcPath:String = "";
    
    static public function main():Void
    {
        srcPath = '${Sys.getCwd()}/source';
        
        files = findHxFiles(srcPath);
        
        // newline thingy
        final delim = ~/(\r\n|\n|\r)/g;
        
        for (i => file in files)
        {
            Sys.println('[ ${Math.floor((i/files.length) * 100)}% ] - $file');
            
            final fileDir = '$srcPath/${file}';
            final contentStr = File.getContent(fileDir);
            
            var content = delim.split(contentStr);

            for (lineNum => line in content)
            {
                if (line.startsWith("package")) {
                    final name = file.substr(file.lastIndexOf("/") + 1);
                    var pkgName = file.replace("/", ".").replace(name, "");
                    pkgName = pkgName.substr(0, pkgName.length - 1);
                    
                    final lineStr = 'package${pkgName != "" ? ' $pkgName' : ""};';
                                        
                    File.saveContent(fileDir, contentStr.replace(line, lineStr));
                    
                    break;
                }
            }
        }        
    }
    
    static public function findHxFiles(path:String):Array<String>
    {
        var _files = [];
        
        final dir = FS.readDirectory(path);
        
        for (entry in dir)
        {
            final entryPath = '$path/$entry';
            
            if (FS.isDirectory(entryPath)) {
                final hxFiles = findHxFiles(entryPath);
                
                for (file in hxFiles)
                {
                    _files.push('${entry.substr(-srcPath.length)}/$file');
                }
            } else {
                // bro its a file
                _files.push(entry);
            }
        }
        
        return _files;
    }
}