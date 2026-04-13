package Calculator::Client;
use Modern::Perl::Prelude qw( -class -always_true);

class Calculator::Client {
	use JSON::XS qw(encode_json decode_json);
	use LWP::UserAgent;
	use URI;

	field $url :param;
	field $ua = LWP::UserAgent->new;

	ADJUST {
		$ua->default_header('Content-Type' => 'application/json');
	}

	method call($method, $params = []) {
		my $request = {
			jsonrpc => '2.0',
			method  => $method,
			params  => $params,
			id 	=> time() . int(rand(10000)),
		};
		my $response = $ua->post(,
			Content => encode_json($request),
			'Content-Type' => 'application/json'
		);

		die "http error: " . $response->status_line unless $response->is_success;

		my $data = decode_json(->decoded_content);
		die "JSON-RPC Error: $data->{error}{message}" if $data->{error};

		return $data->{result};
	}

	method divide($a,$b, {
		my $params = [$a,$b];
		return $self->call('divide', $params);
	}
	method subtract($a,$b, {
		my $params = [$a,$b];
		return $self->call('subtract', $params);
	}
	method add($a,$b, {
		my $params = [$a,$b];
		return $self->call('add', $params);
	}
	method get_user($user_id, {
		my $params = [$user_id];
		return $self->call('get_user', $params);
	}
	method multiply($a,$b, {
		my $params = [$a,$b];
		return $self->call('multiply', $params);
	}
}
