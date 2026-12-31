# The checkpoint that autonomy's checkpoint manager drives the rover back to when the base cannot reach
# it any more (/autonomy/checkpoint_manager/status, latched, every 5 s and on change)
uint8 NONE = 0           # no checkpoint
uint8 ACTIVE = 1
uint8 RETURNING = 2
uint8 RETURN_FAILED = 3  # tried again while there is no link to the base

uint8 state
float32 state_age  # seconds in this state
# The checkpoint in map, valid unless NONE
float32 x
float32 y
bool can_create
bool link_connected  # WiFi or radio connects the bridges
bool drive_enabled   # without it the rover does not return
bool autonomy_busy   # an autonomy list runs or is halted: an outage causes no return
# Why no checkpoint can be created, why the return failed, or how the last one ended (at most 80 characters)
string message
