use Modern::Perl::Prelude qw( -class -always_true );

class JRPC::Generator {
	use JSON::XS qw(encode_json decode_json);
	use File::Path qw(make_path);
	use File::Slurp qw(write_file read_file);
	use Template;
	use Cwd;
	use Data::Dumper;
	use File::Copy;

	field $spec :param;
	field $output_dir :param = './demo';
	field $template_dir :param = './tt';
	field $tt :param = undef;

	ADJUST {
		die "API specification required" unless $spec;
		$tt //= Template->new({
			INCLUDE_PATH => $template_dir,
			INTERPOLATE  => 1,
			EVAL_PERL    => 1,
		});
		make_path($output_dir) unless -d $output_dir;
	}

	method generate_all(){
		$self->generate_client();
		$self->generate_server();
		$self->generate_tests();
		$self->generate_ui();
		$self->generate_documentation();
		$self->generate_demo();
		return 1;
	}

	method generate_client(){
		my $client_code = $self->render_template('client.tt', {
			spec => $spec,
			service_name => $spec->{service_name} // 'JRPCClient',
			methods => $self->_prepare_methods(),
		});

		write_file("$output_dir/Client.pm", $client_code);
		print "Generated client in $output_dir/Client.pm\n";
	}

	method generate_server(){
		my $server_code = $self->render_template('server.tt', {
			spec => $spec,
			server_name => $spec->{service_name} // 'JRPCServer',
			methods => $self->_prepare_methods(),
		});
		write_file("$output_dir/Server.pm", $server_code);	
		print "Generated server in $output_dir/Server.pm\n";
	}

	method generate_tests(){

		my $tests_code = $self->render_template('test.tt', {
			spec => $spec,
			methods => $self->_prepare_methods(),
		});

		write_file("$output_dir/test_client.t", $tests_code);
		print "Generated tests in $output_dir/test_client.t\n";
	}

	method generate_ui(){
		my $ui_code = $self->render_template('ui.tt', {
				spec => $spec,
				methods => $self->_prepare_methods(),
				spec_json => encode_json($spec),
			});
		write_file("$output_dir/ui.html", $ui_code);
		copy("$output_dir/ui.html","templates/ui.html.ep");
		print "Generated ui in templates/ui.html.ep\n";
	}
	method generate_documentation() {
		my $docs_code = $self->render_template('docs.tt', {
				spec => $spec,
				methods => $self->_prepare_methods(),
			});
		write_file("$output_dir/docs.md", $docs_code);
		print "Generated docs in $output_dir/docs.md\n";
	}

	method generate_demo(){
		my $demo_code = $self->render_template('demo_server.tt', {
				spec => $spec,
				methods => $self->_prepare_methods(),
			});
		write_file("$output_dir/demo_server.pl", $demo_code);
		chmod 0755, "$output_dir/demo_server.pl";
		copy("$output_dir/demo_server.pl","demo_server.pl");
		print "Generated demo_server in $output_dir/demo_server.pl\n";
	}

	method _prepare_methods(){
		my @methods;
		for my $method (keys %{$spec->{methods}}){
			push @methods, {
				name => $method,
				params => $spec->{methods}{$method}{params} // [],
				returns => $spec->{methods}{$method}{returns} // 'Any',
				description => $spec->{methods}{$method}{description} // '',
			};
		};
		return \@methods;
	}

	method render_template($template, $vars) {
		my $output;
		$tt->process($template, $vars, \$output) ||  die $tt->error();
		return $output;
	}
}	

