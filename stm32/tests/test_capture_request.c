#include "capture_request.h"

#include <assert.h>
#include <stdio.h>

int main(void)
{
    capture_state_t state = CAPTURE_WAIT_RELEASE;

    /* A held button at boot cannot trigger. */
    assert(!capture_request_update(&state, true, true));
    assert(!capture_request_update(&state, false, true));
    assert(capture_request_update(&state, true, true));
    assert(capture_request_update(&state, true, true));

    /* Losing permission cancels the request until release. */
    assert(!capture_request_update(&state, true, false));
    assert(!capture_request_update(&state, true, true));
    assert(!capture_request_update(&state, false, false));

    /* Permission arriving late must not initiate a shot. */
    assert(!capture_request_update(&state, true, false));
    assert(!capture_request_update(&state, true, true));
    assert(!capture_request_update(&state, false, true));
    assert(capture_request_update(&state, true, true));
    assert(!capture_request_update(&state, false, true));

    puts("PASS: capture_request");
    return 0;
}
