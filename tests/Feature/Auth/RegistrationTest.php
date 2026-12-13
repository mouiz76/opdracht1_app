<?php

test('registration screen can be rendered', function () {
    $response = $this->get('/register');

    $response->assertStatus(200);
});

test('new users can register', function () {
    $response = $this->post('/register', [
        'name' => 'Test User',
        'email' => 'test@example.com',
        'password' => 'password',
        'password_confirmation' => 'password',
        'rolename' => 'klant',
    ]);

    $this->assertAuthenticated();
    $response->assertRedirect(route('dashboard', absolute: false));
});

test('the registration form offers the manager role', function () {
    $this->get('/register')->assertOk()->assertSee('<option value="manager"', false);
});

test('users cannot register with an unknown role', function () {
    $this->post('/register', [
        'name' => 'Test User',
        'email' => 'test@example.com',
        'password' => 'password',
        'password_confirmation' => 'password',
        'rolename' => 'beheerder',
    ])->assertSessionHasErrors('rolename');

    $this->assertGuest();
});
