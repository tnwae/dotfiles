#!/usr/bin/env perl

# Background setter for my personal utilities.
# Licensed under the WTFPL.  You just DO WHAT THE FUCK YOU WANT TO.

use strict;
use warnings;
use Data::Dumper;
use vars qw/ %opt /;

my $img_dir = "~/.images";

my @images = glob("$img_dir/*.jpg $img_dir/*.png");
my $i = 0;
my $image = undef;
my $which = undef;
my $verbosity = undef;

sub init {
  use Getopt::Long;

  GetOptions("l"=>\$opt{l}    # only list installed wallpapers
      ,"v"=>\$opt{v}    # do it verbosely
      ,"vv"=>\$opt{vv}  # do it very verbosely (debugging)
      ,"i=i"=>\$opt{i}  # select by index, non-interactively
      ,"r"=>\$opt{r}    # pick a random index
      ,"c"=>\$opt{c}    # return the count
      ,"q=s"=>\$opt{q}  # search by string query
      ,"h"=>\$opt{h}    # give the hapless user some help
      );

  if($opt{v}) {
    $verbosity = 1;
  } elsif($opt{vv}) {
    $verbosity = 2;
  }
}

sub disp_message {
  print @_ if defined $verbosity;
}

sub debug_message {
  print STDERR @_ if (defined $verbosity) && ($verbosity > 1);
}

init();

sub list_images {
  foreach (@images) {
    print "[$i] $_\n";
    ++$i;
  }
}

if($opt{l}) {
  list_images();
  exit;
} elsif($opt{c}) {
  print "$#images\n";
  exit;
} elsif($opt{i}) {
  debug_message "index mode\n";
  $which = $opt{i};
} elsif($opt{r}) {
  debug_message "random mode\n";
  $which = int(rand($#images));
} elsif($opt{q}) {
  my $query = $opt{q};
  my %matches = ();
  $i = 0;

  foreach (@images) {
    my $fname = $_;
    $fname =~ /images\/(.*)/;
    if($1 =~ /.*$query.*/) {
      $matches{$i} = $_;
    }

    $i++;
  }
  $i = 0;

  if(keys(%matches) == 0) {
    goto FALLBACK;
  } elsif(keys(%matches) > 1) {
    debug_message "More than one match\n";
    foreach my $id (sort { $a <=> $b } keys %matches) {
      print "[$id] $matches{$id}\n";	    
    }
    print "? ";
    $which = <STDIN>;
    chomp $which;
  } else {
    debug_message "Just one match\n";
    $which = (keys %matches)[-1];
  }
} else {
FALLBACK:
  debug_message "interactive mode\n";
  list_images;
  print "? ";
  $which = <STDIN>;
  chomp $which;
}
$image = $images[$which];

if(defined $image) {
  disp_message "$image selected\n";
  my @command = ("fbsetbg", "-a", "$image");

  debug_message "running @command\n";

  system (@command) == 0 or die "system @command failed: $?";
}
