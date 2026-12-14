#use strict;

my %totalusage;

local( *SRCDIR );
opendir SRCDIR, ".";
my @filelist = readdir SRCDIR;
closedir SRCDIR;

#undef @filelist;
#push @filelist, "d2_coast_01.bsp";
#push @filelist, "d2_coast_03.bsp";

my $file;
my @bspfilelist;
foreach $file ( @filelist )
{
	if( $file =~ m/\.bsp$/i )
	{
		push @bspfilelist, $file;
	}
}

sub StripMapTextureName
{
	my $file = shift;
	if( !( $file =~ m,maps/[^/]+/(.*),i ) )
	{
		return $file;
	}
	# get rid of maps/....
	$file =~ s,maps/[^/]+/,,ig;
	# get rid of env_cubemap position
	$file =~ s/_[-]*\d+_[-]*\d+_[-]*\d+//g;
	# get rid of water depth
	$file =~ s/_depth_[-]*\d+//gi;
	return $file;
}

foreach $file ( @bspfilelist )
{
	print STDERR "Processing $file\n";
	my @bspinfooutput = `c:\\worldtexturestats\\tmp\\bin\\vbspinfo -worldtexturestats $file`;
	my $line;
	foreach $line ( @bspinfooutput )
	{
		if( $line =~ m/\s*(\d+) surface\(s\) use material \"(.*)\"/ )
		{
			my $texturename = $2;
			my $texturerefcount = $1;
			$texturename =~ tr/A-Z/a-z/;

			$texturename = &StripMapTextureName( $texturename );

			$totalusage{$texturename} += $texturerefcount;
			$textureusedbybsp{$texturename}{$file} = $texturerefcount;
			$bspusestexture{$file}{$texturename} = $texturerefcount;
			$alltextures{$texturename} += $texturerefcount;
#			print STDERR "$texturerefcount $texturename\n";
		}
	}	
}

sub PrintHTMLHeader
{
	print "<HTML>\n";
	print "<HEAD>\n";
	print "<TITLE>Texture Usage</TITLE>\n";
	print "</HEAD>\n";
}

sub PrintHTMLSectionHeader
{
	my $sectionname = shift;
	print "<CENTER>\n";
	print "<H1>$sectionname</H1>\n";
	print "</CENTER>\n";
}


sub CreateHTMLTag
{
	my $tagname = shift;
	print "<A NAME=\"$tagname\"><\A>\n";
}

sub ReferToHTMLTag
{
	my $tagname = shift;
	my $text = shift;
	print "<A HREF=\"#$tagname\">$text</A>\n";
}

sub PrintHTMLFooter
{
	print "</HTML>\n";
}

&PrintHTMLHeader();

&PrintHTMLSectionHeader( "BSPs" );
foreach $file ( @bspfilelist )
{
	print "<dt>";
	&ReferToHTMLTag( $file, $file );
}

&PrintHTMLSectionHeader( "Materials" );
@alltextures = keys ( %alltextures );
@alltextures = sort @alltextures;
foreach $texturename ( @alltextures )
{
	print "<dt>";
	&ReferToHTMLTag( $texturename, $texturename );
}

&PrintHTMLSectionHeader( "BSP to World Material" );
foreach $file ( @bspfilelist )
{
	&CreateHTMLTag( $file );
	print "<dt>$file<dl>\n";
	@texturenames = keys( %{ $bspusestexture{$file} } );
	@texturenames = sort { $bspusestexture{$file}{$a} <=> $bspusestexture{$file}{$b} } @texturenames;
	foreach $texturename ( @texturenames )
	{
		print "<dl>";
		print "$bspusestexture{$file}{$texturename} surface(s) use ";
		&ReferToHTMLTag( $texturename, $texturename );
		print " ($alltextures{$texturename} surfaces across all bsps)";
		print "</dl>\n";
	}
	print "</dl>\n";
}

&PrintHTMLSectionHeader( "World Material to BSP" );
@alltextures = keys ( %alltextures );
@alltextures = sort { $alltextures{$a} <=> $alltextures{$b} } @alltextures;
foreach $texturename ( @alltextures )
{
	&CreateHTMLTag( $texturename );
	print "<dt>$texturename ($alltextures{$texturename} surfaces across all bsps)<dl>\n";
	@bspnames = keys( %{ $textureusedbybsp{$texturename} } );
	@bspnames = sort { $textureusedbybsp{$texturename}{$a} <=> $textureusedbybsp{$texturename}{$b} } @bspnames;
	foreach $file ( @bspnames )
	{
		print "<dl>";
		print "used on $bspusestexture{$file}{$texturename} surface(s) in ";
		&ReferToHTMLTag( $file, $file );
		print "</dl>\n";
	}
	print "</dl>\n";
}

&PrintHTMLFooter();
