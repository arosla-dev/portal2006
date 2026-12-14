# vss command line is really stupid, so to get it to cat the file instead of running notepad, we rename
# cat.exe to notepad.exe in a subdir.
$file = shift;
chdir "hack";
#print STDERR $file . "\n";
@shit = `ss view $file`;
chdir "..";
print @shit;
