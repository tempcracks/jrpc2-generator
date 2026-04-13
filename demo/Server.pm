package Calculator::Server;
use Modern::Perl::Prelude qw( -class -always_true);

class Calculator::Server {

    use Mojolicious::Lite;
    use JSON::XS qw(encode_json decode_json);
    field $port :param = 3000;
    field $app;
    
    ADJUST {
        $app = Mojolicious::Lite->new;
        $self->_setup_routes();
    }
    
    method _setup_routes() {
        $app->post('/jsonrpc' => sub {
            my $c = shift;
            my $req = decode_json($c->req->body);
            
            my $result = $self->_dispatch($req->{method}, $req->{params});
            
            my $response = {
                jsonrpc => '2.0',
                id => $req->{id},
                result => $result,
            };
            
            $c->render(json => $response);
        });
        
        $app->get('/health' => sub { shift->render(text => 'OK') });
    }
    
    method _dispatch($method, $params) {
        given ($method) {
            when ('divide') {
                return $self->divide(@$params);
            }
            when ('subtract') {
                return $self->subtract(@$params);
            }
            when ('add') {
                return $self->add(@$params);
            }
            when ('get_user') {
                return $self->get_user(@$params);
            }
            when ('multiply') {
                return $self->multiply(@$params);
            }
            default {
                die "Method not found: $method";
            }
        }
    }
    
    method divide(a,b) {
        # TODO: Implement divide logic
        die "Method divide not implemented";
    }
    
    method subtract(a,b) {
        # TODO: Implement subtract logic
        die "Method subtract not implemented";
    }
    
    method add(a,b) {
        # TODO: Implement add logic
        die "Method add not implemented";
    }
    
    method get_user(user_id) {
        # TODO: Implement get_user logic
        die "Method get_user not implemented";
    }
    
    method multiply(a,b) {
        # TODO: Implement multiply logic
        die "Method multiply not implemented";
    }
    
    
    method start() {
        $app->start('daemon', '-l', "http://*:");
    }
}

