TARGET := iphone:clang:latest:12.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = 26Anim
26Anim_FILES = Tweak.xm
26Anim_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
26Anim_FRAMEWORKS = UIKit QuartzCore
26Anim_PRIVATE_FRAMEWORKS = SpringBoard
26Anim_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk

after-install::
	install.exec "killall -9 SpringBoard"
