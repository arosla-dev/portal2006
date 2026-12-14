$g_ExactMatch = 0;

# Key is the filename.
# Value is [ $filename, $currentOutputLine ].
%g_Files = ();


sub StartOutputFile
{
	local( $filename ) = shift;

	open ( $filename, "> $filename" ) or die "Can't open $outputFilename for writing.\n";

	&FilePrint( $filename, "
	<html>
		<head>
			<title>difftextures.pl comparison</title>

			<style>	
		<!-- Overrides for HTML tags (selectors) -->
		<!--
			p, body, td, input {
				font-family : Verdana, Geneva, Arial, Helvetica, sans-serif;
				font-size : 11px;
			}

			a {	text-decoration : none;	}
		-->

		<!-- Custom classes -->
		<!--
			.sidebar_text {color:#003F7F}
		-->
			</style>
		</head>
	
		<center><b>MISMATCHED IMAGES</b></center>
		<br><br>
		" );


	&FilePrint( $filename, "<TABLE WIDTH=\"100\%\" BORDER=\"1\" CELLPADDING=\"5\" CELLSPACING=\"0\" BGCOLOR=\"#FFFFFF\">\n" );
	&FilePrint( $filename, "
		<tr>
			<td><b>#</b></td>
			<td><b>Image</b></td>
			<td><b>Owner</b></td>
			<td><b>Status</b></td>
			<td><b>Tool Output</b></td>
		</tr>" );
}


sub FilePrint
{
	local( $filename ) = shift;
	local( $str ) = shift;

	if ( !$g_Files{ $filename } )
	{
		#print "opening $filename\n";
		open ( $filename, "> $filename" ) or die "can't open $filename";
		$g_Files{ $filename } = [ $filename, 0 ];
		&StartOutputFile( $filename );
	}

	# Now print the string to the file.
	print {$filename} $str;
}


sub EndOutputFiles
{
	print "\n\n\n";
	print "--------------------------------------------------------------------------\n";
	print "- Finished! See $outputFilename for per-user output.\n";
	print "- See these files for per-user output:\n";

	# Finish all the HTML files.
	foreach $key ( keys %g_Files )
	{
		$filename = $g_Files{$key}[0];
		print "- $filename\n";

		print {$key} "
			</table>\n
			<br><br>
			Total mismatched images: $g_Files{$key}[1] out of $totalCheckedFiles.\n" .
			"</html>\n";
	}

	print {$outputFilename} "<br><br><b>Per-user files:</b><br>\n";
	foreach $key ( keys %g_Files )
	{
		if ( $key ne $outputFilename )
		{
			# The key is the full pathname. Get the filename off the end.
			$str = $key;
			if ( $str =~ /.*(\\|\/)(.+)/ )
			{
				$str = $2;
			}

			print {$outputFilename} "<a href=\"$str\">$str</a><br>";
		}
	}

	foreach $key ( keys %g_Files )
	{
		close( $key );
	}

	print "--------------------------------------------------------------------------\n";
}


sub DoesTGAMatch
{
	local( $file1 ) = shift;
	local( $file2 ) = shift;
	local( $cmd );
	$cmd = "$texturebuilddir\\bin\\vtf2tga -i $file1 -o $texturebuilddir\\blah1";
	print $cmd . "\n";
	print "vtf2tga output for $file1: " . `$cmd`;
	$cmd = "$texturebuilddir\\bin\\vtf2tga -i $file2 -o $texturebuilddir\\blah2";
	print $cmd . "\n";
	print "vtf2tga output for $file2: " . `$cmd`;
	print "\n";

	if( $g_ExactMatch )
	{
		$cmd = "$texturebuilddir\\bin\\tgadiff $texturebuilddir\\blah1.tga $texturebuilddir\\blah2.tga $texturebuilddir\\diff.tga"; 
		$tgaoutput = `$cmd`;

		unlink "$texturebuilddir\\blah1.tga";
		unlink "$texturebuilddir\\blah2.tga";

		if( $? == 0 )
		{
			return 0;
		}
		else
		{
			return 1;
		}
	}
	else
	{
		$cmd = "$texturebuilddir\\bin\\tgamse.exe $texturebuilddir\\blah1.tga $texturebuilddir\\blah2.tga";
#		print $cmd . "\n";
		$psnroutput = `$cmd`;
#		print $psnroutput . "\n";
		$psnroutput =~ m/MSE=\s*(\S+)/ || return 0;
		my $meanSquareError = $1;
		unlink "$texturebuilddir\\blah1.tga";
		unlink "$texturebuilddir\\blah2.tga";
		return $meanSquareError < 10.0;
	}
}

sub TGA2Jpeg
{
	local( $tga ) = shift;
	local( $jpeg ) = shift;
	system "$texturebuilddir\\bin\\cjpeg -targa -quality 100 \"$tga\" \"$jpeg\"";
}

sub GenerateDiffImages
{
	local( $vtf1 ) = shift;
	local( $vtf2 ) = shift;
	local( $outjpg1 ) = shift;
	local( $outjpg2 ) = shift;
	local( $diffjpg ) = shift;

	unlink "\\tmp1.tga";
	unlink "\\tmp2.tga";
	unlink "\\diff.tga";	
	
	`$texturebuilddir\\bin\\vtf2tga -i $vtf1 -o $texturebuilddir\\tmp1`;
	`$texturebuilddir\\bin\\vtf2tga -i $vtf2 -o $texturebuilddir\\tmp2`;
	local( $tgaDiffCmd ) = "$texturebuilddir\\bin\\tgadiff $texturebuilddir\\tmp1.tga $texturebuilddir\\tmp2.tga $texturebuilddir\\diff.tga"; 	
	$tgaDiffOutput = `$tgaDiffCmd`;

	if ( $? == 0 )
	{	
		# Only try to make a jpeg for the diff image if we can.
		&TGA2Jpeg( "$texturebuilddir\\diff.tga", $diffjpg );
	}
	else
	{
		# If tgadiff didn't work, then 
	}
	
	# Always make jpegs to the 2 images so we 
	&TGA2Jpeg( "$texturebuilddir\\tmp1.tga", $outjpg1 );
	&TGA2Jpeg( "$texturebuilddir\\tmp2.tga", $outjpg2 );	
	
	unlink "$texturebuilddir\\tmp1.tga";
	unlink "$texturebuilddir\\tmp2.tga";
	unlink "$texturebuilddir\\diff.tga";
}

sub DoesVTFMatch
{
	local( $file1 ) = shift;
	local( $file2 ) = shift;
	local( $cmd ) = "$texturebuilddir\\bin\\vtfdiff $path1 $path2";

        print "\n*** VTFDIFF " . $path1 . " " . $path2 . "\n";
		$vtfoutput = `$cmd`;

	if( $? == 0 )
	{
		return 1;
	}
	else
	{
		return 0;
	}
}


sub WriteColumnToFile
{
	local( $filename ) = shift;
	local( $col1 ) = shift;
	local( $col2 ) = shift;
	local( $col3 ) = shift;
	local( $col4 ) = shift;

	# Do this to make sure the file exists..
	&FilePrint( $filename, "" );

	# Increment the counter for this file.
	$g_Files{$filename}[1] = $g_Files{$filename}[1] + 1;

	&FilePrint( $filename, "
		<tr>
			<td>$g_Files{$filename}[1]</td>
			<td>$col1</td>
			<td>$col2</td>
			<td>$col3</td>
			<td>$col4</td>
		</tr>\n" );
}


sub GetFileOutputCounter
{
	my $filename = shift;
	&FilePrint( $filename, "" );
	return $g_Files{$filename}[1];
}


sub WriteHTMLStuffForFile
{
	local( $filename ) = shift;
	local( $jpeg1 ) = shift;
	local( $jpeg2 ) = shift;
	my $path1 = shift;
	my $path2 = shift;

	$outputCounter = &GetFileOutputCounter( $outputFilename );

	# Output a row in the HTML listing file.
	# Put the output from vtfdiff into an html file and link to it in the last column.
	local( $textBaseFilename ) = "diff_output" . $outputCounter . ".html";
	local( $textFilename ) = "$texturebuilddir/$textBaseFilename";
	my $tempOutput;
	my $quietOutput;
	open ( TextData, "> $textFilename" );
		
		#
		# Do a SourceSafe history and find out the last person to mess with this file.
		#
		local( $ssOutputFile ) = $texturebuilddir . "\\ssOutput.tmp";
		local( $cmd ) = "ss history $baseSourceSafePath$filename -b -#15 > $ssOutputFile";

		$cmd =~ s/\//\\\//i;
		system $cmd;
		
		local( $ssOutput ) = "";
		open ( SSOUTPUTFILE, $ssOutputFile );
		while ( <SSOUTPUTFILE> )
		{
			chomp;
			$ssOutput = $ssOutput . $_ . "<br>";
		}
		close( SSOUTPUTFILE );

		#perl -e "if ('asdf3333' =~ /(asdf)/) { print $1; }"
		# Search for a string followed by "Created"
		local $scan = $ssOutput;
		local $lastAccessor = "unknown";
		if ( $scan =~ /(Version)\s+\w+\s+(\w+)\s+((Checked in)|(Created)).*<br>/ )
		{
			$lastAccessor = $2;
		}
		
		$tempOutput = 
			"<b>VTFDIFF OUTPUT</b><br>" . $vtfoutput . 
			"<br><br><b>TGADIFF OUTPUT</b><br>" . $tgaDiffOutput .
			"<br><br><bb>PSNR OUTPUT</b><br>" . $psnroutput . 
			"<br><br><b>SourceSafe History</b><br>" . $ssOutput;
		$tempOutput =~ s/\n/<br>/;

		$quietOutput = 
			"<b>TGADIFF OUTPUT</b>" . $tgaDiffOutput .
			"<b>PSNR OUTPUT</b>" . $psnroutput;
		$quietOutput =~ s/\n/<br>/;

		print TextData $tempOutput;
	close( TextData );


	# Make an HTML file with the images in it.
	local( $imageHTMLBaseFilename ) = "image_output" . $outputCounter . ".html";
	local( $imageHTMLFilename ) = "$texturebuilddir/$imageHTMLBaseFilename";
	open ( imageHTMLFile, "> $imageHTMLFilename" );
		
		local( $stripBaseDir ) = $texturebuilddir . "/";
		$stripBaseDir =~ s/\//\\\//i; # (ie: since this is used in an RE, forward slashes must have a backslash in front of them.

		# Make the pathnames in the HTML relative. If $texturebuilddir is c:/scratch, then
		# we want to strip off "c:/scratch/" from the start.
		local( $relativePath ) = $jpeg1;
		$relativePath =~ s/$stripBaseDir//i;

		my $prevImageHTMLBaseFilename = $outputCounter-1 . ".html";
		my $nextImageHTMLBaseFilename = $outputCounter+1 . ".html";
		$prevImageHTMLBaseFilename = "image_output" . $prevImageHTMLBaseFilename;
		$nextImageHTMLBaseFilename = "image_output" . $nextImageHTMLBaseFilename;
	
		print imageHTMLFile "<td><a href=\"$output.html\">up</a></td>";
		print imageHTMLFile "<td><a href=\"$prevImageHTMLBaseFilename\">prev</a></td>";
		print imageHTMLFile "<td><a href=\"$nextImageHTMLBaseFilename\">next</a></td>";
		print imageHTMLFile "<center><b>$filename</b></center><br><br>\n";
		print imageHTMLFile "<table border=\"1\">\n
			<tr><td>Content Tree</td><td>Generated From Source</td><td>Difference Image</td><td>Tool Output</td></tr>
			
			<tr>
				<td><img src=$relativePath></img></td>
			";

		
		# If $path2 doesn't exist, then it means that buildalltextures.pl wasn't able to build
		# a VTF from the source art (so the source art is probably missing).
		if ( -e $path1 && not -e $path2 )
		{
			print imageHTMLFile "<td><b>Missing source art</b></td>\n";
		}
		else
		{					
			$relativePath = $jpeg2;
			$relativePath =~ s/$stripBaseDir//i;
			print imageHTMLFile "<td><img src=\"$relativePath\"></img></td>\n";
		}

		# If no difference image exists, then tgadiff gave an error.
		if ( -e $diffjpeg )
		{
			$relativePath = $diffjpeg;
			$relativePath =~ s/$stripBaseDir//i;

			print imageHTMLFile "
				<td>
					<img src=\"$relativePath\"></img>
				</td>";
		}
		else
		{
			print imageHTMLFile "<td>(couldn't make difference image)</td>";
		}
		
		print imageHTMLFile "<td><a href=\"$textBaseFilename\">output</a></td>";

		print imageHTMLFile "$quietOutput";
	
	close ( imageHTMLFile );

	
	
	my $col1 = "<a href=\"$imageHTMLBaseFilename\">$filename</a>";
	my $col2 = "$lastAccessor";
	my $col3 = "Source and content differ";
	if ( -e $path1 && not -e $path2 )
	{
		$col3 = "<b>Missing source art</b>";
	}
	my $col4 = "<a href=\"$textBaseFilename\">output</a>";

	WriteColumnToFile( $outputFilename, $col1, $col2, $col3, $col4 );

	# Also build an HTML file for each user.
	$userFilename = "$texturebuilddir/output_$lastAccessor.html";
	WriteColumnToFile( $userFilename, $col1, $col2, $col3, $col4 );
}


sub ProcessFile
{
	local( $filename ) = shift;
	local( @fileContents );
#	return if !( $filename =~ m/stone/i );
	if( $filename =~ /\.vtf/i )
	{
		print "\n\nPROCESSFILE $filename:\n";
		local( $path1 ) = $filename;
		local( $path2 ) = $filename;
		$path2 =~ s/$texturecomparedir/$texturebuilddir/i;

		# $path1 is the path to the content tree we synced to.
		# $path2 is the path to the content tree we generated from the source in buildalltextures.pl.

		$totalCheckedFiles = $totalCheckedFiles + 1;

		# First check to make sure it was able to build a VTF from the source.
		$filename =~ s/$texturecomparedir//i;
		
		#$vtfmatch = &DoesVTFMatch( $path1, $path2 );
		#if( !$vtfmatch )

		$tgamatch = &DoesTGAMatch( $path1, $path2 );
		if ( !$tgamatch || ( -e $path1 && not -e $path2 ) )
		{
			print "tga mismatch $filename\n";
			
			local( $jpeg1, $jpeg2, $diffjpeg );
			$jpeg1 = $jpeg2 = $diffjpeg = $path2;
			
			$jpeg1 =~ s/\.vtf/\_1.jpg/gi;
			$jpeg2 =~ s/\.vtf/\_2.jpg/gi;
			$diffjpeg =~ s/\.vtf/\_diff.jpg/gi;
			
			&GenerateDiffImages( $path1, $path2, $jpeg1, $jpeg2, $diffjpeg );
			
			&WriteHTMLStuffForFile( $filename, $jpeg1, $jpeg2, $path1, $path2 );
		}
		else
		{
			print "tga match $filename\n";
		}

#		if( !$tgamatch && $vtfmatch )
#		{
#			print "RUH ROH!!!!!!!!!!!!!!!!! $filename: tgamatch $tgamatch vtfmatch $vtfmatch\n";
#			print "TGAOUTPUT: $tgaoutput\n";
#			print "VTFOUTPUT: $vtfoutput\n";
#			print "----------\n";
#		}
	}
}

sub ProcessFileOrDirectory
{
	local( $name ) = shift;

	# If the file has "." at the end, skip it.
	if( $name eq "." || $name eq ".." || $name =~ /\.$/ )
	{
#		print "skipping: $name\n";
		return;
	}

	# Figure out if it's a file or a directory.
	if( -d $name )
	{
		local( *SRCDIR );
#		print "$name is a directory\n";
		opendir SRCDIR, $name;
		local( @dir ) = readdir SRCDIR;
		closedir SRCDIR;

		local( $item );
		while( $item = shift @dir )
		{
			&ProcessFileOrDirectory( $name . "/" . $item );
		}
	}
	elsif( -f $name )
	{
		&ProcessFile( $name );
	}
	else
	{
		print "$name is neither a file or a directory\n";
	}
	return;
}


# -------------------------------------------------------------------------------------------
# EXECUTION STARTS HERE
# -------------------------------------------------------------------------------------------

$texturebuilddir		= shift;
$texturecomparedir 		= shift;
$baseSourceSafePath		= shift;

$texturebuilddir =~ s,\\,/,g;
$texturecomparedir =~ s,\\,/,g;

if( !$texturebuilddir || !$texturecomparedir )
{
	die "Usage: buildalltextures.pl texturebuilddir texturecomparedir";
}

print "\$texturecomparedir = \"$texturecomparedir\"\n";
print "\$texturebuilddir = \"$texturebuilddir\"\n";

opendir SRCDIR, $texturecomparedir;
@dir = readdir SRCDIR;
closedir SRCDIR;



# Open the file where we'll list the different textures.
$outputFilename = "$texturebuilddir/output.html";
$totalCheckedFiles = 0;


while( $item = shift @dir )
{
	&ProcessFileOrDirectory( "$texturecomparedir/$item" );
}


&EndOutputFiles();

