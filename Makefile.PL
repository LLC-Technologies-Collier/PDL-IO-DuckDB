use 5.010;
use strict;
use warnings;
use ExtUtils::MakeMaker;
use Alien::DuckDB;
use PDL::Core::Dev;

my $cflags  = Alien::DuckDB->cflags // '';
my $libs    = Alien::DuckDB->libs   // '-lduckdb';
my $pdl_inc = PDL::Core::Dev::PDL_INCLUDE();

WriteMakefile(
    NAME               => 'PDL::IO::DuckDB',
    AUTHOR             => q{C.J. Collier <cjac@google.com>},
    VERSION_FROM       => 'lib/PDL/IO/DuckDB.pm',
    ABSTRACT_FROM      => 'lib/PDL/IO/DuckDB.pm',
    LICENSE            => 'perl_5',
    MIN_PERL_VERSION   => '5.010',
    CONFIGURE_REQUIRES => {
        'Alien::DuckDB'       => '0.011',
        'ExtUtils::MakeMaker' => '0',
        'PDL'                 => '2.080',
    },
    TEST_REQUIRES => { 'Test::More' => '0.88' },
    PREREQ_PM     => { 'PDL' => '2.080' },
    INC           => '-I. ' . $pdl_inc . ' ' . $cflags,
    XSMULTI       => 1,
    LIBS          => [ $libs ],
    clean         => { FILES => 'PDL-IO-DuckDB-* *.o DuckDB.bs DuckDB.c' },
    META_MERGE    => {
        'meta-spec' => { version => 2 },
        resources   => {
            repository => { type => 'git', url => 'https://github.com/PDLPorters/PDL-IO-DuckDB.git', web => 'https://github.com/PDLPorters/PDL-IO-DuckDB' },
            bugtracker => { web => 'https://github.com/PDLPorters/PDL-IO-DuckDB/issues' },
        },
    },
);
