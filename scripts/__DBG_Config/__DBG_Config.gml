#macro DBG_DEPTH -100 
#macro DBG_SPAWNER_TAG "__DEBUG_SPAWNER__"
#macro DBG_INSTANCE_STRUCT_DEPTH 2 

#macro DBG_CHECK_MOUSE_LEFT			mouse_check_button(mb_left)
#macro DBG_CHECK_MOUSE_RIGHT		mouse_check_button(mb_right)
#macro DBG_CHECK_MOUSE_SIDE1		mouse_check_button(mb_side1)
#macro DBG_CHECK_MOUSE_SIDE2		mouse_check_button(mb_side2)
#macro DBG_CHECK_MOUSE_MIDDLE		mouse_check_button(mb_middle)

#macro DBG_PRESSED_MOUSE_LEFT		mouse_check_button_pressed(mb_left)
#macro DBG_PRESSED_MOUSE_RIGHT		mouse_check_button_pressed(mb_right)
#macro DBG_PRESSED_MOUSE_SIDE1		mouse_check_button_pressed(mb_side1)
#macro DBG_PRESSED_MOUSE_SIDE2		mouse_check_button_pressed(mb_side2)
#macro DBG_PRESSED_MOUSE_MIDDLE		mouse_check_button_pressed(mb_middle)

#macro DBG_RELEASE_MOUSE_LEFT		mouse_check_button_released(mb_left)
#macro DBG_RELEASE_MOUSE_RIGHT		mouse_check_button_released(mb_right)
#macro DBG_RELEASE_MOUSE_SIDE1		mouse_check_button_released(mb_side1)
#macro DBG_RELEASE_MOUSE_SIDE2		mouse_check_button_released(mb_side2)
#macro DBG_RELEASE_MOUSE_MIDDLE		mouse_check_button_released(mb_middle)

#macro DBG_MOUSE_WHEEL_UP			mouse_wheel_up()
#macro DBG_MOUSE_WHEEL_DOWN			mouse_wheel_down()
#macro DBG_MOUSE_WHEEL_VALUE		mouse_wheel_down() - mouse_wheel_up()

#macro DBG_KEY_CTRL keyboard_check(vk_control)
#macro DBG_KEY_SHIFT keyboard_check(vk_shift)