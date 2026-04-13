use ExtUtils::MakeMaker;

WriteMakefile(
    NAME => 'JRPC::Generator',
    VERSION => '1.0.0',
    PREREQ_PM => {
        'JSON::XS' => 0,
        'Template' => 0,
        'File::Slurp' => 0,
        'File::Path' => 0,
        'Mojolicious' => 0,
        'LWP::UserAgent' => 0,
    },
    EXE_FILES => ['bin/jrpc-generate', 'bin/jrpc-server'],
);
