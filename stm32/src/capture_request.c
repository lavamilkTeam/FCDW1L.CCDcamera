#include "capture_request.h"

bool capture_request_update(capture_state_t *state, bool pressed, bool armed)
{
    if (!pressed) {
        *state = CAPTURE_IDLE;
    } else if (!armed) {
        *state = CAPTURE_WAIT_RELEASE;
    } else if (*state == CAPTURE_IDLE) {
        *state = CAPTURE_HELD;
    }
    return *state == CAPTURE_HELD;
}
