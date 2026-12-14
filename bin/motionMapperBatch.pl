#motionMapperBatch.pl
use strict;

if (($#ARGV < 1) || ($#ARGV > 2))
{
	print "\Processes all .smd files in a folder using motionmapper.\n\n";
	print "usage:\nmotionMapperBatch.pl <input directory> <target .smd file> <output directory>\n\n";
	print "<input directory> - full path to the source folder\n";
	print "<target .smd file> - the target .smd file (if full path is not given, current directory is used)\n";
	print "<output directory> - path to the folder where mapped files will be saved (if left blank, current directory will be used)\n";
	exit;
}

my $inDir = $ARGV[0];
my $targetSmd = $ARGV[1];
my $outDir;

# if only two arguments are passed, set $outDir to . for motionmapper
if ($#ARGV == 1)
{
	$outDir = ".";
}
else
{
	$outDir = $ARGV[2];
}

&processSmd($inDir, $targetSmd, $outDir);

#####################################################################################################################

sub processSmd()
{
	my $inputDir  = $_[0];
	my $targetSmd = $_[1];
	my $outputDir = $_[2];

	# motionmapper needs full pathnames to work properly, so check $targetSmd against the current working directory
	# if the current working directory is not part of the path that was passed in, add it to the front of $targetSmd
	use File::Spec;
	my $currentDir = File::Spec->rel2abs(File::Spec->curdir());
	if ((-e "$currentDir\\$targetSmd") && (-e $targetSmd))
	{
		$targetSmd = "$currentDir\\$targetSmd";
	}

	# check $targetSmd again
	(-e $targetSmd)
	or die "Target .smd file does not exist:\n\t$targetSmd\n";

	# open the target directory and call motionmapper for each .smd
	opendir(DIR, $inputDir)
	or die "Input directory does not esist:\n\t$inputDir";  

	# should we create the output directory if it doesn't exist?
	(-e $outputDir)
	or die "Output directory does not esist:\n\t$inputDir";

	while (my $entry = readdir(DIR))
	{      
		# if the entry is a directory, or is not a .smd file, skip it
		if (((-d "$inputDir\\$entry") == "file") && ($entry =~ /.+\.smd$/))
		{
			my $command = "motionmapper $inputDir\\$entry $targetSmd $outputDir\\$entry";
			system($command) == 0
			or die "system $command failed: $?";
		}
	}
	closedir(DIR);
}
