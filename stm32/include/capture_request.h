#ifndef CAPTURE_REQUEST_H
#define CAPTURE_REQUEST_H

#include <stdbool.h>

typedef enum {
    CAPTURE_WAIT_RELEASE = 0,
    CAPTURE_IDLE,
    CAPTURE_HELD
} capture_state_t;

/* Start in CAPTURE_WAIT_RELEASE. Call once per debounced input sample. */
bool capture_request_update(capture_state_t *state, bool pressed, bool armed);

#endif
