#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <CoreFoundation/CoreFoundation.h>

// iOS 12 SpringBoard declarations (verified against the supplied 12.0 headers).
@interface SBFluidBehaviorSettings : NSObject
@property(nonatomic) double response;
@property(nonatomic) double dampingRatio;
@end

@interface SBFluidSwitcherAnimationSettings : NSObject
@property(retain, nonatomic) SBFluidBehaviorSettings *zoomUpSettings;
@property(retain, nonatomic) SBFluidBehaviorSettings *iconZoomDownSettings;
- (void)setDefaultValues;
@end

static NSString * const kPrefsDomain = @"com.ngkhoi.26anim";
static BOOL AnimationsEnabled(void) {
    CFPreferencesAppSynchronize((__bridge CFStringRef)kPrefsDomain);
    CFPropertyListRef value = CFPreferencesCopyAppValue(CFSTR("enabled"),
                                                        (__bridge CFStringRef)kPrefsDomain);
    BOOL enabled = value ? CFGetTypeID(value) == CFBooleanGetTypeID()
                               ? CFBooleanGetValue((CFBooleanRef)value) : YES
                         : YES;
    if (value) CFRelease(value);
    return enabled;
}

%hook SBFluidSwitcherAnimationSettings

- (void)setDefaultValues {
    %orig;

    if (!AnimationsEnabled()) return;

    // These iOS 12 properties are declared in SBFluidSwitcherAnimationSettings.h.
    // Tune only the existing spring objects; do not replace SpringBoard's views.
    SBFluidBehaviorSettings *zoomIn = self.zoomUpSettings;
    if (zoomIn) {
        zoomIn.response = 0.42;
        zoomIn.dampingRatio = 0.86;
    }

    SBFluidBehaviorSettings *zoomOut = self.iconZoomDownSettings;
    if (zoomOut) {
        zoomOut.response = 0.38;
        zoomOut.dampingRatio = 0.88;
    }
}

%end

%ctor {
    @autoreleasepool {
        if (![NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.springboard"]) return;
        }
}
