# The path planner's answer to a goal, on /autonomy/path_planner/goal_reached. At most one answer per
# goal, spin, retrace or cancel, in the order the planner read them (a goal replaced by a newer one, or
# sent again while it runs, gets none).
uint8 REACHED = 0      # the goal (or the spin, the retrace) is done
uint8 NOT_REACHED = 1  # given up: no path, no way closer, a planning failure (reason says which)
uint8 REFUSED = 2      # not even tried: the goal is not a number or too far from the rover (reason)
uint8 CANCELED = 3     # the answer to a cancel; the canceled goal gets no other answer after it

uint8 result
# Why, for NOT_REACHED and REFUSED; empty otherwise
string reason
