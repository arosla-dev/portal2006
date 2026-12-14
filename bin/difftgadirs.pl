# assumes that the same files exist in both dirs.
use strict;

sub PrintHTMLHeader
{
	print "<HTML>\n";
	print "<HEAD>\n";
	print "<TITLE>tga diff</TITLE>\n";
	print "</HEAD>\n";
}

sub PrintHTMLFooter
{
	print "</HTML>\n";
}

if( scalar( @ARGV ) != 4 )
{
	die "Usage: difftgadirs.pl leftdir rightdir bindir targetdir\n";
}

my $leftdir = shift;
my $rightdir = shift;
my $bindir = shift;
my $targetdir = shift;

$leftdir =~ s/\\$//;
$leftdir = $leftdir . "\\";
$rightdir =~ s/\\$//;
$rightdir = $rightdir . "\\";
$targetdir =~ s/\\$//;
$targetdir = $targetdir . "\\";

print STDERR "\$leftdir = $leftdir\n";
print STDERR "\$rightdir = $rightdir\n";
print STDERR "\$bindir = $bindir\n";
print STDERR "\$targetdir = $targetdir\n";

my @leftdirlist = `dir /s /b $leftdir`;

#print @leftdirlist;

&PrintHTMLHeader();

my $file;
foreach $file( @leftdirlist )
{
	my $match = $leftdir;
	$match =~ s/\\/\\\\/gi;
	$file =~ s/$match//gi;
	$file =~ s/\n//;

	# convert each file from tga to jpeg so that we can see them in the web browser.
	my $leftsrcfile = "$leftdir" . "$file";
	my $rightsrcfile = "$rightdir" . "$file";

	my $psnroutput = `psnr $leftsrcfile $rightsrcfile`;
	$psnroutput =~ m/MSE=\s*(\S+)\s*PSNR/ || die;
	my $meanSquareError = $1;
	print STDERR "$file MSE: $meanSquareError\n";
#	print STDERR $psnroutput . "\n";
#	print STDERR $meanSquareError . "\n";
	next if $meanSquareError < 0.15;

	my $leftdstfile = "$targetdir" . "left" . $file;
	$leftdstfile =~ s/\.tga/\.jpg/gi;
	my $cmd = "$bindir\\cjpeg -quality 100 \"$leftsrcfile\" \"$leftdstfile\"";
	print STDERR $cmd . "\n";
#	system $cmd;

	my $rightdstfile = "$targetdir" . "right" . $file;
	$rightdstfile =~ s/\.tga/\.jpg/gi;
	my $cmd = "$bindir\\cjpeg -quality 100 \"$rightsrcfile\" \"$rightdstfile\"";
	print STDERR $cmd . "\n";
#	system $cmd;

	print "<table>\n";
	print "<tr>\n"; 
	print "<td>\n"; 
	print "<img src=\"$leftdstfile\"></img>\n";
	print "</td>\n"; 
	print "<td>\n"; 
	print "<img src=\"$rightdstfile\"></img>\n";
	print "</td>\n"; 
	print "</tr>\n"; 
	print "</table>\n";
}

&PrintHTMLFooter();