#!/usr/bin/env perl
use Modern::Perl::Prelude qw( -class -always_true);
use Mojolicious::Lite;
use JSON::XS qw(encode_json decode_json);
use feature 'switch';

# Реализация методов API
helper 'divide' => sub {
    my ($c, $a,$b) =  @_;
        # Demo implementation for divide
        warn "Calling divide with params: $a $b ";
        
        # Пример реализации для демо
                die "Division by zero" if $b == 0;
        return $a / $b;
        };

helper 'subtract' => sub {
    my ($c, $a,$b) =  @_;
        # Demo implementation for subtract
        warn "Calling subtract with params: $a $b ";
        
        # Пример реализации для демо
                return $a - $b;
        };

helper 'add' => sub {
    my ($c, $a,$b) =  @_;
        # Demo implementation for add
        warn "Calling add with params: $a $b ";
        
        # Пример реализации для демо
                return $a + $b;
        };

helper 'get_user' => sub {
    my ($c, $user_id) =  @_;
        # Demo implementation for get_user
        warn "Calling get_user with params: $user_id ";
        
        # Пример реализации для демо
                return { message => "Method get_user called successfully", params => [$user_id] };
        };

helper 'multiply' => sub {
    my ($c, $a,$b) =  @_;
        # Demo implementation for multiply
        warn "Calling multiply with params: $a $b ";
        
        # Пример реализации для демо
                return $a * $b;
        };


# JSON-RPC endpoint
post '/jsonrpc' => sub {
    my $c = shift;
    my $req = decode_json($c->req->body);
    
    my $method = $req->{method};
    my $params = $req->{params} // [];
    
    my $result;
    my $error;
    
    eval {
        given ($method) {
            when ('divide') {
                $result = $c->divide(@$params);
            }
            when ('subtract') {
                $result = $c->subtract(@$params);
            }
            when ('add') {
                $result = $c->add(@$params);
            }
            when ('get_user') {
                $result = $c->get_user(@$params);
            }
            when ('multiply') {
                $result = $c->multiply(@$params);
            }
            default {
                die "Method '$method' not found";
            }
        }
    };
    
    if ($@) {
        $error = { code => -32601, message => $@ };
    }
    
    my $response = {
        jsonrpc => '2.0',
        id => $req->{id},
        ($error ? (error => $error) : (result => $result)),
    };
    
    $c->render(json => $response);
};

# Health check
get '/health' => sub { shift->render(text => 'OK') };

# Web UI
get '/' => sub {
    my $c = shift;
    $c->render(template => 'ui');
};

app->start('daemon', '-l', 'http://*:3000');
