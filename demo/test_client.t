#!/usr/bin/env perl
use v5.36;
use strict;
use warnings;
use Test::More;
use JSON::XS qw(encode_json decode_json);
use LWP::UserAgent;

my  = LWP::UserAgent->new;
my  = 'http://localhost:3000/jsonrpc';

sub call {
    my (, ) = @_;
    my  = ->post(, 
        Content => encode_json({
            jsonrpc => '2.0',
            method => ,
            params => ,
            id => time(),
        }),
        'Content-Type' => 'application/json'
    );
    return decode_json(->decoded_content);
}

my divide = call('divide', []);
ok(divide, "divide test passed");
my subtract = call('subtract', []);
ok(subtract, "subtract test passed");
my add = call('add', []);
ok(add, "add test passed");
my get_user = call('get_user', []);
ok(get_user, "get_user test passed");
my multiply = call('multiply', []);
ok(multiply, "multiply test passed");

done_testing();
