@maps = `dir /b hl2\\maps\\d?_*.bsp`;
#print @maps;

unlink "hl2\\vidmemstats.txt";

foreach $map (@maps)
{
	$map =~ s/\n//;
	print $map . "\n";
	system "hl2 -nosound -heapsize 256000 -preload -console -tonconsole -dev -sw -width 1024 +map $map -dumpvidmemstats";
}
