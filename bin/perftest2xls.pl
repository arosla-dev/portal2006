use strict;
use Win32::OLE;
use Win32::OLE::Const 'Microsoft Excel';
use Cwd;

die "Usage: perftest2xls.pl results.txt [results.xls]\n" if( scalar( @ARGV ) != 1 && scalar( @ARGV ) != 2 );

my $workingdir = getcwd;
$workingdir =~ s,/,\\,g;

#my $input = "$workingdir\\src_perf_tests.txt";
#my $xlfile ="$workingdir\\results.xls";

my $input = "$workingdir\\$ARGV[0]";
my $xlfile;
if( scalar( @ARGV ) == 2 )
{
	$xlfile = "$workingdir\\$ARGV[1]";
}
else
{
	$xlfile = $input;
	$xlfile =~ s/\.txt/\.xls/gi;
}

print "input: $input\n";
print "output: $xlfile\n";

my @alphabet = ( 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z' );
my %testresults;
my %testnames;
my $inputIndex;
my @starttime;
my $inputIndex = -1;

sub RowColumnToCellName
{
	my $row = shift;
	my $column = shift;
	my $columnname = $alphabet[$column];
	$row++; # excel is 1 based, not zero based.
	my $cellname = $columnname . $row;
	return $cellname;	
}

sub MakeRange
{
	my $rowmin = shift;
	my $columnmin = shift;
	my $rowmax = shift;
	my $columnmax = shift;
	return &RowColumnToCellName( $rowmin, $columnmin ) . ":" . &RowColumnToCellName( $rowmax, $columnmax );
}

sub AddTest
{
	my $testname = shift;
	my $time = shift;
	$testresults{$inputIndex,$testname} = $time;
#	print "inputIndex: $inputIndex testname: $testname time: $time testresults: $testresults{$inputIndex,$testname}\n";
	$testnames{$testname} = 1;
}

sub SetCell
{
	my $sheet = shift;
	my $row = shift;
	my $column = shift;
	my $value = shift;
	my $cellname = &RowColumnToCellName( $row, $column );
	$sheet->Range("$cellname")->{'Value'} = $value;	
#	print "$cellname = $value\n";
}

open INPUT, "<$input";

my $line;
while( $line = <INPUT> )
{
	if( $line =~ m/---------------/ )
	{
		$inputIndex++;
#		print "inputIndex = $inputIndex\n";
	}
	elsif( $line =~ m/Benchmark Began at (.*)$/ )
	{
		my $time = $1;
#		print "time: \"$time\"\n";
		$time =~ m/(\d+)\:(\d+)\:(\d+) - (\d+)\/(\d+)\/(\d+)/;
		my $hour = $1;
		my $minute = $2;
		my $second = $3;
		my $month = $4;
		my $day = $5;
		my $year = $6;
		
		$starttime[$inputIndex] = "$year:$month:$day:$hour:$minute:$second";
	}
	elsif( $line =~ m/(.*)\s*load done in: (.*) seconds/ )
	{
		my $mapname = $1;
		my $testname = "load $mapname";
		my $time = $2;
		&AddTest( $testname, $time );
#		print "map: $mapname time: $time\n";
	}
	elsif( $line =~ m/^(.*)\: (\S+) seconds \((\S+) fps\)/ )
	{
		my $testname = $1;
		my $time = $2;
		my $fps = $3;
#		print "testname: $testname time: $time fps: $fps\n";
		&AddTest( $testname, $time );
	}
	else
	{
		print "UNKNOWN: $line";
	}
}

close INPUT;

##### OLE - Excel Connection

my $Excel = Win32::OLE-> new("Excel.Application");
$Excel-> {Visible} = 0;

my $Book = $Excel-> Workbooks->Add;
my $Sheet = $Book-> Worksheets(1);

my $count = 0;
my $testname;
foreach $testname ( sort( keys( %testnames ) ) )
{
	&SetCell( $Sheet, $count+1, 0, $testname );
	$count++;
}

my $i;
for( $i = 0; $i <= $inputIndex; $i++ )
{
	&SetCell( $Sheet, 0, $i+1, $starttime[$i] );
	$count = 0;
	foreach $testname ( sort( keys( %testnames ) ) )
	{
		&SetCell( $Sheet, $count+1, $i+1, $testresults{$i,$testname} );
		$count++;
	}
}

my $Chart = $Excel-> Charts->Add;
$Chart-> {SizeWithWindow} = 1;
$Chart-> {ChartType} = xlLine;

my $rangestring = &MakeRange( 0, 0, scalar( keys( %testnames ) ), scalar( @starttime ) );
my $Range = $Sheet->Range( $rangestring );
$Chart-> SetSourceData({Source => $Range, PlotBy => xlRows});

my $ChartArea = $Chart-> ChartArea;
#$ChartArea-> Interior -> {ColorIndex} = 5;
#$ChartArea-> Border -> {ColorIndex} = 0;

$Chart-> {HasTitle} = 1;
$Chart-> ChartTitle->{Text} = "Perf Regression History";
$Chart-> ChartTitle-> {AutoScaleFont} = 0;
$Chart-> ChartTitle-> {Font} -> {Size} = 11;
$Chart-> SeriesCollection(1)-> DataLabels(1) -> {AutoScaleFont} = 0;
$Chart-> SeriesCollection(1)-> DataLabels(1) -> {Font} -> {Size} = 11;
$Chart-> Axes(xlCategory)-> {HasTitle} = 1;
#$Chart-> Axes(xlCategory)-> {AxisTitle}-> {Caption} = "blah";
$Chart-> Axes(xlCategory)-> {AxisTitle}-> {AutoScaleFont} = 0;
$Chart-> Axes(xlCategory)-> {AxisTitle}-> {Font}-> {Size} = 11;
$Chart-> Legend-> {AutoScaleFont} = 0;
$Chart-> Legend-> {Font}-> {Size} = 11;

$Book->SaveAs( $xlfile );

# Close It Up 
$Excel->ActiveWorkbook->Close(0);
$Excel->Quit();


