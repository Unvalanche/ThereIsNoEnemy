cancel(); // Room teardown is cancellation, never normal completion.
if (!is_undefined(body)) body.flush();
