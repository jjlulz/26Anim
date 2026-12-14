# 26Anim — iOS 12 reconstruction

This is a **source-level compatibility reconstruction**, not a verified binary port of the original tweak.

## What was verified
- The original package injects into `com.apple.springboard`.
- The original preference domain is `com.ngkhoi.26anim`, key `enabled`, default `true`.
- The supplied iOS 12.0 SpringBoard headers declare `SBFluidSwitcherAnimationSettings`,
  `zoomUpSettings`, and `iconZoomDownSettings`.
- `SBFluidBehaviorSettings` exposes `response` and `dampingRatio`.

## What this build currently does
Hooks `-[SBFluidSwitcherAnimationSettings setDefaultValues]` and adjusts the two
existing spring settings when the original `enabled` preference is on. It does not
recreate any unknown custom `MeshAnimator` implementation or claim to reproduce the
original app-launch/close effect exactly.

## Build
Build on a Mac with Theos and an iOS 12-capable SDK/toolchain:

```sh
make package
```

Target architecture is arm64 (appropriate for iOS 12-era 64-bit devices).
Do not install until tested on a device with a jailbreak compatible with your setup.
Keep the original 26Anim package as a backup.

## Next reverse-engineering step
The original binary contains references to `MeshAnimator`, `SBFullscreenZoomView`,
`SBCrossfadeView`, and `SBDeviceApplicationSceneView`. Recovering the exact hooked
selectors and `MeshAnimator` method implementations is still required for a faithful
port. The provided headers help identify iOS 12 APIs but do not reveal those internals.
